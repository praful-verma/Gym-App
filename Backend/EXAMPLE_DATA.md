# Example Data - Ready to Use

Copy and paste these examples into Postman or curl to test your new endpoints!

---

## 📋 Body Parts Examples

### Add Chest
```json
{
  "name": "Chest",
  "description": "Pectoral muscles including upper, middle, and lower chest"
}
```

### Add Back
```json
{
  "name": "Back",
  "description": "Latissimus dorsi, rhomboids, and upper back muscles"
}
```

### Add Shoulders
```json
{
  "name": "Shoulders",
  "description": "Deltoids - front, side, and rear delts"
}
```

### Add Biceps
```json
{
  "name": "Biceps",
  "description": "Front arm muscles responsible for elbow flexion"
}
```

### Add Triceps
```json
{
  "name": "Triceps",
  "description": "Back arm muscles responsible for elbow extension"
}
```

### Add Legs
```json
{
  "name": "Legs",
  "description": "Quadriceps, hamstrings, glutes, and calf muscles"
}
```

### Add Forearms
```json
{
  "name": "Forearms",
  "description": "Wrist flexors and extensors"
}
```

### Add Core
```json
{
  "name": "Core",
  "description": "Abdominals, obliques, and deep stabilizers"
}
```

---

## 🏋️ Equipment Examples

### Add Barbell
```json
{
  "name": "Barbell",
  "description": "Olympic barbell 20kg, used for compound movements like squats, deadlifts, and bench press"
}
```

### Add Dumbbells
```json
{
  "name": "Dumbbells",
  "description": "Adjustable or fixed dumbbells ranging from 5kg to 50kg"
}
```

### Add Cable Machine
```json
{
  "name": "Cable Machine",
  "description": "Multi-cable workout station with adjustable pulleys"
}
```

### Add Treadmill
```json
{
  "name": "Treadmill",
  "description": "Motorized treadmill for cardio training"
}
```

### Add Bench
```json
{
  "name": "Bench",
  "description": "Adjustable weight bench for dumbbell and barbell exercises"
}
```

### Add Squat Rack
```json
{
  "name": "Squat Rack",
  "description": "Power rack with safety bars for squat and bench press"
}
```

### Add Pull-up Bar
```json
{
  "name": "Pull-up Bar",
  "description": "Horizontal bar for pull-ups and chin-ups"
}
```

### Add Resistance Bands
```json
{
  "name": "Resistance Bands",
  "description": "Elastic bands for resistance training and mobility work"
}
```

### Add Kettlebell
```json
{
  "name": "Kettlebell",
  "description": "Cast iron weights with handles for dynamic movements"
}
```

---

## 📅 Template Examples

### Template 1: Beginner Full Body (3 days/week)
```json
{
  "name": "Beginner Full Body",
  "description": "Perfect for fitness beginners. 3 days per week, easy to follow with proper form focus.",
  "duration": "8 weeks",
  "difficulty": "Beginner",
  "days": [
    {
      "name": "Monday",
      "workouts": [
        {
          "exerciseName": "Barbell Squats",
          "sets": 3,
          "reps": 10,
          "description": "Main lower body compound exercise"
        },
        {
          "exerciseName": "Dumbbell Bench Press",
          "sets": 3,
          "reps": 10,
          "description": "Upper body pushing exercise"
        },
        {
          "exerciseName": "Bent Over Dumbbell Rows",
          "sets": 3,
          "reps": 10,
          "description": "Upper body pulling exercise"
        }
      ]
    },
    {
      "name": "Wednesday",
      "workouts": [
        {
          "exerciseName": "Leg Press",
          "sets": 3,
          "reps": 12,
          "description": "Alternative lower body exercise"
        },
        {
          "exerciseName": "Dumbbell Shoulder Press",
          "sets": 3,
          "reps": 10,
          "description": "Shoulder development"
        },
        {
          "exerciseName": "Cable Rows",
          "sets": 3,
          "reps": 10,
          "description": "Back pulling variation"
        }
      ]
    },
    {
      "name": "Friday",
      "workouts": [
        {
          "exerciseName": "Deadlifts",
          "sets": 3,
          "reps": 8,
          "description": "Heavy compound lift for posterior chain"
        },
        {
          "exerciseName": "Incline Dumbbell Press",
          "sets": 3,
          "reps": 10,
          "description": "Upper chest focus"
        },
        {
          "exerciseName": "Dumbbell Curls",
          "sets": 3,
          "reps": 10,
          "description": "Arm development"
        }
      ]
    }
  ]
}
```

