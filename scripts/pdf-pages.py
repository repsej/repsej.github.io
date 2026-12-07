#!/usr/bin/env python3
"""Prints "id:page,id:page,..." for the link targets (such as #overview) in a
PDF made by Chrome, URL-encoded for a query string. scripts/build-pdfs.sh uses
it to put page numbers in a contents list.

Chrome writes the page tree and the named destinations uncompressed, so no
PDF library is needed. Exits with an error if it finds no destinations.
Usage: python3 scripts/pdf-pages.py file.pdf
"""
import re
import sys
from urllib.parse import quote

data = open(sys.argv[1], "rb").read()
objects = {
    int(m[1]): m[2] for m in re.finditer(rb"(\d+) 0 obj\s*(.*?)endobj", data, re.S)
}


def ref(body, key):
    m = re.search(rb"/" + key + rb" (\d+) 0 R", body)
    return int(m[1]) if m else None


catalog = next(body for body in objects.values() if b"/Type /Catalog" in body)

# Pages in reading order, from the page tree.
pages = []


def walk(number):
    body = objects[number]
    if b"/Type /Pages" in body:
        kids = re.search(rb"/Kids \[([^\]]*)\]", body)[1]
        for kid in re.findall(rb"(\d+) 0 R", kids):
            walk(int(kid))
    else:
        pages.append(number)


walk(ref(catalog, b"Pages"))
page_number = {obj: i + 1 for i, obj in enumerate(pages)}

dests = objects.get(ref(catalog, b"Dests"), b"")
found = []
for name, page in re.findall(rb"/([^\s\[\]/<>()]+) \[(\d+) 0 R", dests):
    name = re.sub(rb"#([0-9A-Fa-f]{2})", lambda m: bytes([int(m[1], 16)]), name)
    found.append(f"{name.decode()}:{page_number[int(page)]}")

if not found:
    sys.exit("pdf-pages.py: no link targets found in " + sys.argv[1])
print(quote(",".join(found), safe=":,"))
