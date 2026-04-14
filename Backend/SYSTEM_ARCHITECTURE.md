# System Architecture & Data Flow

## 📊 Database Schema Visualization

```
┌─────────────────────────────────────────────────────────────────┐
│                        TEMPLATE SYSTEM                          │
└─────────────────────────────────────────────────────────────────┘

                          TEMPLATE
                    ┌─────────┴─────────┐
                    │ id (PK)           │
                    │ name (UNIQUE)     │
                    │ description       │
                    │ duration          │ ─────┐
                    │ difficulty        │      │ "Beginner"
                    │ createdAt         │      │ "Intermediate"
                    │ updatedAt         │      │ "Advanced"
                    └─────────┬─────────┘      │
                              │                └─────────────────┘
                              │ 1:Many
                              │
                         ┌────▼─────┐
                         │ TemplateDay│
                         ├────────────┤
                         │ id (PK)    │
                         │ name       │
                         │ templateId │ (FK)
                         └────┬──────┘
                              │ 1:Many
                              │
                    ┌─────────▼────────────┐
                    │ TemplateWorkout      │
                    ├──────────────────────┤
                    │ id (PK)              │
                    │ exerciseName         │
                    │ sets                 │
                    │ reps                 │
                    │ description          │
                    │ templateDayId (FK)   │
                    └──────────────────────┘


┌─────────────────────────────────────────────────────────────────┐
│                    BODY PART & EQUIPMENT                        │
└─────────────────────────────────────────────────────────────────┘

    BODYPART                          EQUIPMENT
    ┌──────────┐                     ┌──────────┐
    │ id (PK)  │                     │ id (PK)  │
    │ name     │ (UNIQUE)            │ name     │ (UNIQUE)
    │ description                    │ description
    │ createdAt │                    │ createdAt│
    └──────────┘                     └──────────┘
    
    [Independent entities - no relations]


┌─────────────────────────────────────────────────────────────────┐
│                   EXISTING SYSTEM (Reference)                  │
└─────────────────────────────────────────────────────────────────┘

                          ROUTINE
                    ┌─────────┴─────────┐
                    │ id (PK)           │
                    │ name              │
                    │ userId (FK)       │
                    │ duration          │
                    └─────────┬─────────┘
                              │ 1:Many
                              │
                         ┌────▼─────┐
                         │   DAY    │
                         ├──────────┤
                         │ id (PK)  │
                         │ name     │
                         │ routineId│ (FK)
                         └────┬─────┘
                              │ 1:Many
                              │
                      ┌──────▼──────┐
                      │   WORKOUT   │
                      ├─────────────┤
                      │ id (PK)     │
                      │ dayId (FK)  │
                      │ exerciseId  │ (FK)
                      └─────┬───────┘
                            │ 1:Many
                            │
                      ┌─────▼────┐
                      │    SET   │
                      ├──────────┤
                      │ id (PK)  │
                      │ setNo    │
                      │ weight   │
                      │ reps     │
                      └──────────┘
```

---

## 🔄 Data Flow Diagram

```
┌──────────────────────────────────────────────────────────────────┐
│                        COACH WORKFLOW                            │
└──────────────────────────────────────────────────────────────────┘

Step 1: Setup (Once)
┌─────────────────────────────────────────────────────────┐
│ Add Body Parts          │  Add Equipment                │
│ - Chest                 │  - Barbell                    │
│ - Back                  │  - Dumbbells                  │
│ - Shoulders             │  - Cable Machine              │
│ - Legs                  │  - Treadmill                  │
│ - Arms                  │  - Bench                      │
│ POST /api/bodypart/...  │  POST /api/equipment/...      │
└─────────────────────────────────────────────────────────┘
                          ▼
Step 2: Create Templates
┌──────────────────────────────────────────────────────────┐
│ POST /api/template/create-template                       │
│                                                          │
│ Template 1: "Beginner Full Body" (Beginner, 8 weeks)    │
│ ├─ Monday: Push-ups, Squats                             │
│ ├─ Wednesday: Rows, Lunges                              │
│ └─ Friday: Dips, Deadlifts                              │
│                                                          │
│ Template 2: "Intermediate PPL" (Intermediate, 12 wks)   │
│ ├─ Day 1 (Push): Bench, Overhead Press                  │
│ ├─ Day 2 (Pull): Deadlifts, Rows                        │
│ └─ Day 3 (Legs): Squats, Leg Press                      │
│                                                          │
│ Template 3: "Advanced Split" (Advanced, 16 weeks)       │
│ ├─ Monday: Chest & Triceps                              │
│ ├─ Tuesday: Back & Biceps                               │
│ ├─ Wednesday: Rest                                      │
│ ├─ Thursday: Legs                                       │
│ └─ Friday: Shoulders & Arms                             │
└──────────────────────────────────────────────────────────┘
                          ▼
Step 3: User Selects Template
┌──────────────────────────────────────────────────────────┐
│ GET /api/template/get-all-templates                      │
│              OR                                          │
│ GET /api/template/get-templates-by-difficulty/Beginner  │
│                                                          │
│ User sees available templates and picks one              │
└──────────────────────────────────────────────────────────┘
                          ▼
Step 4: Convert to User Routine
┌──────────────────────────────────────────────────────────┐
│ GET /api/template/get-template/1                         │
│            ▼                                             │
│ Use template data to create user routine                 │
│            ▼                                             │
│ POST /api/workout/create-routine                         │
│                                                          │
│ Result: User now has personalized routine               │
└──────────────────────────────────────────────────────────┘
                          ▼
Step 5: User Follows Routine
┌──────────────────────────────────────────────────────────┐
│ Routine is now in user's profile                         │
│ User can start workout, log sets/reps/weight            │
│ Coach can monitor user's progress                        │
└──────────────────────────────────────────────────────────┘
```

