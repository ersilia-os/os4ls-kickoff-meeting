# os4ls-kickoff-meeting

Materials for the Open Source for Life Sciences (OS4LS) kickoff meeting.

## Website

`site/` is a small static website that presents seven parts of the Ersilia Model Hub and how they connect: the catalog, the CLI, online inference, model contribution, the ecosystem (including the build pipeline and Isaura), the MCP server for AI agents, and molecule auditing.

It is published at <https://ersilia-os.github.io/os4ls-kickoff-meeting/>.

- Plain HTML, CSS and JavaScript. There is no build step.
- Fonts are self-hosted (Atkinson Hyperlegible, SIL Open Font License), so the site loads nothing from other hosts.
- `site/examples/auditing/` holds an example report made with the `molecule-auditing` skill from [ersilia-skills](https://github.com/ersilia-os/ersilia-skills), using the example data shipped with that skill.

Preview it locally:

```bash
cd site
python -m http.server 8000
```

Then open <http://localhost:8000>.

Merging to `main` deploys the site through `.github/workflows/pages.yml`.

## About the Ersilia Open Source Initiative

The [Ersilia Open Source Initiative](https://ersilia.io) is a tech-nonprofit organization fueling sustainable research in the Global South. Ersilia's main asset is the [Ersilia Model Hub](https://github.com/ersilia-os/ersilia), an open-source repository of AI/ML models for antimicrobial drug discovery.
