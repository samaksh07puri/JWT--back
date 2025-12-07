-- AlterTable
ALTER TABLE "Details" ADD COLUMN     "userId" INTEGER;

-- AddForeignKey
ALTER TABLE "Details" ADD CONSTRAINT "Details_userId_fkey" FOREIGN KEY ("userId") REFERENCES "Register"("id") ON DELETE SET NULL ON UPDATE CASCADE;
