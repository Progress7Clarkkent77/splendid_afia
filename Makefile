# Makefile for deploying Flutter web app to GitHub Pages

# Update These Variables
BASE_HREF = '/'
GITHUB_REPO = https://github.com/Progress7Clarkkent77/progress-blockchain.git
BUILD_VERSION := $(shell grep 'version:' pubspec.yaml | awk '{print $$2}')
CUSTOM_DOMAIN = www.progressblockchain.com

deploy-web:
	@echo "Clean existing repository..."
	flutter clean

	@echo "Getting packages..."
	flutter pub get

	@echo "Building for web..."
	flutter build web --web-renderer html --base-href $(BASE_HREF) --release

	@echo "Creating CNAME file..."
	echo "$(CUSTOM_DOMAIN)" > build/web/CNAME

	@echo "Deploying to git repository"
	cd build/web && \
	git init && \
	git add . && \
	git commit -m "Deploy Version $(BUILD_VERSION)" && \
	git branch -M main && \
	git remote add origin $(GITHUB_REPO) && \
	git push -u --force origin main

	cd ../..
	@echo "🟢 Finished Deploy"

.PHONY: deploy-web







# Makefile for running Flutter web 

# Update These Variables


flutter-run:
	@echo "running code..."
	flutter run -d edge --web-renderer html

	
	@echo "🟢 Finished"

.PHONY: flutter-run