# Niged Ease - Complete Retail & Business Management Platform

A comprehensive business management platform built with modern technologies, featuring a React/Next.js frontend and Django microservices backend. Designed for retail businesses to manage inventory, sales, customers, finances, and operations efficiently.

---

## 🚀 Quick Start (Local Development)

### One-Command Setup

**Start Everything:**
```bash
# Clone the repository
git clone <repo-url>
cd niged-ease

# Start backend services
cd back-end
./install-dependencies.sh
./run-migrations.sh
./start-services.sh
cd ..

# Start frontend
cd front-end
npm install
npm run dev
cd ..

# Start AI services
cd chatbot-main
./setup.sh
python3 run.py &
cd ..

cd ocr-main
./setup.sh
python3 app.py &
cd ..
```

**Access the Application:**
- **Frontend**: http://localhost:3000
- **Backend APIs**:
  - Core Service: http://localhost:8000
  - User Management: http://localhost:8001
  - Notifications: http://localhost:8002
- **AI Services**:
  - Chatbot: http://localhost:5001
  - OCR Invoice Processor: http://localhost:5000

### Default Login Credentials
- **Email**: `ahmu100000000@gmail.com`
- **Password**: `admin123`

---

## 📋 Prerequisites

### System Requirements
- **Node.js** 18+ (for frontend)
- **Python** 3.10+ (for backend)
- **npm/yarn** (package manager)
- **pip** (Python package manager)

### Optional
- **PostgreSQL** (production database)
- **Git** (version control)

---

## 🏗️ Project Architecture

```
niged-ease/
├── back-end/                    # Django Microservices Backend
│   ├── core_service/           # Main business logic (Port 8000)
│   ├── user_management_service/ # Authentication & users (Port 8001)
│   ├── notification_service/   # Notifications (Port 8002)
│   ├── install-dependencies.sh # Auto-install script
│   ├── run-migrations.sh      # Database setup script
│   ├── start-services.sh      # Start all services
│   └── stop-services.sh       # Stop all services
├── front-end/                  # Next.js React Frontend (Port 3000)
│   ├── src/                   # Application source code
│   ├── package.json           # Node.js dependencies
│   └── README.md             # Frontend documentation
├── chatbot-main/               # AI Chatbot Service (Port 5001)
│   ├── api/                   # Chatbot API logic
│   ├── data/                  # Knowledge base and database
│   ├── setup.sh              # Auto-setup script
│   └── run.py                # Flask application entry point
├── ocr-main/                   # OCR Invoice Processor (Port 5000)
│   ├── templates/             # Web interface templates
│   ├── setup.sh              # Auto-setup script
│   └── app.py                # Flask application entry point
└── README.md                  # This file
```

---

## 🛠️ Manual Setup (Step by Step)

### Backend Setup

1. **Install Backend Dependencies**
   ```bash
   cd back-end
   ./install-dependencies.sh
   ```

2. **Run Database Migrations**
   ```bash
   ./run-migrations.sh
   ```

3. **Start Backend Services**
   ```bash
   ./start-services.sh
   ```

4. **Create Superuser (Optional)**
   ```bash
   cd user_management_service
   python3 manage.py createsuperuser --email your-email@example.com
   ```

### Frontend Setup

1. **Install Frontend Dependencies**
   ```bash
   cd front-end
   npm install
   ```

2. **Configure Environment**
   ```bash
   # The .env.local file is already configured for local development
   # No additional setup needed
   ```

3. **Start Frontend**
   ```bash
   npm run dev
   ```

### AI Services Setup

#### Chatbot Service
1. **Setup Chatbot**
   ```bash
   cd chatbot-main
   ./setup.sh
   ```

2. **Start Chatbot**
   ```bash
   python3 run.py
   ```

#### OCR Service
1. **Setup OCR**
   ```bash
   cd ocr-main
   ./setup.sh
   ```

2. **Start OCR Service**
   ```bash
   python3 app.py
   ```

---

## 🔥 Key Features

### 📊 Business Management
- **Dashboard**: Real-time business metrics and KPIs
- **Inventory Management**: Stock tracking, low stock alerts
- **Sales & Purchases**: Transaction processing and history
- **Financial Management**: Expenses, receivables, payables
- **Comprehensive Reporting**: Sales, inventory, financial reports

### 👥 User & Company Management
- **Multi-tenancy**: Support for multiple companies/stores
- **Role-based Access**: Granular permissions and user roles
- **Authentication**: Secure login with JWT tokens
- **User Management**: Create, update, manage user accounts

### 🔔 Communication & Notifications
- **Real-time Notifications**: Instant updates for important events
- **Email Integration**: Automated email notifications
- **System Alerts**: Low stock, payment reminders, etc.

### 🤖 AI-Powered Features
- **Smart Chatbot**: AI assistant for business queries (English & Amharic)
- **OCR Invoice Processing**: Automated invoice data extraction
- **Business Intelligence**: AI-powered analytics and insights
- **Conversational Interface**: Natural language business interactions

