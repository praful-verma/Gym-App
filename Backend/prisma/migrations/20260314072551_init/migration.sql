/*
  Warnings:

  - Added the required column `duration` to the `Routine` table without a default value. This is not possible if the table is not empty.
  - Added the required column `repExercise` to the `Test` table without a default value. This is not possible if the table is not empty.
  - Added the required column `weightExercise` to the `Test` table without a default value. This is not possible if the table is not empty.

*/
-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_Routine" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "userId" INTEGER NOT NULL,
    "duration" TEXT NOT NULL,
    CONSTRAINT "Routine_userId_fkey" FOREIGN KEY ("userId") REFERENCES "userSplit" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_Routine" ("id", "name", "userId") SELECT "id", "name", "userId" FROM "Routine";
DROP TABLE "Routine";
ALTER TABLE "new_Routine" RENAME TO "Routine";
CREATE TABLE "new_Test" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "userId" TEXT NOT NULL,
    "maxWeight" TEXT NOT NULL,
    "maxReps" TEXT NOT NULL,
    "weightExercise" TEXT NOT NULL,
    "repExercise" TEXT NOT NULL
);
INSERT INTO "new_Test" ("id", "maxReps", "maxWeight", "userId") SELECT "id", "maxReps", "maxWeight", "userId" FROM "Test";
DROP TABLE "Test";
ALTER TABLE "new_Test" RENAME TO "Test";
CREATE UNIQUE INDEX "Test_userId_key" ON "Test"("userId");
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
