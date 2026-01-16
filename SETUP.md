# Todo App - MySQL Database Setup Guide

## Project Structure
```
TO DO/
├── src/                    # React Frontend
│   ├── pages/
│   │   ├── SignIn.jsx
│   │   ├── SignUp.jsx
│   │   └── TodoApp.jsx
│   ├── services/
│   │   └── api.js         # API service for backend calls
│   └── App.jsx
├── backend/               # Node.js Backend
│   ├── config/
│   │   └── database.js    # MySQL connection
│   ├── middleware/
│   │   └── auth.js        # JWT authentication
│   ├── models/
│   │   └── database.js    # Table creation
│   ├── routes/
│   │   ├── users.js       # User auth routes
│   │   └── todos.js       # Todo CRUD routes
│   ├── server.js
│   ├── .env               # Environment variables
│   └── package.json
└── package.json
```

## Database Setup

### 1. Create MySQL Database
```sql
CREATE DATABASE Todo;
```

### 2. Tables Created Automatically
The backend automatically creates two tables:

**users table:**
- id (PRIMARY KEY, AUTO_INCREMENT)
- name (VARCHAR 100)
- email (VARCHAR 100, UNIQUE)
- password (VARCHAR 255, hashed)
- created_at, updated_at (TIMESTAMPS)

**todos table:**
- id (PRIMARY KEY, AUTO_INCREMENT)
- user_id (FOREIGN KEY references users.id)
- text (VARCHAR 500)
- completed (BOOLEAN)
- priority (ENUM: 'low', 'medium', 'high')
- created_at, updated_at (TIMESTAMPS)

## Installation & Running

### Backend Setup
1. Navigate to backend folder:
   ```bash
   cd backend
   ```

2. Configure `.env` file with your MySQL credentials:
   ```
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=your_password
   DB_NAME=Todo
   DB_PORT=3306
   JWT_SECRET=your_jwt_secret_key
   PORT=5000
   ```

3. Install dependencies:
   ```bash
   npm install
   ```

4. Start backend server:
   ```bash
   npm run dev
   ```
   Server runs on: `http://localhost:5000`

### Frontend Setup
1. In project root directory:
   ```bash
   npm install
   npm run dev
   ```
   Frontend runs on: `http://localhost:5174`

## API Endpoints

### Authentication
- `POST /api/users/signup` - Register new user
  - Body: `{ name, email, password }`
  - Returns: `{ token, user }`

- `POST /api/users/signin` - Login user
  - Body: `{ email, password }`
  - Returns: `{ token, user }`

### Todos (Require JWT Token in Authorization header)
- `GET /api/todos` - Get all user's todos

- `POST /api/todos` - Create todo
  - Body: `{ text, priority }`

- `PUT /api/todos/:id` - Update todo
  - Body: `{ text?, completed?, priority? }`

- `DELETE /api/todos/:id` - Delete todo

## Features Implemented

✅ User authentication with JWT tokens
✅ Password hashing with bcryptjs
✅ MySQL database integration
✅ User-specific todo data
✅ Automatic table creation
✅ CRUD operations for todos
✅ Priority levels for tasks
✅ Task completion tracking
✅ Task editing and deletion
✅ Responsive UI with Tailwind CSS

## Testing the App

1. Visit `http://localhost:5174`
2. Create a new account or sign in
3. Add, edit, delete, and complete tasks
4. All data is stored in MySQL database
5. Todos are user-specific and persist across sessions

## Troubleshooting

**Backend fails to start:**
- Ensure MySQL is running
- Check .env file has correct credentials
- Verify port 5000 is not in use

**Frontend can't connect to backend:**
- Ensure backend server is running on port 5000
- Check CORS is enabled in backend
- Verify API_BASE_URL in `src/services/api.js`

**Login issues:**
- Ensure database tables are created (check terminal output)
- Verify user exists in database
- Check password is correct
