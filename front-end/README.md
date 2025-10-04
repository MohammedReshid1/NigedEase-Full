# Niged Ease Frontend

A modern React-based frontend application for the Niged Ease platform, built with Next.js, TypeScript, and Material-UI. This application provides a comprehensive interface for retail and business management including inventory, sales, reports, and user management.

---

## Quick Start (Local Development)

### Prerequisites
- Node.js 18+ (recommended: Node.js 20)
- npm or yarn package manager

### 1. Clone and Setup
```bash
git clone <repo-url>
cd niged-ease/front-end
```

### 2. Install Dependencies
```bash
npm install
# or
yarn install
```

### 3. Environment Configuration
Create a `.env.local` file in the root directory:
```bash
# Local development API URLs
NEXT_PUBLIC_API_URL=http://localhost:8000
NEXT_PUBLIC_CORE_API=http://localhost:8000
NEXT_PUBLIC_USER_MANAGEMENT_API=http://localhost:8001
NEXT_PUBLIC_NOTIFICATION_API=http://localhost:8002

# Optional: Logging level
NEXT_PUBLIC_LOG_LEVEL=ALL
```

### 4. Start Development Server
```bash
npm run dev
# or
yarn dev
```

The application will be available at: **http://localhost:3000**

### 5. Build for Production
```bash
npm run build
npm start
# or
yarn build
yarn start
```

---

## Backend Integration

### API Configuration
The frontend connects to three backend services:

- **Core Service**: http://localhost:8000 - Main business logic
- **User Management**: http://localhost:8001 - Authentication and user management
- **Notifications**: http://localhost:8002 - Notification system

### Default Credentials
For testing, you can use:
- **Email**: ahmu100000000@gmail.com
- **Password**: admin123

---

## Available Scripts

- `npm run dev` - Start development server with hot reloading
- `npm run build` - Build the application for production
- `npm run start` - Start the production server
- `npm run lint` - Run ESLint to check code quality
- `npm run lint:fix` - Fix ESLint issues automatically
- `npm run typecheck` - Run TypeScript type checking
- `npm run format:write` - Format code with Prettier
- `npm run format:check` - Check code formatting

## Supabase Storage Setup

For image uploads and storage, we use Supabase Storage. Follow these steps to set up the required buckets:

1. Log in to your [Supabase Dashboard](https://app.supabase.com/)
2. Select your project
3. Go to "Storage" in the left sidebar
4. Create the following buckets:

### Required Buckets

1. **avatars**
   - Description: User profile images
   - Public access: Yes

2. **products**
   - Description: Product images
   - Public access: Yes

3. **companies**
   - Description: Company logos and images
   - Public access: Yes

4. **documents**
   - Description: Private documents and files
   - Public access: No

### Bucket Permissions

For public buckets (avatars, products, companies), set the following policies:

1. Create a policy for anonymous users to view files:
   - Policy name: "Anyone can view"
   - Policy definition: `bucket_id = '<bucket-name>' AND auth.role() = 'anon'`
   - Operation: SELECT

2. Create a policy for authenticated users to upload files:
   - Policy name: "Authenticated users can upload"
   - Policy definition: `bucket_id = '<bucket-name>' AND auth.role() = 'authenticated'`
   - Operation: INSERT

3. Create a policy for authenticated users to update their own files:
   - Policy name: "Users can update own files"
   - Policy definition: `bucket_id = '<bucket-name>' AND auth.role() = 'authenticated'`
   - Operation: UPDATE

4. Create a policy for authenticated users to delete their own files:
   - Policy name: "Users can delete own files"
   - Policy definition: `bucket_id = '<bucket-name>' AND auth.role() = 'authenticated'`
   - Operation: DELETE

## Features

- User authentication and management
- Company and store management
- Image upload with Supabase storage
- Error handling with custom ErrorMessage component
- Responsive design with Material UI

## Project Structure

- `/src/app`: Next.js app router pages
- `/src/components`: Reusable React components
- `/src/hooks`: Custom React hooks
- `/src/services`: API services
- `/src/lib`: Utility libraries
- `/src/utils`: Helper functions 