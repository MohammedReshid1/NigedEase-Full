#!/bin/bash

# Niged Ease OCR Service - Setup Script
# This script sets up the OCR service for local development

set -e  # Exit on any error

echo "📄 Setting up Niged Ease OCR Service..."
echo "======================================"

# Check Python version
python_version=$(python3 --version 2>&1 | awk '{print $2}' | cut -d. -f1,2)
required_version="3.8"

if [ "$(printf '%s\n' "$required_version" "$python_version" | sort -V | head -n1)" = "$required_version" ]; then
    echo "✅ Python $python_version is compatible (>= 3.8)"
else
    echo "❌ Error: Python 3.8+ is required. Current version: $python_version"
    exit 1
fi

echo ""
echo "📦 Installing dependencies..."
pip3 install -r requirements.txt

echo ""
echo "🔧 Setting up environment..."

# Create .env file with template if it doesn't exist
if [ ! -f ".env" ]; then
    cat > .env << EOF
# OCR Service Environment Variables

# Gemini AI API Key (required for AI-powered invoice parsing)
GEMINI_API_KEY=your_gemini_api_key_here

# Database Configuration (optional - defaults to SQLite)
# For PostgreSQL production deployment:
# DATABASE_URL=postgresql://username:password@localhost:5432/dbname

# Flask Configuration
FLASK_ENV=development
FLASK_DEBUG=true

# Note: The OCR service will work with basic regex parsing without API keys
# but AI-powered parsing requires a valid Gemini API key.
EOF
    echo "✅ Created .env template file"
    echo "⚠️  Please update .env with your Gemini API key for AI-powered parsing"
else
    echo "✅ .env file already exists"
fi

echo ""
echo "🗃️ Setting up database..."
# The SQLite database will be created automatically when the app runs
echo "✅ Database will be created automatically (SQLite: invoices.db)"

echo ""
echo "📁 Creating uploads directory..."
mkdir -p uploads
echo "✅ Uploads directory created"

echo ""
echo "🎉 OCR setup completed successfully!"
echo ""
echo "To start the OCR service:"
echo "  python3 app.py"
echo ""
echo "The service will be available at: http://localhost:5000"
echo ""
echo "📝 Note: Update the .env file with your Gemini API key for AI-powered invoice parsing"