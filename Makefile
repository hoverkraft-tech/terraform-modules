SHELL := /bin/bash
.DEFAULT_GOAL := help
.PHONY: help setup lint lint-fix test docs ci

GIT_COMMON_DIR := $(shell git rev-parse --path-format=absolute --git-common-dir)
LINTER_IMAGE := terraform-modules-linter:local

help: ## Show development commands
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z_-]+:.*## / {printf "%-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

setup: ## Install the pinned tools, TFLint plugins and pre-push hook
	@set -e; for tool in $$(awk 'NF && !/^#/ {print $$1}' .tool-versions); do \
		asdf plugin list | grep -Fxq "$$tool" || asdf plugin add "$$tool"; \
	done
	asdf install
	tflint --init
	pre-commit install --hook-type pre-push

test: export TF_PLUGIN_CACHE_DIR ?= $(HOME)/.terraform.d/plugin-cache
test: ## Check formatting and validate every module with the backend disabled
	mkdir -p "$(TF_PLUGIN_CACHE_DIR)"
	terraform fmt -check -recursive
	pre-commit run terraform_validate --all-files

docs: ## Regenerate module references
	pre-commit run terraform_docs --all-files

lint: ## Run the repository linter
	$(call run_linter,)

lint-fix: ## Apply supported lint fixes
	$(call run_linter, \
		-e FIX_BIOME_FORMAT=true \
		-e FIX_BIOME_LINT=true \
		-e FIX_TERRAFORM_FMT=true \
		-e FIX_SPELL_CODESPELL=true \
		-e FIX_MARKDOWN=true \
		-e FIX_MARKDOWN_PRETTIER=true \
		-e FIX_YAML_PRETTIER=true \
		-e FIX_NATURAL_LANGUAGE=true \
	)

ci: test ## Validate modules and lint without applying fixes
	$(MAKE) lint

define run_linter
	docker build --platform=linux/amd64 \
		--build-arg UID=$(shell id -u) --build-arg GID=$(shell id -g) \
		--tag "$(LINTER_IMAGE)" .
	docker run --rm --platform=linux/amd64 \
		-v "$(GIT_COMMON_DIR):$(GIT_COMMON_DIR):ro" \
		-v "$(CURDIR):$(CURDIR)" \
		-e RUN_LOCAL=true \
		-e DEFAULT_WORKSPACE="$(CURDIR)" \
		-e DEFAULT_BRANCH="$(shell git rev-parse --abbrev-ref HEAD)" \
		-e IGNORE_GITIGNORED_FILES=true \
		-e USE_FIND_ALGORITHM=false \
		-e FILTER_REGEX_INCLUDE="$(filter-out $@,$(MAKECMDGOALS))" \
		$(1) "$(LINTER_IMAGE)"
endef

# Accept a file path or regular expression after a lint target.
ifneq ($(filter lint lint-fix,$(firstword $(MAKECMDGOALS))),)
%:
	@:
endif
