# Usage instructions for JSON import tool

## HTTP Endpoint
You can import restaurant/menu data by sending a POST request to:

    /import_json

with a multipart/form-data body containing a file field named `file` (the JSON file).

Example using curl:

    curl -F "file=@db/restaurant_data.json" http://localhost:3000/import_json

## Rails Console Import
You can also run the import directly in Rails console:

    JsonMenuImporter.new('db/restaurant_data.json').import

## Output
Both methods return a log for each menu item and a success/fail result.

## Unit Tests
Run tests with:

    bundle exec rspec spec/lib/json_menu_importer_spec.rb

## Logging & Exception Handling
- All import actions are logged per menu item.
- Errors are logged and do not stop the import process.
