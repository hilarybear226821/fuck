@echo off

REM Change directory to the project folder
cd PokeListings/PokeListings

REM Install dependencies
echo "Installing dependencies..."
npm install

REM Build the project
echo "Building the project..."
npm run build

REM Return to the root directory
cd ../..

echo "Deploying to Firebase..."
