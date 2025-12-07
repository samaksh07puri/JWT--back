/*
  Warnings:

  - You are about to drop the column `userId` on the `Details` table. All the data in the column will be lost.

*/
-- DropForeignKey
ALTER TABLE "Details" DROP CONSTRAINT "Details_userId_fkey";

-- AlterTable
ALTER TABLE "Details" DROP COLUMN "userId",
ADD COLUMN     "registerId" INTEGER;

-- AddForeignKey
ALTER TABLE "Details" ADD CONSTRAINT "Details_registerId_fkey" FOREIGN KEY ("registerId") REFERENCES "Register"("id") ON DELETE SET NULL ON UPDATE CASCADE;
