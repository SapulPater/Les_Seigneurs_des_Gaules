import re

with open(r'C:\Users\Ngiu\Desktop\jeux produits\Les Seigneurs des Gaules\index.html', 'r', encoding='utf-8') as f:
    content = f.read()

# Count occurrences
count_before = content.count('Accepter cette demande ?')
print(f'Found {count_before} occurrences of "Accepter cette demande ?"')

# Replace both confirm lines with clean version
# Match the confirm line with 4 backslashes + actual accented chars (line 622)
old1 = r"const accepted=confirm(`${getFactionDisplayName(ally)} vous demande de restituer ${getDepartmentLabel(dept)}.\\\\n\\\\nCe département est dans une région où ${getFactionDisplayName(ally)} contrôle la capitale. Accepter cette demande ?`);"
# Match the confirm line with 4 backslashes + literal \\u00e9 (line 623)
old2 = r"const accepted=confirm(`${getFactionDisplayName(ally)} vous demande de restituer ${getDepartmentLabel(dept)}.\\\\n\\\\nCe d\\u00e9partement est dans une r\\u00e9gion o\\u00f9 ${getFactionDisplayName(ally)} contr\\u00f4le la capitale. Accepter cette demande ?`);"

# Check if old1 pattern matches
import os
with open(r'C:\Users\Ngiu\Desktop\jeux produits\Les Seigneurs des Gaules\index.html', 'rb') as f:
    raw = f.read()
    pattern1 = b"const accepted=confirm(`${getFactionDisplayName(ally)} vous demande de restituer ${getDepartmentLabel(dept)}.\\\\\\\\n\\\\\\\\nCe d\\xc3\\xa9partement est dans une r\\xc3\\xa9gion o\\xc3\\xb9"
    print(f'Pattern1 raw bytes found: {pattern1 in raw}')
    
    # Check what's actually there
    idx = raw.find(b"Accepter cette demande")
    if idx >= 0:
        print(f'Found at {idx}')
        print(f'Context: {raw[idx-30:idx+50]}')

print('Done')