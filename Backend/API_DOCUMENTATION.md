# Gym Desktop App - Template, BodyPart & Equipment API Documentation

## Overview
This documentation covers the new API endpoints added to support:
- **Templates**: Pre-built workout routines ready to use
- **Body Parts**: Muscle groups (e.g., Chest, Back, Legs)
- **Equipment**: Gym equipment (e.g., Dumbbells, Barbell, Treadmill)

---

## Base URL
```
http://localhost:4000/api
```

---

## 1. TEMPLATE ENDPOINTS

### 1.1 Create Template
**Endpoint:** `POST /template/create-template`

**Description:** Create a new pre-built workout template with days and exercises

**Request Body:**
```json
{
  "name": "Full Body Strength",
  "description": "A comprehensive full body strength training template",
  "duration": "12 weeks",
  "difficulty": "Intermediate",
  "days": [
    {
      "name": "Monday - Chest & Triceps",
      "workouts": [
        {
          "exerciseName": "Bench Press",
          "sets": 4,
          "reps": 8,
          "description": "Heavy compound movement"
        },
        {
          "exerciseName": "Incline Dumbbell Press",
          "sets": 3,
          "reps": 10,
          "description": "Upper chest focus"
        }
      ]
    },
    {
      "name": "Wednesday - Back & Biceps",
      "workouts": [
        {
          "exerciseName": "Deadlifts",
          "sets": 4,
          "reps": 6,
          "description": "Heavy compound"
        }
      ]
    }
  ]
}
```

**Response (Success - 201):**
```json
{
  "success": true,
  "message": "Template created successfully",
  "data": {
    "id": 1,
    "name": "Full Body Strength",
    "description": "A comprehensive full body strength training template",
    "duration": "12 weeks",
    "difficulty": "Intermediate",
    "createdAt": "2026-03-26T10:00:00.000Z",
    "updatedAt": "2026-03-26T10:00:00.000Z",
    "templateDays": [
      {
        "id": 1,
        "name": "Monday - Chest & Triceps",
        "templateId": 1,
        "templateWorkouts": [
          {
            "id": 1,
            "exerciseName": "Bench Press",
            "sets": 4,
            "reps": 8,
            "description": "Heavy compound movement",
            "templateDayId": 1
          }
        ]
      }
    ]
  }
}
```

---

### 1.2 Get All Templates
**Endpoint:** `GET /template/get-all-templates`

**Description:** Retrieve all available templates

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Templates retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Full Body Strength",
      "description": "A comprehensive full body strength training template",
      "difficulty": "Intermediate",
      "duration": "12 weeks",
      "templateDays": [...]
    }
  ]
}
```

---

### 1.3 Get Template by ID
**Endpoint:** `GET /template/get-template/:templateId`

**Description:** Retrieve a specific template with all its days and workouts

**Path Parameters:**
- `templateId` (required): The ID of the template

**Example:** `GET /template/get-template/1`

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Template retrieved successfully",
  "data": {
    "id": 1,
    "name": "Full Body Strength",
    "description": "A comprehensive full body strength training template",
    "difficulty": "Intermediate",
    "duration": "12 weeks",
    "templateDays": [...]
  }
}
```

**Response (Not Found - 404):**
```json
{
  "success": false,
  "message": "Template not found"
}
```

---

### 1.4 Get Templates by Difficulty
**Endpoint:** `GET /template/get-templates-by-difficulty/:difficulty`

**Description:** Filter templates by difficulty level

**Path Parameters:**
- `difficulty` (required): One of `Beginner`, `Intermediate`, or `Advanced`

**Example:** `GET /template/get-templates-by-difficulty/Beginner`

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Templates retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Beginner's Guide to Fitness",
      "difficulty": "Beginner",
      "duration": "8 weeks",
      "templateDays": [...]
    }
  ]
}
```

---

### 1.5 Update Template
**Endpoint:** `PUT /template/update-template/:templateId`

**Description:** Update template details (name, description, duration, difficulty)

**Path Parameters:**
- `templateId` (required): The ID of the template

**Request Body (all optional):**
```json
{
  "name": "Updated Template Name",
  "description": "Updated description",
  "duration": "16 weeks",
  "difficulty": "Advanced"
}
```

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Template updated successfully",
  "data": {...}
}
```

---

### 1.6 Delete Template
**Endpoint:** `DELETE /template/delete-template/:templateId`

**Description:** Delete a template (cascades to all related days and workouts)

**Path Parameters:**
- `templateId` (required): The ID of the template

