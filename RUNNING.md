# CodeChain - Running Instructions

## Project Overview

CodeChain is a full-stack blockchain coding platform with:
- **Backend**: FastAPI + MongoDB (Python)
- **Frontend**: React + CRACO + Tailwind CSS
- **Database**: MongoDB

## Quick Start

### Automatic Startup (Recommended)

Use the provided startup script to launch all services:

```bash
./START.sh
```

This will:
1. Start MongoDB on port 27017
2. Start Backend API on port 8000
3. Start Frontend dev server on port 3000

### Accessing the Application

Once all services are running:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs (Swagger UI)
- **MongoDB**: mongodb://localhost:27017

### Stopping Services

To stop all running services:

```bash
./STOP.sh
```

## Manual Setup

If you prefer to start services manually:

### 1. Start MongoDB

```bash
mkdir -p /tmp/mongodb/data
mongod --dbpath /tmp/mongodb/data --bind_ip 127.0.0.1 --port 27017 &
```

### 2. Start Backend

```bash
cd backend

# Create virtual environment (first time only)
python3 -m venv venv

# Activate virtual environment
source venv/bin/activate

# Install dependencies (first time only)
pip install -r requirements.txt

# Start the server
uvicorn server:app --host 0.0.0.0 --port 8000
```

### 3. Start Frontend

```bash
cd frontend

# Install dependencies (first time only)
yarn install

# Start development server
yarn start
```

## Logs

All services log to `/tmp/`:

- MongoDB: `/tmp/mongodb.log`
- Backend: `/tmp/backend.log`
- Frontend: `/tmp/frontend.log`

View logs in real-time:

```bash
tail -f /tmp/backend.log
tail -f /tmp/frontend.log
tail -f /tmp/mongodb.log
```

## Environment Configuration

### Backend (.env)

The backend uses the following environment variables (see `backend/.env`):

```
MONGO_URL=mongodb://localhost:27017
DB_NAME=test_database
CORS_ORIGINS=*
```

### Frontend (.env)

The frontend configuration (see `frontend/.env`):

```
REACT_APP_API_URL=http://localhost:8000
```

## Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    CodeChain Platform                    │
├─────────────────────────────────────────────────────────┤
│                                                           │
│  Frontend (React)              Backend (FastAPI)         │
│  Port: 3000                    Port: 8000                │
│  ┌──────────────────┐          ┌──────────────────┐     │
│  │ React 19         │          │ FastAPI          │     │
│  │ Tailwind CSS     │◄────────►│ Motor/MongoDB    │     │
│  │ Monaco Editor    │   REST   │ PyJWT            │     │
│  │ Framer Motion    │   API    │ Bcrypt           │     │
│  │ Recharts         │          │ Web3/eth-account │     │
│  └──────────────────┘          └──────────────────┘     │
│                                         │                │
│                                         ▼                │
│                                  ┌──────────────────┐   │
│                                  │ MongoDB          │   │
│                                  │ Port: 27017      │   │
│                                  └──────────────────┘   │
│                                                           │
└─────────────────────────────────────────────────────────┘
```

## Key Features

### Backend Features
- User authentication (Email/Password + MetaMask)
- Problem CRUD operations
- Code submission & validation (Solidity, Rust, Move, FunC)
- Leaderboards & Rankings
- Hackathons
- NFT Certificates
- Skills & Achievements
- Analytics
- Social features (Friends, Notifications)
- Daily challenges

### Frontend Features
- Responsive UI with Tailwind CSS
- Monaco code editor
- Real-time submission feedback
- Analytics dashboard with charts
- Skill tree visualization
- Certificate management
- User comparison
- Problem library with filtering

## Development

### Backend Development

The backend uses:
- FastAPI for the web framework
- Motor for async MongoDB operations
- Bcrypt for password hashing
- PyJWT for token authentication
- Web3/eth-account for blockchain integration
- py-solc-x for Solidity compilation

Key files:
- `server.py` - Main API server
- `code_validator.py` - Code validation engine
- `seed_problems.py` - Problem database seeder

### Frontend Development

The frontend uses:
- React 19 with hooks
- React Router for navigation
- Axios for API calls
- Monaco Editor for code editing
- Radix UI for components
- Framer Motion for animations
- Recharts for charts

Key directories:
- `src/pages/` - Page components
- `src/components/` - Reusable components
- `src/context/` - React context providers
- `src/lib/` - Utility functions

## Troubleshooting

### Port Already in Use

If you see "port already in use" errors:

```bash
# Check what's using the port
lsof -i :3000  # Frontend
lsof -i :8000  # Backend
lsof -i :27017 # MongoDB

# Kill the process
kill -9 <PID>
```

### MongoDB Connection Issues

Ensure MongoDB is running:

```bash
ps aux | grep mongod
```

If not running, start it manually:

```bash
mkdir -p /tmp/mongodb/data
mongod --dbpath /tmp/mongodb/data --bind_ip 127.0.0.1 --port 27017
```

### Backend Not Starting

Check the backend logs:

```bash
tail -f /tmp/backend.log
```

Common issues:
- Missing dependencies: `pip install -r backend/requirements.txt`
- MongoDB not running
- Port 8000 already in use

### Frontend Build Issues

Check the frontend logs:

```bash
tail -f /tmp/frontend.log
```

Common issues:
- Missing dependencies: `cd frontend && yarn install`
- Node version issues (requires Node 14+)
- Port 3000 already in use

## System Requirements

- Python 3.12+
- Node.js 14+ (v24.13.0 recommended)
- Yarn package manager
- MongoDB 8.0+
- At least 4GB RAM
- 2GB free disk space

## Additional Resources

- Backend API Documentation: http://localhost:8000/docs
- MongoDB Documentation: https://docs.mongodb.com/
- FastAPI Documentation: https://fastapi.tiangolo.com/
- React Documentation: https://react.dev/

## Support

For issues or questions:
1. Check the logs in `/tmp/`
2. Review this documentation
3. Check the API documentation at http://localhost:8000/docs
