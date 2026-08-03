/*
  Warnings:

  - You are about to drop the column `isGenerating` on the `Message` table. All the data in the column will be lost.

*/
-- CreateEnum
CREATE TYPE "MessageStatus" AS ENUM ('IN_QUEUE', 'PARSING', 'THINKING', 'GENERATING', 'DONE');

-- AlterTable
ALTER TABLE "Message" DROP COLUMN "isGenerating",
ADD COLUMN     "status" "MessageStatus" DEFAULT 'IN_QUEUE';
