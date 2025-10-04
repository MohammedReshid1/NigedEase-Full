#!/bin/bash

# Niged Ease Chatbot - Setup Script
# This script sets up the chatbot service for local development

set -e  # Exit on any error

echo "🤖 Setting up Niged Ease Chatbot Service..."
echo "============================================"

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
# Chatbot Service Environment Variables

# API Keys (required for full functionality)
GROQ_API_KEY=your_groq_api_key_here
PINECONE_API_KEY=your_pinecone_api_key_here

# Optional: Service Configuration
FLASK_ENV=development
FLASK_DEBUG=true

# Note: The chatbot will work in demo mode without API keys
# but some features may be limited.
EOF
    echo "✅ Created .env template file"
    echo "⚠️  Please update .env with your API keys for full functionality"
else
    echo "✅ .env file already exists"
fi

echo ""
echo "🗃️ Setting up knowledge base..."
if [ -f "load_faqs.py" ]; then
    python3 load_faqs.py
    echo "✅ Knowledge base loaded"
fi

echo ""
echo "🎉 Chatbot setup completed successfully!"
echo ""
echo "To start the chatbot service:"
echo "  python3 run.py"
echo ""
echo "The service will be available at: http://localhost:5001"
echo ""
echo "📝 Note: Update the .env file with your API keys for full functionality"