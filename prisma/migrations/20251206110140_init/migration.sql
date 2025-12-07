/*
  Warnings:

  - You are about to drop the column `email` on the `Details` table. All the data in the column will be lost.
  - You are about to drop the column `name` on the `Details` table. All the data in the column will be lost.
  - Added the required column `fullName` to the `Details` table without a default value. This is not possible if the table is not empty.
  - Made the column `age` on table `Details` required. This step will fail if there are existing NULL values in that column.

*/
-- DropIndex
DROP INDEX "Details_email_key";

-- AlterTable
ALTER TABLE "Details" DROP COLUMN "email",
DROP COLUMN "name",
ADD COLUMN     "city" TEXT,
ADD COLUMN     "fullName" TEXT NOT NULL,
ALTER COLUMN "age" SET NOT NULL;
