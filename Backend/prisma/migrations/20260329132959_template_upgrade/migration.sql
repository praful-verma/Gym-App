/*
  Warnings:

  - You are about to drop the column `description` on the `TemplateWorkout` table. All the data in the column will be lost.
  - You are about to drop the column `exerciseName` on the `TemplateWorkout` table. All the data in the column will be lost.
  - You are about to drop the column `reps` on the `TemplateWorkout` table. All the data in the column will be lost.
  - You are about to drop the column `sets` on the `TemplateWorkout` table. All the data in the column will be lost.
  - Added the required column `exerciseId` to the `TemplateWorkout` table without a default value. This is not possible if the table is not empty.

*/
-- CreateTable
CREATE TABLE "TemplateSet" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "templateWorkoutId" INTEGER NOT NULL,
    "setNo" INTEGER NOT NULL,
    "weight" REAL NOT NULL,
    "repetitions" INTEGER NOT NULL,
    CONSTRAINT "TemplateSet_templateWorkoutId_fkey" FOREIGN KEY ("templateWorkoutId") REFERENCES "TemplateWorkout" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_TemplateWorkout" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "templateDayId" INTEGER NOT NULL,
    "exerciseId" INTEGER NOT NULL,
    CONSTRAINT "TemplateWorkout_exerciseId_fkey" FOREIGN KEY ("exerciseId") REFERENCES "Exercise" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "TemplateWorkout_templateDayId_fkey" FOREIGN KEY ("templateDayId") REFERENCES "TemplateDay" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);
INSERT INTO "new_TemplateWorkout" ("id", "templateDayId") SELECT "id", "templateDayId" FROM "TemplateWorkout";
DROP TABLE "TemplateWorkout";
ALTER TABLE "new_TemplateWorkout" RENAME TO "TemplateWorkout";
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
