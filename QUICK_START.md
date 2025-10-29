# 🚀 Quick Start Commands

## Step 1: Start Backend Server

```bash
cd rag-backend
node production-index-fallback.js
```

**What it does:** Starts the main project backend (which should include chat assistant endpoint).

**Or if using the standalone backend:**
```bash
cd backend
node server.js
```

**Expected output:** Server running on port 3003

---

## Step 2: Test Backend (New Terminal)

```bash
curl http://localhost:3003/health
```

**What it does:** Verifies backend is running.

---

## Step 3: Test Student Profile Query

```bash
curl -X POST http://localhost:3003/api/chat-assistant -H "Content-Type: application/json" -d "{\"query\":\"Summarize this student profile\",\"profileType\":\"student\",\"profileData\":{\"name\":\"John Doe\",\"degree\":\"PhD\",\"university\":\"MIT\",\"researchArea\":\"AI\"}}"
```

**What it does:** Tests chat assistant with student profile data.

---

## Step 4: Test Professor Profile Query

```bash
curl -X POST http://localhost:3003/api/chat-assistant -H "Content-Type: application/json" -d "{\"query\":\"What are their research domains?\",\"profileType\":\"professor\",\"profileData\":{\"name\":\"Dr. Smith\",\"title\":\"Professor\",\"university\":\"Stanford\",\"researchArea\":\"AI\"}}"
```

**What it does:** Tests chat assistant with professor profile data.

---

## Step 5: Run Main Project Frontend

```bash
npm run dev
```

**What it does:** Starts frontend. Navigate to profile page → Click floating chat button.

---

## ⚠️ Note

- Backend uses `rag-backend/production.env` for GEMINI_API_KEY
- Frontend component is in `src/ChatAssistant.jsx`
- Make sure chat assistant endpoint is added to `rag-backend/production-index-fallback.js`