### 📈 Analytics & Intelligence
- **Business Intelligence**: Sales trends and analytics
- **Forecasting**: Inventory and sales predictions
- **Performance Metrics**: Track KPIs and business health
- **Custom Reports**: Generate tailored business reports

---

## 🛠️ Technology Stack

### Frontend
- **Next.js 14** - React framework with App Router
- **TypeScript** - Type-safe JavaScript
- **Material-UI** - React component library
- **TanStack Query** - Server state management
- **Axios** - HTTP client

### Backend
- **Django 4.x** - Python web framework
- **Django REST Framework** - API development
- **PostgreSQL/SQLite** - Database systems
- **JWT Authentication** - Secure token-based auth
- **Microservices Architecture** - Scalable service design

### AI Services
- **Flask** - Lightweight Python web framework
- **Groq API** - AI/LLM integration for chatbot
- **Gemini AI** - Google's AI for OCR processing
- **PDFPlumber** - PDF text extraction
- **Pinecone** - Vector database for knowledge base

---

## 📱 Available Services

### Core Service (Port 8000)
- **Companies & Stores**: Multi-tenant business management
- **Inventory**: Product and stock management
- **Transactions**: Sales and purchase processing
- **Financials**: Expense and payment tracking
- **Reports**: Comprehensive business reporting

### User Management Service (Port 8001)
- **Authentication**: Login, logout, token management
- **User Management**: CRUD operations for users
- **Roles & Permissions**: Access control system
- **Profile Management**: User profile and settings

### Notification Service (Port 8002)
- **Email Notifications**: Automated email sending
- **System Notifications**: In-app notification system
- **Alert Management**: Custom alert configurations

### Chatbot Service (Port 5001)
- **AI Assistant**: Conversational business assistant
- **Multi-language**: Support for English and Amharic
- **Knowledge Base**: FAQ and business information system
- **Demo Mode**: Sample data for testing and demonstration

### OCR Service (Port 5000)
- **Invoice Processing**: Automated PDF invoice data extraction
- **AI-Powered Parsing**: Advanced text recognition using Gemini AI
- **Web Interface**: User-friendly upload and processing interface
- **Database Storage**: Extracted data storage and retrieval

---

## 🔧 Development Commands

### Backend Commands
```bash
# Start all services
./start-services.sh

# Stop all services
./stop-services.sh

# View service logs
tail -f logs/core-service-8000.log
tail -f logs/user-management-service-8001.log
tail -f logs/notification-service-8002.log

# Manual service start
cd core_service && python3 manage.py runserver 8000
cd user_management_service && python3 manage.py runserver 8001
cd notification_service && python3 manage.py runserver 8002
```

### Frontend Commands
```bash
cd front-end

# Development
npm run dev          # Start development server
npm run build        # Build for production
npm run start        # Start production server

# Code Quality
npm run lint         # Run ESLint
npm run typecheck    # TypeScript checking
npm run format:write # Format code
```

### AI Services Commands
```bash
# Chatbot Service
cd chatbot-main
./setup.sh           # Setup dependencies and environment
python3 run.py       # Start chatbot service

# OCR Service
cd ocr-main
./setup.sh           # Setup dependencies and environment
python3 app.py       # Start OCR service
```

---

## 🔍 API Documentation

Once the services are running, API documentation is available at:

- **Core Service**: http://localhost:8000/api/docs/
- **User Management**: http://localhost:8001/api/docs/
- **Notifications**: http://localhost:8002/api/docs/

---

## 🐛 Troubleshooting

### Common Issues

**1. Port Already in Use**
```bash
# Check what's using the port
lsof -i :8000

# Kill processes using the port
./stop-services.sh
```

**2. Permission Denied on Scripts**
```bash
chmod +x back-end/*.sh
```

**3. Python/Node Version Issues**
```bash
# Check versions
python3 --version  # Should be 3.10+
node --version      # Should be 18+
```

**4. Database Migration Errors**
```bash
cd back-end/user_management_service
python3 manage.py migrate --fake-initial
```

**5. Frontend API Connection Issues**
- Check that backend services are running
- Verify `.env.local` configuration in frontend
- Ensure no CORS issues (already handled in Django settings)

---

## 📦 Production Deployment

### Backend Production
- Set up PostgreSQL database
- Configure environment variables
- Use proper WSGI server (Gunicorn)
- Set up reverse proxy (Nginx)

### Frontend Production
- Build optimized bundle with `npm run build`
- Deploy to Vercel, Netlify, or custom server
- Configure production environment variables

---

## 🤝 Contributing

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feature/amazing-feature`
3. **Commit changes**: `git commit -m 'Add amazing feature'`
4. **Push to branch**: `git push origin feature/amazing-feature`
5. **Open a Pull Request**

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 🆘 Support

- **Documentation**: Check individual service README files
- **Issues**: Create an issue in the repository
- **Email**: Contact the development team

---

**Happy coding! 🚀**