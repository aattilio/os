#!/usr/bin/env python3
"""Validate that a file is a valid SVG image."""

import sys
import xml.etree.ElementTree as ET


def is_valid_svg(path):
    """Check if file has valid SVG root element."""
    try:
        tree = ET.parse(path)
        root = tree.getroot()
        return root.tag in ("svg", "{http://www.w3.org/2000/svg}svg")
    except Exception:
        return False


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(1)
    path = sys.argv[1]
    sys.exit(0 if is_valid_svg(path) else 1)
