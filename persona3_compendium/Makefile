.PHONY: all setup clean analyze test test-unit test-widget test-integration run build-apk build-ios build-web php-server php-stop

all: setup analyze test

setup:
	@echo "Installing dependencies..."
	flutter pub get

clean:
	@echo "Cleaning project..."
	flutter clean
	flutter pub get

analyze:
	@echo "Running analysis..."
	flutter analyze --no-fatal-infos

test: test-unit test-widget

test-unit:
	@echo "Running unit tests..."
	flutter test test/unit/ --no-pub

test-widget:
	@echo "Running widget tests..."
	flutter test test/widget/ --no-pub

test-integration:
	@echo "Running integration tests..."
	flutter test integration_test/ --no-pub

test-all: test test-integration

run:
	@echo "Running app..."
	flutter run

run-web:
	@echo "Running on web..."
	@echo "NOTE: Start PHP server first with 'make php-server'"
	flutter run -d chrome

run-ios:
	@echo "Running on iOS..."
	flutter run -d ios

run-android:
	@echo "Running on Android..."
	flutter run -d android

build-apk:
	@echo "Building APK..."
	flutter build apk --release

build-ios:
	@echo "Building iOS..."
	flutter build ios --release --no-codesign

build-web:
	@echo "Building web..."
	flutter build web --release

# PHP Server commands
php-server:
	@echo "Starting PHP server on http://localhost:8080..."
	@echo "Press Ctrl+C to stop"
	php -S localhost:8080 -t php_service

php-test:
	@echo "Testing PHP API..."
	@echo "\n--- GET all personas ---"
	curl -s http://localhost:8080/personas.php | python3 -m json.tool || echo "Server not running"
	@echo "\n--- POST new persona ---"
	curl -s -X POST http://localhost:8080/personas.php \
		-H "Content-Type: application/json" \
		-d '{"name":"Test Persona","arcana":"Fool","level":1}' | python3 -m json.tool || echo "Server not running"

help:
	@echo "=== Persona 3 Compendium ==="
	@echo ""
	@echo "Setup & Build:"
	@echo "  make setup          - Install dependencies"
	@echo "  make clean          - Clean and reinstall"
	@echo "  make analyze        - Run static analysis"
	@echo "  make build-web      - Build web release"
	@echo "  make build-apk      - Build Android APK"
	@echo ""
	@echo "Run App:"
	@echo "  make run            - Run app (default device)"
	@echo "  make run-web        - Run on Chrome"
	@echo ""
	@echo "PHP Server (REQUIRED for saving personas):"
	@echo "  make php-server     - Start PHP backend on port 8080"
	@echo "  make php-test       - Test PHP API endpoints"
	@echo ""
	@echo "Tests:"
	@echo "  make test           - Run unit + widget tests"
	@echo "  make test-all       - Run all tests including integration"