---

## 🏗️ API Endpoint Architecture

```
BASE URL: http://localhost:4000/api

┌──────────────────────────────────────────────────────────────┐
│                     TEMPLATE ENDPOINTS                       │
└──────────────────────────────────────────────────────────────┘

GET    /template/get-all-templates
       ├─ Returns: Array of all templates
       └─ Use: Show all available templates to coach

GET    /template/get-template/:id
       ├─ Returns: Single template with all days and workouts
       └─ Use: Get template details for conversion

GET    /template/get-templates-by-difficulty/:level
       ├─ Returns: Templates filtered by difficulty
       ├─ Levels: Beginner, Intermediate, Advanced
       └─ Use: Filter templates by user's fitness level

POST   /template/create-template
       ├─ Input: name, description, duration, difficulty, days[]
       ├─ Returns: Created template with ID
       └─ Use: Coach creates new template

PUT    /template/update-template/:id
       ├─ Input: name, description, duration, difficulty (optional)
       ├─ Returns: Updated template
       └─ Use: Modify template details

DELETE /template/delete-template/:id
       ├─ Returns: Success message
       └─ Use: Remove template from system


┌──────────────────────────────────────────────────────────────┐
│                   BODY PART ENDPOINTS                        │
└──────────────────────────────────────────────────────────────┘

GET    /bodypart/get-all-body-parts
       ├─ Returns: Array of all body parts
       └─ Use: Dropdown in exercise creation form

GET    /bodypart/get-body-part/:id
       ├─ Returns: Single body part details
       └─ Use: View body part information

POST   /bodypart/add-body-part
       ├─ Input: name, description (optional)
       ├─ Returns: Created body part with ID
       └─ Use: Coach manually adds new muscle group

PUT    /bodypart/update-body-part/:id
       ├─ Input: name, description (optional)
       ├─ Returns: Updated body part
       └─ Use: Modify body part information

DELETE /bodypart/delete-body-part/:id
       ├─ Returns: Success message
       └─ Use: Remove body part (if not used in exercises)


┌──────────────────────────────────────────────────────────────┐
│                   EQUIPMENT ENDPOINTS                        │
└──────────────────────────────────────────────────────────────┘

GET    /equipment/get-all-equipment
       ├─ Returns: Array of all equipment
       └─ Use: Dropdown in exercise creation form

GET    /equipment/get-equipment/:id
       ├─ Returns: Single equipment details
       └─ Use: View equipment information

POST   /equipment/add-equipment
       ├─ Input: name, description (optional)
       ├─ Returns: Created equipment with ID
       └─ Use: Coach manually adds new equipment

PUT    /equipment/update-equipment/:id
       ├─ Input: name, description (optional)
       ├─ Returns: Updated equipment
       └─ Use: Modify equipment information

DELETE /equipment/delete-equipment/:id
       ├─ Returns: Success message
       └─ Use: Remove equipment
```

---

## 🔌 Frontend Integration Points

