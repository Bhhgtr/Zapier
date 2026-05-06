/*
  Warnings:

  - You are about to drop the column `actionId` on the `Zap` table. All the data in the column will be lost.
  - You are about to drop the `AvailableActions` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `AvailableTriggers` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `ZapRunOutBox` table. If the table is not empty, all the data it contains will be lost.
*/

-- DropForeignKey (must happen BEFORE any type changes)
ALTER TABLE "Action" DROP CONSTRAINT "Action_actionId_fkey";
ALTER TABLE "Action" DROP CONSTRAINT "Action_zapId_fkey";
ALTER TABLE "Trigger" DROP CONSTRAINT "Trigger_triggerId_fkey";
ALTER TABLE "Trigger" DROP CONSTRAINT "Trigger_zapId_fkey";
ALTER TABLE "ZapRun" DROP CONSTRAINT "ZapRun_zapId_fkey";
ALTER TABLE "ZapRunOutBox" DROP CONSTRAINT "ZapRunOutBox_zapRunId_fkey";

-- AlterTable: Zap
ALTER TABLE "Zap" DROP COLUMN "actionId";
ALTER TABLE "Zap" ALTER COLUMN "triggerId" TYPE UUID USING "triggerId"::uuid;
ALTER TABLE "Zap" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;

-- AlterTable: Trigger
ALTER TABLE "Trigger" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;
ALTER TABLE "Trigger" ALTER COLUMN "zapId" TYPE UUID USING "zapId"::uuid;
ALTER TABLE "Trigger" ALTER COLUMN "triggerId" TYPE UUID USING "triggerId"::uuid;

-- AlterTable: Action
ALTER TABLE "Action" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;
ALTER TABLE "Action" ALTER COLUMN "zapId" TYPE UUID USING "zapId"::uuid;
ALTER TABLE "Action" ALTER COLUMN "actionId" TYPE UUID USING "actionId"::uuid;

-- AlterTable: ZapRun
ALTER TABLE "ZapRun" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;
ALTER TABLE "ZapRun" ALTER COLUMN "zapId" TYPE UUID USING "zapId"::uuid;

-- DropTable
DROP TABLE "AvailableActions";
DROP TABLE "AvailableTriggers";
DROP TABLE "ZapRunOutBox";

-- CreateTable
CREATE TABLE "AvailableAction" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "name" TEXT NOT NULL,
    CONSTRAINT "AvailableAction_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AvailableTrigger" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "name" TEXT NOT NULL,
    CONSTRAINT "AvailableTrigger_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ZapRunOutbox" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "zapRunId" UUID NOT NULL,
    CONSTRAINT "ZapRunOutbox_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "ZapRunOutbox_zapRunId_key" ON "ZapRunOutbox"("zapRunId");

-- AddForeignKey
ALTER TABLE "Trigger" ADD CONSTRAINT "Trigger_triggerId_fkey" FOREIGN KEY ("triggerId") REFERENCES "AvailableTrigger"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Trigger" ADD CONSTRAINT "Trigger_zapId_fkey" FOREIGN KEY ("zapId") REFERENCES "Zap"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Action" ADD CONSTRAINT "Action_zapId_fkey" FOREIGN KEY ("zapId") REFERENCES "Zap"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "Action" ADD CONSTRAINT "Action_actionId_fkey" FOREIGN KEY ("actionId") REFERENCES "AvailableAction"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "ZapRun" ADD CONSTRAINT "ZapRun_zapId_fkey" FOREIGN KEY ("zapId") REFERENCES "Zap"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE "ZapRunOutbox" ADD CONSTRAINT "ZapRunOutbox_zapRunId_fkey" FOREIGN KEY ("zapRunId") REFERENCES "ZapRun"("id") ON DELETE RESTRICT ON UPDATE CASCADE;