### Template 2: Intermediate Push/Pull/Legs (4 days/week)
```json
{
  "name": "PPL Split - Intermediate",
  "description": "Push/Pull/Legs split. 4 days per week. Great for building muscle and strength.",
  "duration": "12 weeks",
  "difficulty": "Intermediate",
  "days": [
    {
      "name": "Day 1 - Push",
      "workouts": [
        {
          "exerciseName": "Barbell Bench Press",
          "sets": 4,
          "reps": 8,
          "description": "Main chest builder"
        },
        {
          "exerciseName": "Incline Barbell Bench Press",
          "sets": 3,
          "reps": 10,
          "description": "Upper chest emphasis"
        },
        {
          "exerciseName": "Dumbbell Shoulder Press",
          "sets": 3,
          "reps": 10,
          "description": "Shoulder strength"
        },
        {
          "exerciseName": "Cable Flyes",
          "sets": 3,
          "reps": 12,
          "description": "Chest isolation"
        },
        {
          "exerciseName": "Tricep Pushdowns",
          "sets": 3,
          "reps": 12,
          "description": "Tricep isolation"
        }
      ]
    },
    {
      "name": "Day 2 - Pull",
      "workouts": [
        {
          "exerciseName": "Deadlifts",
          "sets": 4,
          "reps": 6,
          "description": "Heavy compound pull"
        },
        {
          "exerciseName": "Pull-ups",
          "sets": 3,
          "reps": 8,
          "description": "Main back builder"
        },
        {
          "exerciseName": "Barbell Rows",
          "sets": 3,
          "reps": 10,
          "description": "Mid-back development"
        },
        {
          "exerciseName": "Dumbbell Curls",
          "sets": 3,
          "reps": 10,
          "description": "Bicep isolation"
        },
        {
          "exerciseName": "Face Pulls",
          "sets": 3,
          "reps": 15,
          "description": "Rear delt and upper back"
        }
      ]
    },
    {
      "name": "Day 3 - Legs",
      "workouts": [
        {
          "exerciseName": "Barbell Squats",
          "sets": 4,
          "reps": 8,
          "description": "Main leg builder"
        },
        {
          "exerciseName": "Romanian Deadlifts",
          "sets": 3,
          "reps": 10,
          "description": "Hamstring focus"
        },
        {
          "exerciseName": "Leg Press",
          "sets": 3,
          "reps": 12,
          "description": "Quadricep emphasis"
        },
        {
          "exerciseName": "Leg Curls",
          "sets": 3,
          "reps": 12,
          "description": "Hamstring isolation"
        },
        {
          "exerciseName": "Calf Raises",
          "sets": 3,
          "reps": 15,
          "description": "Calf development"
        }
      ]
    },
    {
      "name": "Day 4 - Upper",
      "workouts": [
        {
          "exerciseName": "Incline Dumbbell Press",
          "sets": 3,
          "reps": 10,
          "description": "Upper chest"
        },
        {
          "exerciseName": "Seal Rows",
          "sets": 3,
          "reps": 10,
          "description": "Upper back"
        },
        {
          "exerciseName": "Dumbbell Shoulder Press",
          "sets": 3,
          "reps": 10,
          "description": "Shoulder strength"
        },
        {
          "exerciseName": "Cable Rows",
          "sets": 3,
          "reps": 12,
          "description": "Back finishing"
        },
        {
          "exerciseName": "Lateral Raises",
          "sets": 3,
          "reps": 12,
          "description": "Side delt isolation"
        }
      ]
    }
  ]
}
```

