# CodeChain - Blockchain Coding Platform

A full-stack platform for learning blockchain development through interactive coding challenges.

## 🚀 Quick Start

### Start All Services

```bash
./START.sh
```

This starts:
- MongoDB on port 27017
- Backend API on port 8000
- Frontend on port 3000

### Access the Application

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs

### Stop All Services

```bash
./STOP.sh
```

## 📚 Documentation

For detailed setup and running instructions, see [RUNNING.md](RUNNING.md)

## 🏗️ Architecture

- **Frontend**: React 19 + Tailwind CSS + Monaco Editor
- **Backend**: FastAPI + MongoDB + Web3
- **Features**: 
  - Smart contract coding challenges (Solidity, Rust, Move, FunC)
  - Real-time code validation
  - Leaderboards & achievements
  - NFT certificates
  - Analytics dashboard

## 🛠️ Technology Stack

### Backend
- FastAPI
- MongoDB (Motor)
- Web3.py / eth-account
- PyJWT
- Bcrypt

### Frontend
- React 19
- Tailwind CSS
- Monaco Editor
- Radix UI
- Framer Motion
- Recharts

## 📋 Requirements

- Python 3.12+
- Node.js 24+
- MongoDB 8.0+
- Yarn

## 🔧 Development

### Backend Development

```bash
cd backend
source venv/bin/activate
uvicorn server:app --reload --host 0.0.0.0 --port 8000
```

### Frontend Development

```bash
cd frontend
yarn start
```

## 📝 License

This project is licensed under the MIT License.
