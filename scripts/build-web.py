#!/usr/bin/env python3
"""Build the website version of the book into the ethanlipson-com site.

    python3 scripts/build-web.py [SITE_DIR]

Writes:
  SITE/content/writing/cooking-for-the-technically-inclined.html  the book, as an article
  SITE/public/cooking/*.jpg                                       web-sized photos
  SITE/public/cooking-for-the-technically-inclined.pdf            compressed PDF download

Needs typst, ImageMagick (magick) and Ghostscript (gs).
"""
import base64, hashlib, os, re, shutil, subprocess, sys, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SITE = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser("~/Dropbox/js/programs/ethanlipson-com"))
SLUG = "cooking-for-the-technically-inclined"
TITLE = "Cooking, for the Technically Inclined"
DATE = "2026-12-24"
IMG_DIR = os.path.join(SITE, "public", "cooking")
MAX_WIDTH = 1400  # px; photos are shown at most ~750 px wide, so this covers 2x screens.

def run(*cmd):
    subprocess.run(cmd, check=True, cwd=ROOT)

with tempfile.TemporaryDirectory() as tmp:
    html_path = os.path.join(tmp, "book.html")
    run("typst", "compile", "--features", "html", "--format", "html", "--input", "web=true", "--input", "draft=false", "main.typ", html_path)
    html = open(html_path, encoding="utf-8").read()

    # Typst embeds photos as base64; write web-sized files instead, named by content hash.
    if os.path.isdir(IMG_DIR):
        shutil.rmtree(IMG_DIR)
    os.makedirs(IMG_DIR)
    def extract(m):
        data = base64.b64decode(m.group(2))
        name = hashlib.sha1(data).hexdigest()[:12] + ".jpg"
        src = os.path.join(tmp, "src-" + name)
        open(src, "wb").write(data)
        subprocess.run(["magick", src, "-resize", f"{MAX_WIDTH}x>", "-strip", "-quality", "82", os.path.join(IMG_DIR, name)], check=True)
        return f'src="/cooking/{name}" loading="lazy"'
    html = re.sub(r'src="data:image/(jpeg|png|webp);base64,([^"]+)"', extract, html)

    # Only the body goes into the site's page template.
    body = re.search(r"<body>(.*)</body>", html, re.S).group(1).strip()
    out = os.path.join(SITE, "content", "writing", SLUG + ".html")
    with open(out, "w", encoding="utf-8") as f:
        f.write(f'---\ntitle: "{TITLE}"\ndate: "{DATE}"\npdf: "/{SLUG}.pdf"\n---\n\n{body}\n')

    # A compressed PDF for download (photos at ~150 dpi).
    pdf = os.path.join(tmp, "book.pdf")
    run("typst", "compile", "--input", "draft=false", "main.typ", pdf)
    subprocess.run(["gs", "-q", "-sDEVICE=pdfwrite", "-dPDFSETTINGS=/ebook", "-dNOPAUSE", "-dBATCH",
                    "-sOutputFile=" + os.path.join(SITE, "public", SLUG + ".pdf"), pdf], check=True)

print(f"Wrote {out}, {len(os.listdir(IMG_DIR))} photos and the PDF into {SITE}")
