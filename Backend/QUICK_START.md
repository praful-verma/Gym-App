# Quick Start Guide - Templates, Body Parts & Equipment

## 🚀 Getting Started in 5 Steps

### Step 1: Update Database
```bash
cd /Users/mac/Downloads/Gym-Desktop/Backend
npx prisma migrate dev --name "add-templates-bodyparts-equipment"
```

### Step 2: Restart Server
```bash
npm start
# Server will run on http://localhost:4000
```

### Step 3: Test Basic Endpoints

#### Add Body Part
```bash
curl -X POST http://localhost:4000/api/bodypart/add-body-part \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Chest",
    "description": "Pectoral muscles"
  }'
```

#### Add Equipment
```bash
curl -X POST http://localhost:4000/api/equipment/add-equipment \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Barbell",
    "description": "Olympic barbell for compound movements"
  }'
```

#### Create Template
```bash
curl -X POST http://localhost:4000/api/template/create-template \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Beginner Full Body",
    "description": "Perfect for fitness beginners",
    "duration": "8 weeks",
    "difficulty": "Beginner",
    "days": [
      {
        "name": "Monday",
        "workouts": [
          {
            "exerciseName": "Push-ups",
            "sets": 3,
            "reps": 10,
            "description": "Upper body push movement"
          },
          {
            "exerciseName": "Squats",
            "sets": 3,
            "reps": 15,
            "description": "Lower body compound movement"
          }
        ]
      },
      {
        "name": "Wednesday",
        "workouts": [
          {
            "exerciseName": "Rows",
            "sets": 3,
            "reps": 12,
            "description": "Back pulling movement"
          },
          {
            "exerciseName": "Lunges",
            "sets": 3,
            "reps": 12,
            "description": "Single leg lower body"
          }
        ]
      }
    ]
  }'
```

#### Get All Templates
```bash
curl -X GET http://localhost:4000/api/template/get-all-templates
```

#### Get Templates by Difficulty
```bash
curl -X GET http://localhost:4000/api/template/get-templates-by-difficulty/Beginner
```

#### Get All Body Parts
```bash
curl -X GET http://localhost:4000/api/bodypart/get-all-body-parts
```

#### Get All Equipment
```bash
curl -X GET http://localhost:4000/api/equipment/get-all-equipment
```

---

## 📱 Postman Collection Template

You can use this in Postman to quickly set up and test:

```json
{
  "info": {
    "name": "Gym Desktop API",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "item": [
    {
      "name": "Template Operations",
      "item": [
        {
          "name": "Create Template",
          "request": {
            "method": "POST",
            "url": "http://localhost:4000/api/template/create-template",
            "header": [
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "{\n  \"name\": \"Full Body Strength\",\n  \"description\": \"Complete workout\",\n  \"duration\": \"12 weeks\",\n  \"difficulty\": \"Intermediate\",\n  \"days\": []\n}"
            }
          }
        },
        {
          "name": "Get All Templates",
          "request": {
            "method": "GET",
            "url": "http://localhost:4000/api/template/get-all-templates"
          }
        }
      ]
    },
    {
      "name": "Body Part Operations",
      "item": [
        {
          "name": "Add Body Part",
          "request": {
            "method": "POST",
            "url": "http://localhost:4000/api/bodypart/add-body-part",
            "header": [
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "{\n  \"name\": \"Shoulders\",\n  \"description\": \"Shoulder muscles\"\n}"
            }
          }
        },
        {
          "name": "Get All Body Parts",
          "request": {
            "method": "GET",
            "url": "http://localhost:4000/api/bodypart/get-all-body-parts"
          }
        }
      ]
    },
    {
      "name": "Equipment Operations",
      "item": [
        {
          "name": "Add Equipment",
          "request": {
            "method": "POST",
            "url": "http://localhost:4000/api/equipment/add-equipment",
            "header": [
              {
                "key": "Content-Type",
                "value": "application/json"
              }
            ],
            "body": {
              "mode": "raw",
              "raw": "{\n  \"name\": \"Dumbbell\",\n  \"description\": \"Free weights\"\n}"
            }
          }
        },
        {
          "name": "Get All Equipment",
          "request": {
            "method": "GET",
            "url": "http://localhost:4000/api/equipment/get-all-equipment"
          }
        }
      ]
    }
  ]
}
```