**Example:** `DELETE /template/delete-template/1`

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Template deleted successfully"
}
```

---

## 2. BODY PART ENDPOINTS

### 2.1 Add Body Part
**Endpoint:** `POST /bodypart/add-body-part`

**Description:** Manually add a new body part (muscle group)

**Request Body:**
```json
{
  "name": "Shoulders",
  "description": "Front and rear shoulder muscles"
}
```

**Response (Success - 201):**
```json
{
  "success": true,
  "message": "Body part added successfully",
  "data": {
    "id": 1,
    "name": "Shoulders",
    "description": "Front and rear shoulder muscles",
    "createdAt": "2026-03-26T10:00:00.000Z"
  }
}
```

**Response (Already Exists - 400):**
```json
{
  "success": false,
  "message": "Body part already exists"
}
```

---

### 2.2 Get All Body Parts
**Endpoint:** `GET /bodypart/get-all-body-parts`

**Description:** Retrieve all body parts

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Body parts retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Chest",
      "description": "Pectoral muscles",
      "createdAt": "2026-03-26T10:00:00.000Z"
    },
    {
      "id": 2,
      "name": "Back",
      "description": "Latissimus dorsi and other back muscles",
      "createdAt": "2026-03-26T10:00:00.000Z"
    }
  ]
}
```

---

### 2.3 Get Body Part by ID
**Endpoint:** `GET /bodypart/get-body-part/:bodyPartId`

**Description:** Get a specific body part

**Path Parameters:**
- `bodyPartId` (required): The ID of the body part

**Example:** `GET /bodypart/get-body-part/1`

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Body part retrieved successfully",
  "data": {
    "id": 1,
    "name": "Chest",
    "description": "Pectoral muscles",
    "createdAt": "2026-03-26T10:00:00.000Z"
  }
}
```

---

### 2.4 Update Body Part
**Endpoint:** `PUT /bodypart/update-body-part/:bodyPartId`

**Description:** Update body part details

**Path Parameters:**
- `bodyPartId` (required): The ID of the body part

**Request Body:**
```json
{
  "name": "Upper Chest",
  "description": "Upper pectoral region"
}
```

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Body part updated successfully",
  "data": {
    "id": 1,
    "name": "Upper Chest",
    "description": "Upper pectoral region",
    "createdAt": "2026-03-26T10:00:00.000Z"
  }
}
```

---

### 2.5 Delete Body Part
**Endpoint:** `DELETE /bodypart/delete-body-part/:bodyPartId`

**Description:** Delete a body part

**Path Parameters:**
- `bodyPartId` (required): The ID of the body part

**Example:** `DELETE /bodypart/delete-body-part/1`

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Body part deleted successfully"
}
```

---

## 3. EQUIPMENT ENDPOINTS

### 3.1 Add Equipment
**Endpoint:** `POST /equipment/add-equipment`

**Description:** Manually add a new piece of equipment

**Request Body:**
```json
{
  "name": "Dumbbell Set",
  "description": "Adjustable dumbbells ranging from 5kg to 50kg"
}
```

**Response (Success - 201):**
```json
{
  "success": true,
  "message": "Equipment added successfully",
  "data": {
    "id": 1,
    "name": "Dumbbell Set",
    "description": "Adjustable dumbbells ranging from 5kg to 50kg",
    "createdAt": "2026-03-26T10:00:00.000Z"
  }
}
```

**Response (Already Exists - 400):**
```json
{
  "success": false,
  "message": "Equipment already exists"
}
```

---

### 3.2 Get All Equipment
**Endpoint:** `GET /equipment/get-all-equipment`

**Description:** Retrieve all equipment

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Equipment retrieved successfully",
  "data": [
    {
      "id": 1,
      "name": "Barbell",
      "description": "Olympic barbell for compound movements",
      "createdAt": "2026-03-26T10:00:00.000Z"
    },
    {
      "id": 2,
      "name": "Treadmill",
      "description": "Motorized treadmill for cardio",
      "createdAt": "2026-03-26T10:00:00.000Z"
    }
  ]
}
```

---

### 3.3 Get Equipment by ID
**Endpoint:** `GET /equipment/get-equipment/:equipmentId`

**Description:** Get a specific equipment

**Path Parameters:**
- `equipmentId` (required): The ID of the equipment