```
┌──────────────────────────────────────────────────────────────┐
│              FRONTEND COMPONENTS TO CREATE                   │
└──────────────────────────────────────────────────────────────┘

1. ADMIN PANEL (Coach View)
   ├─ Body Part Manager
   │  ├─ List all body parts
   │  ├─ Add new body part (Form)
   │  ├─ Edit body part
   │  └─ Delete body part
   │
   ├─ Equipment Manager
   │  ├─ List all equipment
   │  ├─ Add new equipment (Form)
   │  ├─ Edit equipment
   │  └─ Delete equipment
   │
   └─ Template Builder
      ├─ View all templates
      ├─ Filter by difficulty
      ├─ Create new template (Form)
      │  ├─ Add days
      │  ├─ Add workouts per day
      │  └─ Save template
      ├─ Edit template
      └─ Delete template

2. USER INTERFACE (Member View)
   ├─ Template Selection
   │  ├─ View available templates
   │  ├─ Filter by difficulty
   │  ├─ View template details
   │  └─ Select template to start
   │
   └─ Assigned Routine
      ├─ View routine (converted from template)
      ├─ Log workouts
      └─ Track progress


┌─────────────────────────────────────────────────────────────┐
│               API CALL FLOW IN FRONTEND                     │
└─────────────────────────────────────────────────────────────┘

Admin Page Load:
  1. GET /api/bodypart/get-all-body-parts
  2. GET /api/equipment/get-all-equipment
  3. GET /api/template/get-all-templates
  ▼
Display: Body parts list, Equipment list, Templates list


Create New Template Flow:
  1. User fills form (name, duration, difficulty, days)
  2. POST /api/template/create-template
  ▼
Success: Template created, redirect to templates list
Error: Show error message, let user correct


User Selection Flow:
  1. User views templates
  2. GET /api/template/get-template/:selectedTemplateId
  3. POST /api/workout/create-routine (with template data)
  ▼
Success: Routine created for user
Display: Routine details with all exercises
```

---

## 📈 Difficulty Levels

```
BEGINNER (Ideal for: New gym members)
├─ Duration: 6-8 weeks
├─ Frequency: 3 days/week
├─ Focus: Learning proper form
├─ Exercises: 2-3 per day
└─ Examples:
   - Full Body 3x/week
   - Basic Cardio & Strength

INTERMEDIATE (Ideal for: Members with 3-6 months experience)
├─ Duration: 10-12 weeks
├─ Frequency: 4 days/week
├─ Focus: Building strength & muscle
├─ Exercises: 4-5 per day
└─ Examples:
   - Push/Pull/Legs/Upper
   - Upper/Lower Split

ADVANCED (Ideal for: Experienced fitness enthusiasts)
├─ Duration: 12-16 weeks
├─ Frequency: 5-6 days/week
├─ Focus: Specialized training (strength, hypertrophy, etc)
├─ Exercises: 6-8 per day
└─ Examples:
   - 4-Day Advanced Split
   - Periodized Strength Program
   - Competition Prep
```

---

## 🔒 Data Integrity

```
CASCADE DELETE BEHAVIOR:
  Delete Template
     ▼
  All TemplateDay records are deleted
     ▼
  All TemplateWorkout records are deleted
  ▼
  [Body Parts & Equipment are NOT deleted]
  (They can be used in other templates/exercises)

UNIQUE CONSTRAINTS:
  ✓ Template.name      - Each template name is unique
  ✓ BodyPart.name      - Each body part is unique
  ✓ Equipment.name     - Each equipment is unique

VALIDATION:
  ✓ All required fields must be provided
  ✓ Names are trimmed and case-insensitive checked
  ✓ Difficulty must be one of: Beginner, Intermediate, Advanced
  ✓ Template must have at least 1 day with 1 workout
```

---

## 🚀 Scalability Considerations

```
Current Design Supports:
✓ Unlimited templates
✓ Unlimited days per template
✓ Unlimited workouts per day
✓ Unlimited body parts
✓ Unlimited equipment

For Future Enhancement:
→ Add image URLs to Body Parts
→ Add equipment categories
→ Add template categories/tags
→ Add template ratings/reviews
→ Add template usage analytics
```

---

## ✅ Summary

Your system now has:

```
TEMPLATE SYSTEM
├─ Create reusable workout blueprints
├─ Organize by difficulty level
└─ Convert to user routines

BODY PART MANAGEMENT
├─ Pre-populate with common muscle groups
├─ Coach can manually add custom groups
└─ Use in exercise definitions

EQUIPMENT MANAGEMENT
├─ Pre-populate with available equipment
├─ Coach can manually add new equipment
└─ Use in exercise definitions

ALL CONNECTED:
Template → Days → Workouts → (Exercise Name)
                           └─ Can reference body parts & equipment
```

Perfect for a coach-managed gym where templates are reusable across multiple users! 🎉
