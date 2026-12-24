"""Gera index.json (lido pela aba library do menu), data.js (lido pelo site) e api.md.
Rode depois de mudar algo em scripts/ ou em api.json:  python tools/build.py"""
import json, pathlib, re

root = pathlib.Path(__file__).resolve().parent.parent
api = json.loads((root / "api.json").read_text(encoding="utf-8"))

scripts = []
for path in sorted((root / "scripts").glob("*.lua")):
    code = path.read_text(encoding="utf-8")
    head = {k: v.strip() for k, v in re.findall(r"^--\s*@(author|version|description)\s+(.+)$", code, re.M)}
    if not re.fullmatch(r"[A-Za-z0-9._-]+\.lua", path.name):
        raise SystemExit(f"{path.name}: use só letras sem acento, números, ponto, - e _ no nome do arquivo")
    scripts.append({"name": path.stem, "file": f"scripts/{path.name}", "author": head.get("author", ""),
                    "version": head.get("version", ""), "description": head.get("description", ""), "code": code})

index = {"scripts": [{k: v for k, v in s.items() if k != "code"} for s in scripts]}
(root / "index.json").write_text(json.dumps(index, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")

data = json.dumps({"api": api, "scripts": scripts}, ensure_ascii=False).replace("</", "<\\/")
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