**Example:** `GET /equipment/get-equipment/1`

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Equipment retrieved successfully",
  "data": {
    "id": 1,
    "name": "Barbell",
    "description": "Olympic barbell for compound movements",
    "createdAt": "2026-03-26T10:00:00.000Z"
  }
}
```

---

### 3.4 Update Equipment
**Endpoint:** `PUT /equipment/update-equipment/:equipmentId`

**Description:** Update equipment details

**Path Parameters:**
- `equipmentId` (required): The ID of the equipment

**Request Body:**
```json
{
  "name": "Olympic Barbell",
  "description": "Updated: Heavy-duty Olympic barbell 20kg"
}
```

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Equipment updated successfully",
  "data": {
    "id": 1,
    "name": "Olympic Barbell",
    "description": "Updated: Heavy-duty Olympic barbell 20kg",
    "createdAt": "2026-03-26T10:00:00.000Z"
  }
}
```

---

### 3.5 Delete Equipment
**Endpoint:** `DELETE /equipment/delete-equipment/:equipmentId`

**Description:** Delete an equipment

**Path Parameters:**
- `equipmentId` (required): The ID of the equipment

**Example:** `DELETE /equipment/delete-equipment/1`

**Response (Success - 200):**
```json
{
  "success": true,
  "message": "Equipment deleted successfully"
}
```

---

## Database Schema Changes

### New Models Added:

#### BodyPart Model
```prisma
model BodyPart {
  id          Int       @id @default(autoincrement())
  name        String    @unique
  description String?
  createdAt   DateTime  @default(now())
}
```

#### Equipment Model
```prisma
model Equipment {
  id          Int       @id @default(autoincrement())
  name        String    @unique
  description String?
  createdAt   DateTime  @default(now())
}
```

#### Template Model
```prisma
model Template {
  id          Int       @id @default(autoincrement())
  name        String    @unique
  description String?
  duration    String
  difficulty  String
  templateDays TemplateDay[]
  createdAt   DateTime  @default(now())
  updatedAt   DateTime  @updatedAt
}
```

#### TemplateDay Model
```prisma
model TemplateDay {
  id              Int            @id @default(autoincrement())
  name            String
  templateId      Int
  template        Template       @relation(fields: [templateId], references: [id], onDelete: Cascade)
  templateWorkouts TemplateWorkout[]
}
```

#### TemplateWorkout Model
```prisma
model TemplateWorkout {
  id              Int            @id @default(autoincrement())
  templateDayId   Int
  exerciseName    String
  sets            Int
  reps            Int
  description     String?
  templateDay     TemplateDay    @relation(fields: [templateDayId], references: [id], onDelete: Cascade)
}
```

---

## Error Handling

All endpoints return standardized error responses:

**400 - Bad Request:**
```json
{
  "success": false,
  "message": "Description of what went wrong"
}
```

**404 - Not Found:**
```json
{
  "success": false,
  "message": "Resource not found"
}
```

**500 - Internal Server Error:**
```json
{
  "success": false,
  "message": "Internal server error",
  "error": "error details"
}
```

---

## Usage Examples

### Example 1: Create a Complete Template
```bash
curl -X POST http://localhost:4000/api/template/create-template \
  -H "Content-Type: application/json" \
  -d '{
    "name": "PPL (Push Pull Legs)",
    "description": "Popular PPL split routine",
    "duration": "12 weeks",
    "difficulty": "Intermediate",
    "days": [
      {
        "name": "Push Day",
        "workouts": [
          {"exerciseName": "Bench Press", "sets": 4, "reps": 8},
          {"exerciseName": "Shoulder Press", "sets": 3, "reps": 10}
        ]
      }
    ]
  }'
```

### Example 2: Add Body Part and Equipment
```bash
# Add Body Part
curl -X POST http://localhost:4000/api/bodypart/add-body-part \
  -H "Content-Type: application/json" \
  -d '{"name": "Glutes", "description": "Gluteal muscles"}'

# Add Equipment
curl -X POST http://localhost:4000/api/equipment/add-equipment \
  -H "Content-Type: application/json" \
  -d '{"name": "Cable Machine", "description": "Multi-cable workout station"}'
```

### Example 3: Get All Templates of Specific Difficulty
```bash
curl -X GET http://localhost:4000/api/template/get-templates-by-difficulty/Beginner
```

---

## Next Steps

1. **Run Prisma Migration:**
   ```bash
   npx prisma migrate dev --name "add-templates-bodyparts-equipment"
   ```

2. **Restart the Server:**
   ```bash
   npm start
   ```

3. **Integrate with Frontend:**
   - Use these endpoints in your React components
   - Create UI for template selection/creation
   - Build forms for adding body parts and equipment manually

---

## Notes

- All timestamps are in ISO 8601 format
- Names for Body Parts and Equipment are case-insensitive and must be unique
- Template names are unique
- Deleting a template cascades to all related days and workouts
- Description fields are optional
