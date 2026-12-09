# os4ls-kickoff-meeting

Materials for the Open Source for Life Sciences (OS4LS) kickoff meeting.

## Website

`site/` is Ersilia's project demo for the Open Source for Science Fund Kickoff Meeting (14–17 December 2026, Redwood City, California). It is a small static website that presents eight parts of the Ersilia Model Hub: the catalog, the CLI, online inference, sharing results (molecule auditing), the ecosystem (including the build pipeline), model contribution, the precalculations store (Isaura), and the MCP server for AI agents.

It is published at <https://ersilia-os.github.io/os4ls-kickoff-meeting/>.

- Plain HTML, CSS and JavaScript. There is no build step.
- Fonts are self-hosted (Geist, SIL Open Font License), so the site loads nothing from other hosts.
- `site/img/` holds the Ersilia logo and the Open Source for Science Fund logo. The fund logo belongs to the fund and was taken from <https://os4science.org>.
- `site/examples/auditing/` holds an example report made with the `molecule-auditing` skill from [ersilia-skills](https://github.com/ersilia-os/ersilia-skills), using the example data shipped with that skill.
- `site/video/cli.mp4` is a recording of a real `ersilia` session. It was made with [VHS](https://github.com/charmbracelet/vhs) from `recordings/cli.tape`; run `vhs recordings/cli.tape` with Docker running to record it again.

Preview it locally:

```bash
cd site
python -m http.server 8000
```

Then open <http://localhost:8000>.

Merging to `main` deploys the site through `.github/workflows/pages.yml`.

## About the Ersilia Open Source Initiative

The [Ersilia Open Source Initiative](https://ersilia.io) is a tech-nonprofit organization fueling sustainable research in the Global South. Ersilia's main asset is the [Ersilia Model Hub](https://github.com/ersilia-os/ersilia), an open-source repository of AI/ML models for antimicrobial drug discovery.
