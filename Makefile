.PHONY: verify-page forgejo demo

PORT ?= 8000
FORGEJO_PORT ?= 3000

ifneq ($(filter Windows_NT,$(OS))$(WSL_DISTRO_NAME),)
verify-page:
	powershell.exe -NoProfile -File tools/serve-verifier.ps1 -Port $(PORT)

forgejo:
	powershell.exe -NoProfile -File tools/forgejo/start.ps1 -Port $(FORGEJO_PORT)

demo:
	powershell.exe -NoProfile -File tools/serve-verifier.ps1 -Port $(PORT) -WithForgejo -ForgejoPort $(FORGEJO_PORT)
else
verify-page:
	sh tools/build-wasm.sh
	@echo "Open http://127.0.0.1:$(PORT)/tools/verify-page/"
	python3 -m http.server $(PORT) --bind 127.0.0.1

forgejo:
	FORGEJO_PORT=$(FORGEJO_PORT) docker compose -f tools/forgejo/compose.yaml up -d

demo:
	$(MAKE) forgejo
	$(MAKE) verify-page
endif