### Template 3: Advanced 6-Day Split
```json
{
  "name": "Advanced 6-Day Split",
  "description": "High-frequency training split. Designed for advanced lifters seeking maximum muscle development.",
  "duration": "16 weeks",
  "difficulty": "Advanced",
  "days": [
    {
      "name": "Monday - Chest & Front Delts",
      "workouts": [
        {
          "exerciseName": "Barbell Bench Press",
          "sets": 5,
          "reps": 5,
          "description": "Primary strength builder"
        },
        {
          "exerciseName": "Dumbbell Incline Press",
          "sets": 4,
          "reps": 8,
          "description": "Upper chest"
        },
        {
          "exerciseName": "Cable Flyes",
          "sets": 3,
          "reps": 12,
          "description": "Chest isolation"
        },
        {
          "exerciseName": "Machine Chest Press",
          "sets": 3,
          "reps": 15,
          "description": "Volume work"
        }
      ]
    },
    {
      "name": "Tuesday - Back & Rear Delts",
      "workouts": [
        {
          "exerciseName": "Deadlifts",
          "sets": 5,
          "reps": 3,
          "description": "Heavy compound"
        },
        {
          "exerciseName": "Barbell Rows",
          "sets": 4,
          "reps": 6,
          "description": "Strength focus"
        },
        {
          "exerciseName": "Pull-ups",
          "sets": 3,
          "reps": 8,
          "description": "Back width"
        },
        {
          "exerciseName": "Face Pulls",
          "sets": 3,
          "reps": 15,
          "description": "Rear delts and shoulder health"
        }
      ]
    },
    {
      "name": "Wednesday - Legs (Quad Focus)",
      "workouts": [
        {
          "exerciseName": "Barbell Squats",
          "sets": 5,
          "reps": 5,
          "description": "Heavy compound lift"
        },
        {
          "exerciseName": "Front Squats",
          "sets": 3,
          "reps": 8,
          "description": "Quad emphasis"
        },
        {
          "exerciseName": "Leg Press",
          "sets": 3,
          "reps": 10,
          "description": "Volume work"
        },
        {
          "exerciseName": "Leg Extensions",
          "sets": 3,
          "reps": 15,
          "description": "Quad isolation"
        }
      ]
    },
    {
      "name": "Thursday - Shoulders & Arms",
      "workouts": [
        {
          "exerciseName": "Military Press",
          "sets": 4,
          "reps": 6,
          "description": "Shoulder strength"
        },
        {
          "exerciseName": "Dumbbell Shoulder Press",
          "sets": 3,
          "reps": 10,
          "description": "Shoulder hypertrophy"
        },
        {
          "exerciseName": "Lateral Raises",
          "sets": 3,
          "reps": 12,
          "description": "Side delt isolation"
        },
        {
          "exerciseName": "Barbell Curls",
          "sets": 3,
          "reps": 8,
          "description": "Bicep strength"
        },
        {
          "exerciseName": "Tricep Dips",
          "sets": 3,
          "reps": 8,
          "description": "Tricep strength"
        }
      ]
    },
    {
      "name": "Friday - Legs (Hamstring Focus)",
      "workouts": [
        {
          "exerciseName": "Romanian Deadlifts",
          "sets": 4,
          "reps": 6,
          "description": "Hamstring strength"
        },
        {
          "exerciseName": "Leg Curls",
          "sets": 3,
          "reps": 10,
          "description": "Hamstring isolation"
        },
        {
          "exerciseName": "Hack Squats",
          "sets": 3,
          "reps": 8,
          "description": "Quad volume"
        },
        {
          "exerciseName": "Calf Raises",
          "sets": 3,
          "reps": 15,
          "description": "Calf development"
        }
      ]
    },
    {
      "name": "Saturday - Back & Biceps",
      "workouts": [
        {
          "exerciseName": "T-Bar Rows",
          "sets": 4,
          "reps": 8,
          "description": "Back thickness"
        },
        {
          "exerciseName": "Seal Rows",
          "sets": 3,
          "reps": 10,
          "description": "Upper back"
        },
        {
          "exerciseName": "Weighted Pull-ups",
          "sets": 3,
          "reps": 6,
          "description": "Strength focus"
        },
        {
          "exerciseName": "Dumbbell Curls",
          "sets": 3,
          "reps": 10,
          "description": "Bicep hypertrophy"
        },
        {
          "exerciseName": "Cable Curls",
          "sets": 3,
          "reps": 12,
          "description": "Bicep finisher"
        }
      ]
    }
  ]
}
```

