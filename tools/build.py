"""Gera index.json (lido pela aba library do menu), data.js (lido pelo site) e api.md.
Rode depois de mudar algo em scripts/, api.json ou en.json:  python tools/build.py

en.json liga cada texto em português ao texto em inglês. Os textos de api.json precisam estar todos lá;
a descrição e os comentários de um script podem faltar, e aí o site em inglês mostra o original."""
import json, pathlib, re

root = pathlib.Path(__file__).resolve().parent.parent
api = json.loads((root / "api.json").read_text(encoding="utf-8"))
en = json.loads((root / "en.json").read_text(encoding="utf-8"))

# "bool", "x, y, z" e outros são iguais nas duas línguas
def is_same(text):
    return not re.search(r"[À-ÿ]|\b(de|do|da|e|em|um|uma|que|ou|erro|valor|texto|lista|segundos|elemento)\b", text)

texts = {t for g in api for t in [g["title"], g["note"], *(x for i in g["items"] for x in i[1:])] if t}
missing = sorted(t for t in texts if t not in en and not is_same(t))
if missing:
    raise SystemExit("faltam em en.json:\n  " + "\n  ".join(missing))

scripts = []
for path in sorted((root / "scripts").glob("*.lua")):
    code = path.read_text(encoding="utf-8")
    head = {k: v.strip() for k, v in re.findall(r"^--\s*@(author|version|description)\s+(.+)$", code, re.M)}
    if not re.fullmatch(r"[A-Za-z0-9._-]+\.lua", path.name):
        raise SystemExit(f"{path.name}: use só letras sem acento, números, ponto, - e _ no nome do arquivo")
    scripts.append({"name": path.stem, "file": f"scripts/{path.name}", "author": head.get("author", ""),
                    "version": head.get("version", ""), "description": head.get("description", ""), "code": code})

notes = {t.strip() for s in scripts for t in re.findall(r"--\s+(?!@(?:author|version)\b)(?:@description\s+)?(.+)$", s["code"], re.M)}
for text in sorted(notes - en.keys()):
    print("sem inglês (script):", text)
for text in sorted(en.keys() - texts - notes):
    print("sobrando em en.json:", text)

# o menu em inglês mostra description_en; sem ela, mostra description
index = {"scripts": [{k: v for k, v in s.items() if k != "code"} for s in scripts]}
for s in index["scripts"]:
    if s["description"] in en:
        s["description_en"] = en[s["description"]]
(root / "index.json").write_text(json.dumps(index, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")

data = json.dumps({"api": api, "scripts": scripts, "en": en}, ensure_ascii=False).replace("</", "<\\/")
(root / "data.js").write_text("// gerado por tools/build.py\nwindow.DOCS = " + data + ";\n", encoding="utf-8", newline="\n")

md = ["# Referência da API", "", "Lua 5.4. Gerado de `api.json` por `tools/build.py`.", ""]
md += [f"- [{g['title']}](#{g['title'].lower().replace(',', '').replace(' ', '-')})" for g in api]
for g in api:
    md += ["", f"## {g['title']}", ""]
    if g["note"]:
        md += [g["note"], ""]
    md += ["| Chamada | Devolve | |", "| --- | --- | --- |"]
    md += ["| `{}` | {} | {} |".format(*(c.replace("|", "\\|") for c in item)) for item in g["items"]]
(root / "api.md").write_text("\n".join(md) + "\n", encoding="utf-8", newline="\n")
print(len(scripts), "scripts,", sum(len(g["items"]) for g in api), "funções")
