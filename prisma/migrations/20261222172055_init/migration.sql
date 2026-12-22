-- CreateTable
CREATE TABLE "Vulnerability" (
    "cveId" TEXT NOT NULL,
    "vendor" TEXT NOT NULL,
    "product" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "dateAdded" DATE NOT NULL,
    "dueDate" DATE NOT NULL,
    "ransomwareKnown" BOOLEAN NOT NULL,
    "fisrtSeenAt" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Vulnerability_pkey" PRIMARY KEY ("cveId")
);