### Template 4: Beginner Cardio & Strength
```json
{
  "name": "Cardio & Strength Combo",
  "description": "Perfect for beginners wanting to improve both cardiovascular fitness and strength.",
  "duration": "6 weeks",
  "difficulty": "Beginner",
  "days": [
    {
      "name": "Monday - Strength Day 1",
      "workouts": [
        {
          "exerciseName": "Bodyweight Squats",
          "sets": 3,
          "reps": 15,
          "description": "Lower body endurance"
        },
        {
          "exerciseName": "Push-ups",
          "sets": 3,
          "reps": 10,
          "description": "Upper body push"
        },
        {
          "exerciseName": "Dumbbell Rows",
          "sets": 3,
          "reps": 12,
          "description": "Upper body pull"
        }
      ]
    },
    {
      "name": "Tuesday - Cardio Day",
      "workouts": [
        {
          "exerciseName": "Treadmill Run",
          "sets": 1,
          "reps": 30,
          "description": "30 minutes steady state"
        }
      ]
    },
    {
      "name": "Wednesday - Strength Day 2",
      "workouts": [
        {
          "exerciseName": "Leg Press",
          "sets": 3,
          "reps": 12,
          "description": "Lower body strength"
        },
        {
          "exerciseName": "Dumbbell Shoulder Press",
          "sets": 3,
          "reps": 10,
          "description": "Shoulder strength"
        },
        {
          "exerciseName": "Dumbbell Curls",
          "sets": 2,
          "reps": 12,
          "description": "Arm development"
        }
      ]
    },
    {
      "name": "Thursday - Active Recovery",
      "workouts": [
        {
          "exerciseName": "Light Walking",
          "sets": 1,
          "reps": 30,
          "description": "30 minutes easy walking"
        }
      ]
    },
    {
      "name": "Friday - Strength Day 3",
      "workouts": [
        {
          "exerciseName": "Goblet Squats",
          "sets": 3,
          "reps": 12,
          "description": "Lower body focus"
        },
        {
          "exerciseName": "Bench Press",
          "sets": 3,
          "reps": 10,
          "description": "Chest strength"
        },
        {
          "exerciseName": "Plank",
          "sets": 3,
          "reps": 30,
          "description": "Core stability (seconds)"
        }
      ]
    }
  ]
}
```

---

## 🧪 cURL Command Examples

### Create First Body Part
```bash
curl -X POST http://localhost:4000/api/bodypart/add-body-part \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Chest",
    "description": "Pectoral muscles"
  }'
```

### Create First Equipment
```bash
curl -X POST http://localhost:4000/api/equipment/add-equipment \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Barbell",
    "description": "Olympic barbell for compound movements"
  }'
```

### Create Template (Beginner Full Body)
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
            "exerciseName": "Barbell Squats",
            "sets": 3,
            "reps": 10,
            "description": "Main lower body"
          }
        ]
      }
    ]
  }'
```

### Get All Templates
```bash
curl -X GET http://localhost:4000/api/template/get-all-templates
```

### Get Beginner Templates
```bash
curl -X GET http://localhost:4000/api/template/get-templates-by-difficulty/Beginner
```

---

## 💾 Bulk Insert Script (Node.js)

```javascript
// seedData.js - Run this to populate initial data
import fetch from 'node-fetch';

const BASE_URL = 'http://localhost:4000/api';

const bodyParts = [
  { name: 'Chest', description: 'Pectoral muscles' },
  { name: 'Back', description: 'Latissimus and upper back' },
  { name: 'Shoulders', description: 'Deltoids' },
  { name: 'Biceps', description: 'Front arm' },
  { name: 'Triceps', description: 'Back arm' },
  { name: 'Legs', description: 'Quadriceps, hamstrings, glutes' },
  { name: 'Forearms', description: 'Wrist flexors and extensors' },
  { name: 'Core', description: 'Abdominals and obliques' }
];

const equipment = [
  { name: 'Barbell', description: 'Olympic barbell' },
  { name: 'Dumbbells', description: 'Free weights' },
  { name: 'Cable Machine', description: 'Multi-cable station' },
  { name: 'Treadmill', description: 'Cardio machine' },
  { name: 'Bench', description: 'Weight bench' },
  { name: 'Squat Rack', description: 'Power rack' },
  { name: 'Pull-up Bar', description: 'Chin-up bar' }
];

async function seedBodyParts() {
  console.log('Adding body parts...');
  for (const bodyPart of bodyParts) {
    try {
      const response = await fetch(`${BASE_URL}/bodypart/add-body-part`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(bodyPart)
      });
      const data = await response.json();
      console.log(`✓ Added: ${bodyPart.name}`);
    } catch (error) {
      console.error(`✗ Error adding ${bodyPart.name}:`, error.message);
    }
  }
}

async function seedEquipment() {
  console.log('\nAdding equipment...');
  for (const equip of equipment) {
    try {
      const response = await fetch(`${BASE_URL}/equipment/add-equipment`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(equip)
      });
      const data = await response.json();
      console.log(`✓ Added: ${equip.name}`);
    } catch (error) {
      console.error(`✗ Error adding ${equip.name}:`, error.message);
    }
  }
}

async function seed() {
  await seedBodyParts();
  await seedEquipment();
  console.log('\n✨ Seeding complete!');
}

seed();
```

---

**Ready to copy-paste and start using! Pick any example and adapt it to your needs.** 🚀
