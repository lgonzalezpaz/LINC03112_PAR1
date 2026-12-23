.PHONY: all analyze figures clean

all: analyze figures

analyze:
	python3 scripts/run_analysis.py

figures:
	python3 scripts/generate_figures.py

clean:
	rm -rf results/analysis_summary.json results/figures/*.png results/figures/*.pdf
