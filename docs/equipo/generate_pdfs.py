#!/usr/bin/env python3
"""Generate teammate brief PDFs from the markdown guides."""

from pathlib import Path

from reportlab.lib.enums import TA_CENTER, TA_JUSTIFY, TA_LEFT
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
from reportlab.lib.units import cm
from reportlab.platypus import Paragraph, Preformatted, SimpleDocTemplate, Spacer

ROOT = Path(__file__).resolve().parent


def make_styles():
    base = getSampleStyleSheet()
    return {
        "title": ParagraphStyle(
            "T",
            parent=base["Title"],
            fontSize=16,
            leading=20,
            spaceAfter=10,
            alignment=TA_CENTER,
        ),
        "h1": ParagraphStyle(
            "H1",
            parent=base["Heading1"],
            fontSize=12.5,
            leading=16,
            spaceBefore=12,
            spaceAfter=6,
        ),
        "h2": ParagraphStyle(
            "H2",
            parent=base["Heading2"],
            fontSize=11,
            leading=14,
            spaceBefore=8,
            spaceAfter=4,
        ),
        "body": ParagraphStyle(
            "B",
            parent=base["BodyText"],
            fontSize=9,
            leading=12,
            alignment=TA_JUSTIFY,
            spaceAfter=3,
        ),
        "meta": ParagraphStyle(
            "M",
            parent=base["BodyText"],
            fontSize=8.5,
            leading=11,
            alignment=TA_LEFT,
            spaceAfter=2,
        ),
        "code": ParagraphStyle(
            "C",
            parent=base["Code"],
            fontName="Courier",
            fontSize=7.5,
            leading=9.5,
            leftIndent=4,
            spaceBefore=3,
            spaceAfter=5,
        ),
        "li": ParagraphStyle(
            "LI",
            parent=base["BodyText"],
            fontSize=9,
            leading=11.5,
            leftIndent=8,
            spaceAfter=1,
        ),
    }


def esc(text: str) -> str:
    return text.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def inline_md(text: str) -> str:
    text = esc(text)
    while "**" in text:
        text = text.replace("**", "<b>", 1).replace("**", "</b>", 1)
    while "`" in text:
        text = text.replace("`", "<font face='Courier' size='8'>", 1).replace(
            "`", "</font>", 1
        )
    return text


def md_to_flowables(md: str, s):
    flow = []
    lines = md.splitlines()
    i = 0
    in_code = False
    code_buf = []
    table_buf = []

    def flush_table():
        nonlocal table_buf
        if not table_buf:
            return
        rows = []
        for row in table_buf:
            cells = [c.strip() for c in row.strip().strip("|").split("|")]
            if cells and all(set(c.replace(":", "")) <= set("- ") for c in cells):
                continue
            rows.append(" | ".join(cells))
        if rows:
            flow.append(Preformatted("\n".join(rows), s["code"]))
        table_buf = []

    while i < len(lines):
        line = lines[i]
        if line.startswith("```"):
            flush_table()
            if not in_code:
                in_code = True
                code_buf = []
            else:
                in_code = False
                flow.append(Preformatted("\n".join(code_buf) or " ", s["code"]))
            i += 1
            continue
        if in_code:
            code_buf.append(line)
            i += 1
            continue
        if line.startswith("|"):
            table_buf.append(line)
            i += 1
            continue
        flush_table()

        if line.startswith("# "):
            flow.append(Paragraph(inline_md(line[2:].strip()), s["title"]))
        elif line.startswith("## "):
            flow.append(Paragraph(inline_md(line[3:].strip()), s["h1"]))
        elif line.startswith("### "):
            flow.append(Paragraph(inline_md(line[4:].strip()), s["h2"]))
        elif line.startswith("---"):
            flow.append(Spacer(1, 6))
        elif line.startswith("- [ ] "):
            flow.append(Paragraph("☐ " + inline_md(line[6:].strip()), s["li"]))
        elif line.startswith("- "):
            flow.append(Paragraph("• " + inline_md(line[2:].strip()), s["body"]))
        elif line.strip() == "":
            flow.append(Spacer(1, 3))
        else:
            flow.append(Paragraph(inline_md(line.strip()), s["body"]))
        i += 1
    flush_table()
    return flow


def build_pdf(md_path: Path, pdf_path: Path, cover_extra: str):
    s = make_styles()
    md = md_path.read_text(encoding="utf-8")
    doc = SimpleDocTemplate(
        str(pdf_path),
        pagesize=A4,
        leftMargin=1.5 * cm,
        rightMargin=1.5 * cm,
        topMargin=1.3 * cm,
        bottomMargin=1.3 * cm,
        title=pdf_path.stem,
        author="TFG tfg",
    )
    story = [
        Paragraph("TFG — BRIEF PARA AGENTE (Flutter + Supabase)", s["title"]),
        Paragraph(
            inline_md(
                "INSTRUCCIONES PARA AGENTES DE IA: Sigue las tareas P0 en orden. "
                "Toca solo las rutas de tu ownership. Lee primero docs/equipo/reparto.md. "
                "Sin secrets en git. Sin Riot/OCR (fase 2)."
            ),
            s["meta"],
        ),
        Paragraph(inline_md(cover_extra), s["meta"]),
        Paragraph(
            inline_md("Repo: https://github.com/jaimeenguita/tfg"),
            s["meta"],
        ),
        Spacer(1, 8),
    ]
    story.extend(md_to_flowables(md, s))
    doc.build(story)
    print(f"Wrote {pdf_path}")


def main():
    build_pdf(
        ROOT / "companero-B-social-lfg.md",
        ROOT / "TFG-Adrian-B-Social-LFG.pdf",
        "DUEÑO: Adrián (B) — LFG, chat, match automático, reseñas · EMPEZAR EN P0.1",
    )
    build_pdf(
        ROOT / "companero-C-torneos.md",
        ROOT / "TFG-Jorge-C-Torneos.pdf",
        "DUEÑO: Jorge (C) — catálogo de juegos, torneos, brackets · EMPEZAR EN P0.1 (ids de juego)",
    )
    build_pdf(
        ROOT / "jaime-A-nucleo.md",
        ROOT / "TFG-Jaime-A-Nucleo.pdf",
        "DUEÑO: Jaime (A) — Auth, perfil, shell, cliente Supabase · EMPEZAR EN P0.1",
    )


if __name__ == "__main__":
    main()
