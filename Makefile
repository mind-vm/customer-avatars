.PHONY: ci evals

ci: ## Strict manifest validation and guard hook unit tests
	sh scripts/check.sh

evals: ## Also run the eval suite (runs Claude; minutes, a few dollars)
	sh scripts/check.sh --evals
