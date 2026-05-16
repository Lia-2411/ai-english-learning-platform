# 🌍 AI Immersive English Learning Platform

Netflix-style immersive English learning platform powered by Claude AI and Whisper API.

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- PostgreSQL 14+
- Git

### Installation

#### 1. Clone Repository
```bash
git clone https://github.com/Lia-2411/ai-english-learning-platform.git
cd ai-english-learning-platform
```

#### 2. Setup Backend
```bash
cd backend
npm install
cp .env.example .env

# Update .env with PostgreSQL credentials
# Then create database
creatdb ai_english_learning

# Run migrations
psql -U postgres -d ai_english_learning -f ../docs/schema.sql

# Start backend
npm run dev
# Runs on http://localhost:5000
```

#### 3. Setup Frontend
```bash
cd ../frontend
npm install
cp .env.example .env

# Start frontend
npm run dev
# Runs on http://localhost:5173
```

## 📁 Project Structure

```
ai-english-learning-platform/
├── backend/
│   ├── src/
│   │   ├── config/
│   │   │   └── database.ts
│   │   ├── controllers/
│   │   │   └── authController.ts
│   │   ├── middleware/
│   │   │   └── auth.ts
│   │   ├── routes/
│   │   │   └── auth.ts
│   │   ├── types/
│   │   │   └── index.ts
│   │   ├── utils/
│   │   │   ├── jwt.ts
│   │   │   └── password.ts
│   │   └── index.ts
│   ├── database/
│   │   └── schema.sql
│   ├── .env.example
│   ├── package.json
│   └── tsconfig.json
├── frontend/
│   ├── src/
│   │   ├── pages/
│   │   │   ├── Auth/
│   │   │   │   ├── LoginPage.tsx
│   │   │   │   └── RegisterPage.tsx
│   │   │   └── Dashboard.tsx
│   │   ├── services/
│   │   │   ├── api.ts
│   │   │   └── authService.ts
│   │   ├── store/
│   │   │   └── authStore.ts
│   │   ├── styles/
│   │   │   └── globals.css
│   │   ├── types/
│   │   │   └── index.ts
│   │   ├── App.tsx
│   │   └── main.tsx
│   ├── .env.example
│   ├── package.json
│   ├── tailwind.config.js
│   ├── tsconfig.json
│   └── vite.config.ts
├── docs/
│   ├── DATABASE.md
│   ├── API.md
│   └── schema.sql
├── .gitignore
└── README.md
```

## 🔐 Authentication

- JWT-based authentication
- Token expiry: 7 days
- Password hashing with bcryptjs

## 📚 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (protected)
- `GET /api/auth/verify` - Verify token (protected)

## 🧪 Testing

```bash
# Backend
cd backend
npm run test

# Frontend
cd ../frontend
npm run test
```

## 🚀 Deployment

- **Frontend**: Vercel
- **Backend**: Railway or AWS EC2
- **Database**: AWS RDS PostgreSQL
- **Storage**: AWS S3

## 📊 Tech Stack

### Backend
- Express.js 4.x
- TypeScript 5.x
- PostgreSQL 14+
- JWT Authentication
- bcryptjs for password hashing

### Frontend
- React 18+
- TypeScript 5.x
- Tailwind CSS 3.x
- Zustand (State Management)
- Axios (HTTP Client)
- React Router (Navigation)

## 📧 Support

For issues and questions, please open a GitHub issue.

## 📝 License

MIT License

## 👨‍💻 Author

**Lia-2411** - Full-stack Developer
