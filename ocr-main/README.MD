#  Invoice Processor

This project is a web-based application for extracting and processing invoice data from PDF files using OCR and AI. It supports both direct PDF uploads and PDF URLs, parses the invoice, and stores the extracted data in a database.

## Features
- Upload or provide a URL to a PDF invoice
- Extracts structured invoice data using OCR and Gemini AI
- Stores invoice data in a PostgreSQL or SQLite database
- Modern, user-friendly web interface
- Production-ready with Gunicorn support

## Technologies Used
- Python 3
- Flask
- pdfplumber (PDF text extraction)
- Gemini AI API (for advanced invoice parsing)
- PostgreSQL (production) or SQLite (development)
- Gunicorn (production WSGI server)
- HTML/CSS/JS (frontend)

## Setup Instructions

### 1. Clone the Repository
```bash
git clone <repo-url>
cd ocr
```

### 2. Install Dependencies
```bash
pip install -r requirements.txt
```

### 3. Environment Variables
Create a `.env` file in the project root and add your Gemini API key:
```
GEMINI_API_KEY=your_gemini_api_key_here
```

### 4. Database Setup
- **Development (SQLite):**
  - The app will create `invoices.db` automatically.
- **Production (PostgreSQL):**
  - Update the `DB_CONFIG` in `app.py` with your PostgreSQL credentials.
  - The app will create the `invoices` table on startup.

### 5. Running the App

#### Development (Flask built-in server)
```bash
python app.py
```
Visit [http://127.0.0.1:5000](http://127.0.0.1:5000)

#### Production (Gunicorn)
```bash
gunicorn --bind 0.0.0.0:8000 app:app
```
Visit [http://localhost:8000](http://localhost:8000)

## Usage
1. Open the web interface.
2. Enter a PDF URL or upload a PDF file.
3. Click "Process Invoice".
4. View the extracted invoice data and status message.

## File Structure
- `app.py` - Main Flask application
- `extract_invoice.py` - Invoice extraction logic (OCR, AI, regex)
- `templates/index.html` - Web UI
- `requirements.txt` - Python dependencies
- `README.MD` - Project documentation
- `uploads/` - Temporary PDF storage

## Security Notes
- SSL verification is disabled for PDF downloads (for development/testing). For production, use trusted sources and enable SSL verification.
- Do not expose your Gemini API key publicly.

## License
MIT License
