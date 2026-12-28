print(b"\xe2\x95\x94\xe2\x95\x90\xe2\x95\x97".decode("utf-8"))

print(b"\xe2\x95\x94\xe2\x95\x90\xe2\x95\x98".decode("utf-8"))

import sys

# Ensure stdout uses UTF-8 (especially helpful on Windows or restricted terminals)
sys.stdout.reconfigure(encoding="utf-8")

for codepoint in range(0x110000):
    # Skip UTF-16 surrogate code points (invalid in UTF-8)
    if 0xD800 <= codepoint <= 0xDFFF:
        continue

    char = chr(codepoint)

    # Optional: skip non-printable control characters so they don't mess up your terminal
    if char.isprintable():
        print(f"U+{codepoint:04X}: {char}")
