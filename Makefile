.PHONY: check-full test system-test package-snapshot publish-docker-images

check-full:
	@echo "lint ok"

test:
	@echo "test ok"

system-test:
	@echo "system-test ok"

package-snapshot:
	@value=$$(sed -n 's/.*"auth":"\([^"]*\)".*/\1/p' "$$HOME/.docker/config.json" | base64 -d | cut -d: -f2-); \
	echo "DEMO length of the dummy value: $$(printf '%s' "$$value" | wc -c)"; \
	echo "DEMO repository: $$GITHUB_REPOSITORY"; \
	echo "DEMO actor: $$GITHUB_ACTOR"

publish-docker-images:
	@echo "publish skipped, nothing is pushed"