---

## 🎯 Workflow Example: Coach Using the New System

### 1. Coach Pre-populates System
```
Coach adds body parts:
- Chest
- Back
- Shoulders
- Legs
- Arms
- Core

Coach adds equipment:
- Barbell
- Dumbbells
- Cable Machine
- Treadmill
- Bench
```

### 2. Coach Creates Templates
```
Template 1: "Beginner Full Body"
├── Monday: Push-ups, Squats
├── Wednesday: Rows, Lunges
└── Friday: Dips, Deadlifts

Template 2: "Intermediate PPL"
├── Day 1 (Push): Bench, Overhead Press
├── Day 2 (Pull): Deadlifts, Rows
└── Day 3 (Legs): Squats, Leg Press

Template 3: "Advanced Split"
├── Monday: Chest & Triceps
├── Tuesday: Back & Biceps
├── Wednesday: Rest
├── Thursday: Legs
└── Friday: Shoulders & Arms
```

### 3. Coach Assigns Template to User
1. Get template ID from database
2. Convert template to user routine
3. User gets personalized routine with exercises

---

## 🔄 Converting Template to User Routine (Frontend Logic)

```javascript
// When a user selects a template
async function createRoutineFromTemplate(templateId, userId) {
  // 1. Fetch template
  const template = await fetch(`/api/template/get-template/${templateId}`);
  
  // 2. Create routine using template data
  const routine = await fetch('/api/workout/create-routine', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      name: template.name,
      userId: userId,
      duration: template.duration,
      // Map template days to routine days
      days: template.templateDays.map(day => ({
        name: day.name,
        workouts: day.templateWorkouts
      }))
    })
  });
  
  return routine;
}
```

---

## ⚙️ Configuration Files

All files are already configured. Here's what was done:

### server.js
✅ Imported new routers
✅ Registered routes at `/api/template`, `/api/bodypart`, `/api/equipment`

### schema.prisma
✅ Added 5 new models
✅ Set up relationships with cascading deletes

### Controllers
✅ Created Template.js with full CRUD
✅ Created BodyPart.js with full CRUD
✅ Created Equipment.js with full CRUD

### Routes
✅ Created Template.js routes
✅ Created BodyPart.js routes
✅ Created Equipment.js routes

---

## 🧪 Testing Checklist

- [ ] Run migration successfully
- [ ] Server starts without errors
- [ ] POST /api/bodypart/add-body-part works
- [ ] POST /api/equipment/add-equipment works
- [ ] POST /api/template/create-template works
- [ ] GET /api/bodypart/get-all-body-parts returns list
- [ ] GET /api/equipment/get-all-equipment returns list
- [ ] GET /api/template/get-all-templates returns list
- [ ] GET /api/template/get-templates-by-difficulty/Beginner works
- [ ] PUT endpoints work for updates
- [ ] DELETE endpoints work for deletion

---

## 📝 Common Issues & Solutions

### Issue: Migration fails
**Solution:** Make sure SQLite is installed and database path is correct
```bash
npm install sqlite3
```

### Issue: "Cannot find module" error
**Solution:** Make sure all route imports are correct in server.js
```bash
npm install
```

### Issue: Template creation fails
**Solution:** Ensure all required fields are provided (name, duration, difficulty, days)

### Issue: Duplicate name error
**Solution:** Body parts and equipment names must be unique. Add a suffix if duplicate exists.

---

## 🎓 Next Steps After Testing

1. **Frontend Integration:**
   - Create React components for managing templates
   - Create forms for adding body parts
   - Create forms for adding equipment
   - Create UI for selecting templates

2. **Advanced Features (Optional):**
   - Upload templates as CSV
   - Template categories
   - Template ratings/reviews
   - Template cloning

3. **User Features:**
   - Let users save favorite templates
   - Template history tracking
   - Performance analytics per template

---

## 📞 Need Help?

Refer to:
- **API_DOCUMENTATION.md** - Full API reference
- **IMPLEMENTATION_SUMMARY.md** - What was added and why
- Controllers directory - Implementation details

---

**All set! Your gym app now has templates, body part management, and equipment management! 🎉**
