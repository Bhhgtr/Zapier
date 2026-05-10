/*
  Warnings:

  - The primary key for the `Action` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `Action` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `AvailableActions` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `AvailableActions` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `AvailableTriggers` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `AvailableTriggers` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `Trigger` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `Trigger` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `Zap` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `Zap` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `ZapRun` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `ZapRun` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The primary key for the `ZapRunOutBox` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The `id` column on the `ZapRunOutBox` table would be dropped and recreated. This will lead to data loss if there is data in the column.

*/
-- Drop foreign key constraints first
ALTER TABLE "Action" DROP CONSTRAINT "Action_actionId_fkey";
ALTER TABLE "Action" DROP CONSTRAINT "Action_zapId_fkey";
ALTER TABLE "Trigger" DROP CONSTRAINT "Trigger_triggerId_fkey";
ALTER TABLE "Trigger" DROP CONSTRAINT "Trigger_zapId_fkey";
ALTER TABLE "ZapRun" DROP CONSTRAINT "ZapRun_zapId_fkey";
ALTER TABLE "ZapRunOutBox" DROP CONSTRAINT "ZapRunOutBox_zapRunId_fkey";

-- Alter primary key columns to UUID type with db-generated default
ALTER TABLE "Zap" ALTER COLUMN "id" SET DEFAULT gen_random_uuid();
ALTER TABLE "Zap" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;

ALTER TABLE "Trigger" ALTER COLUMN "id" SET DEFAULT gen_random_uuid();
ALTER TABLE "Trigger" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;

ALTER TABLE "Action" ALTER COLUMN "id" SET DEFAULT gen_random_uuid();
ALTER TABLE "Action" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;

ALTER TABLE "AvailableActions" ALTER COLUMN "id" SET DEFAULT gen_random_uuid();
ALTER TABLE "AvailableActions" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;

ALTER TABLE "AvailableTriggers" ALTER COLUMN "id" SET DEFAULT gen_random_uuid();
ALTER TABLE "AvailableTriggers" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;

ALTER TABLE "ZapRun" ALTER COLUMN "id" SET DEFAULT gen_random_uuid();
ALTER TABLE "ZapRun" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;

ALTER TABLE "ZapRunOutBox" ALTER COLUMN "id" SET DEFAULT gen_random_uuid();
ALTER TABLE "ZapRunOutBox" ALTER COLUMN "id" TYPE UUID USING "id"::uuid;

-- Alter foreign key columns to UUID type too
ALTER TABLE "Trigger" ALTER COLUMN "zapId" TYPE UUID USING "zapId"::uuid;
ALTER TABLE "Trigger" ALTER COLUMN "triggerId" TYPE UUID USING "triggerId"::uuid;

ALTER TABLE "Action" ALTER COLUMN "zapId" TYPE UUID USING "zapId"::uuid;
ALTER TABLE "Action" ALTER COLUMN "actionId" TYPE UUID USING "actionId"::uuid;

ALTER TABLE "ZapRun" ALTER COLUMN "zapId" TYPE UUID USING "zapId"::uuid;

ALTER TABLE "ZapRunOutBox" ALTER COLUMN "zapRunId" TYPE UUID USING "zapRunId"::uuid;

ALTER TABLE "Zap" ALTER COLUMN "triggerId" TYPE UUID USING "triggerId"::uuid;
ALTER TABLE "Zap" ALTER COLUMN "actionId" TYPE UUID USING "actionId"::uuid;

-- Re-add foreign key constraints
ALTER TABLE "Action" ADD CONSTRAINT "Action_zapId_fkey" 
  FOREIGN KEY ("zapId") REFERENCES "Zap"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE "Action" ADD CONSTRAINT "Action_actionId_fkey" 
  FOREIGN KEY ("actionId") REFERENCES "AvailableActions"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE "Trigger" ADD CONSTRAINT "Trigger_zapId_fkey" 
  FOREIGN KEY ("zapId") REFERENCES "Zap"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE "Trigger" ADD CONSTRAINT "Trigger_triggerId_fkey" 
  FOREIGN KEY ("triggerId") REFERENCES "AvailableTriggers"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE "ZapRun" ADD CONSTRAINT "ZapRun_zapId_fkey" 
  FOREIGN KEY ("zapId") REFERENCES "Zap"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE "ZapRunOutBox" ADD CONSTRAINT "ZapRunOutBox_zapRunId_fkey" 
  FOREIGN KEY ("zapRunId") REFERENCES "ZapRun"("id") ON DELETE RESTRICT ON UPDATE CASCADE;