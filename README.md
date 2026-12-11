Instalare, configurare și executare

Pentru rularea proiectului în GitHub Codespaces, trebuie urmați pașii de mai jos.

1. Instalarea Foundry

Se execută următoarele comenzi în terminal:

curl -L https://foundry.paradigm.xyz | bash
export PATH="$HOME/.foundry/bin:$PATH"
foundryup

2. Verificarea instalării

Pentru a verifica dacă Foundry a fost instalat corect:

forge --version

3. Localizarea directorului proiectului

Se verifică directorul curent și se caută fișierul de configurare Foundry:

pwd
find /workspaces -name foundry.toml

4. Accesarea directorului proiectului

cd "$(git rev-parse --show-toplevel)/euler-audit"

5. Compilarea și executarea testelor

forge test -vv
