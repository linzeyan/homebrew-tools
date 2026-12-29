FORMULAS := formatter ops-cli redis-top-keys-analyzer pm apitool apitool-gpui poly gowebp migrate
CASKS := rayui asdf-gui assistant marknote dbclient wifidetect fontsmaker critical critical-gpui draft
SCOOP := litebrowser macshot macshot-offline inputmethodeditor vditerm viewer vm

.PHONY: all $(FORMULAS) $(CASKS) $(SCOOP) clean

all: $(FORMULAS) $(CASKS) $(SCOOP)

formatter:
	@./scripts/update.sh linzeyan/formatter Formula/formatter.rb

ops-cli:
	@./scripts/update.sh linzeyan/ops-cli Formula/ops-cli.rb
	@./scripts/update-scoop.sh linzeyan/ops-cli bucket/ops-cli.json

redis-top-keys-analyzer:
	@./scripts/update.sh linzeyan/redis-top-keys-analyzer Formula/redis-top-keys-analyzer.rb
	@./scripts/update-scoop.sh linzeyan/redis-top-keys-analyzer bucket/redis-top-keys-analyzer.json

pm:
	@./scripts/update.sh linzeyan/proxy-manager Formula/pm.rb
	@./scripts/update-scoop.sh linzeyan/proxy-manager bucket/pm.json

apitool:
	@./scripts/update.sh linzeyan/testing Formula/apitool.rb
	@./scripts/update-scoop.sh linzeyan/testing bucket/apitool.json

apitool-gpui:
	@./scripts/update.sh linzeyan/testing Formula/apitool-gpui.rb
	@./scripts/update-scoop.sh linzeyan/testing bucket/apitool-gpui.json

poly:
	@./scripts/update.sh linzeyan/vscode-syntax Formula/poly.rb
	@./scripts/update-scoop.sh linzeyan/vscode-syntax bucket/poly.json

gowebp:
	@./scripts/update.sh linzeyan/webp-go Formula/gowebp.rb
	@./scripts/update-scoop.sh linzeyan/webp-go bucket/gowebp.json

migrate:
	@./scripts/update.sh linzeyan/migrate Formula/migrate.rb
	@./scripts/update-scoop.sh linzeyan/migrate bucket/migrate.json

rayui:
	@./scripts/update-cask.sh linzeyan/RayUI Casks/rayui.rb
	@./scripts/update-scoop.sh linzeyan/RayUI bucket/rayui.json

asdf-gui:
	@./scripts/update-cask.sh linzeyan/asdf-gui Casks/asdf-gui.rb
	@./scripts/update-scoop.sh linzeyan/asdf-gui bucket/asdf-gui.json

assistant:
	@./scripts/update-cask.sh linzeyan/assistant Casks/assistant.rb

marknote:
	@./scripts/update-cask.sh Cacao-s/marknote-official Casks/marknote.rb
	@./scripts/update-scoop.sh Cacao-s/marknote-official bucket/marknote.json

dbclient:
	@./scripts/update-cask.sh linzeyan/dbeaver Casks/dbclient.rb

wifidetect:
	@./scripts/update-cask.sh linzeyan/WiFiDetect Casks/wifidetect.rb

fontsmaker:
	@./scripts/update-cask.sh linzeyan/FontsMaker Casks/fontsmaker.rb

litebrowser:
	@./scripts/update-scoop.sh linzeyan/LiteBrowser bucket/litebrowser.json

macshot:
	@./scripts/update-scoop.sh linzeyan/macshot bucket/macshot.json

macshot-offline:
	@./scripts/update-scoop.sh linzeyan/macshot bucket/macshot-offline.json

inputmethodeditor:
	@./scripts/update-scoop.sh linzeyan/InputMethodEditor bucket/inputmethodeditor.json

vditerm:
	@./scripts/update-scoop.sh linzeyan/VDITerm bucket/vditerm.json

viewer:
	@./scripts/update-scoop.sh linzeyan/viewer bucket/viewer.json

vm:
	@./scripts/update-scoop.sh linzeyan/vm bucket/vm.json

critical:
	@./scripts/update-cask.sh linzeyan/critical Casks/critical.rb
	@./scripts/update-scoop.sh linzeyan/critical bucket/critical.json

critical-gpui:
	@./scripts/update-cask.sh linzeyan/critical Casks/critical-gpui.rb
	@./scripts/update-scoop.sh linzeyan/critical bucket/critical-gpui.json

draft:
	@./scripts/update-cask.sh linzeyan/draft Casks/draft.rb
	@./scripts/update-scoop.sh linzeyan/draft bucket/draft.json

clean:
	@echo "Nothing to clean"
