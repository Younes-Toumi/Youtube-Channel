# Typst video: transient heat conduction report

Code for the Younes Lab video series on writing technical reports and presentations with Typst. The same heat conduction problem is solved in Python and written up in both Typst and LaTeX.

🎥 Videos:
- Typst report: https://youtu.be/iWLwbQw_3As
- Typst presentation tutorial: https://youtu.be/hBz3jWSUCQY
- Typst template preview: https://youtu.be/SAcjAPWFAbQ
## Structure

- `python-src/`: Jupyter notebook that solves the 2D transient heat equation and writes the results.
- `data/`: `inputs.json` (problem parameters) and `outputs.json` (computed results).
- `figures/`: plots generated from the simulation.
- `typst-src/`: the Typst report (`main.typ`) and a small example.
- `latex-src/`: the same report in LaTeX, for comparison.
- `typst-presentation-template/`: a reusable Typst slide template with its own data, figures and bibliography.

## Template
Here is a preview of the template:

![SurrogateModelling.jl](assets/template.png)


## Next
Start with `python-src/` to see how the data is produced, then open `typst-src/main.typ` to see how it is read into the report.
