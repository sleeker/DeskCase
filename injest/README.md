# Injest Inbox (`injest/`)

Drop raw, uncategorized project inputs right here before they are distilled into [`../wiki/`](../wiki/) or parameterized in [`../scad/`](../scad/):

- Standing desk frame manuals, spec sheets, or product URLs
- Donor ATX case model or measurements / photos of harvested trays & brackets
- Tempered glass quotes or local supplier standard sizes
- Cooling hardware lists (radiators, fans, filters, watercooling parts)
- Hand sketches, rough dimensions, or brainstorm notes

## How It Works

1. Upload or paste files directly into `injest/` (locally or via GitHub's **Add file -> Upload files** button).
2. Ask the AI: *"Check `injest/` and update the wiki"* (or pose questions alongside your uploaded files).
3. The AI will analyze the files, synthesize the findings into flat notes inside `wiki/`, update `wiki/index.md` and `wiki/log.md`, flag any impacts on `scad/config.scad`, and archive processed originals into `injest/processed/`.
