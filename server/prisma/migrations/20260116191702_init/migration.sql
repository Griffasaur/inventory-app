-- CreateEnum
CREATE TYPE "ListingStatus" AS ENUM ('DRAFT', 'ACTIVE', 'ENDED');

-- CreateEnum
CREATE TYPE "SaleChannel" AS ENUM ('EBAY', 'LOCAL', 'OTHER');

-- CreateTable
CREATE TABLE "Store" (
    "id" SERIAL NOT NULL,
    "storeName" VARCHAR(50) NOT NULL,
    "userId" INTEGER NOT NULL,

    CONSTRAINT "Store_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Item" (
    "id" SERIAL NOT NULL,
    "storeId" INTEGER NOT NULL,
    "title" VARCHAR(100) NOT NULL,
    "cost" DECIMAL(10,2) NOT NULL,
    "quantityOnHand" INTEGER NOT NULL,
    "sku" VARCHAR(30),
    "condition" VARCHAR(30),
    "category" VARCHAR(30),
    "notes" VARCHAR(255),
    "purchaseDate" TIMESTAMP(3),

    CONSTRAINT "Item_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Listing" (
    "id" SERIAL NOT NULL,
    "itemId" INTEGER NOT NULL,
    "platform" VARCHAR(20) NOT NULL,
    "url" VARCHAR(2048),
    "status" "ListingStatus" NOT NULL DEFAULT 'DRAFT',
    "listedQuantity" INTEGER NOT NULL,
    "listPrice" DECIMAL(10,2),
    "notes" VARCHAR(255),
    "listDate" TIMESTAMP(3),

    CONSTRAINT "Listing_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Sale" (
    "id" SERIAL NOT NULL,
    "itemId" INTEGER NOT NULL,
    "listingId" INTEGER,
    "channel" "SaleChannel" NOT NULL,
    "soldAt" TIMESTAMP(3) NOT NULL,
    "salePrice" DECIMAL(10,2) NOT NULL,
    "quantity" INTEGER NOT NULL,
    "referenceId" VARCHAR(50),
    "notes" VARCHAR(255),

    CONSTRAINT "Sale_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "Store_userId_idx" ON "Store"("userId");

-- CreateIndex
CREATE INDEX "Item_storeId_idx" ON "Item"("storeId");

-- CreateIndex
CREATE INDEX "Listing_itemId_status_idx" ON "Listing"("itemId", "status");

-- CreateIndex
CREATE INDEX "Sale_itemId_idx" ON "Sale"("itemId");

-- CreateIndex
CREATE INDEX "Sale_listingId_idx" ON "Sale"("listingId");

-- CreateIndex
CREATE INDEX "Sale_soldAt_idx" ON "Sale"("soldAt");

-- AddForeignKey
ALTER TABLE "Item" ADD CONSTRAINT "Item_storeId_fkey" FOREIGN KEY ("storeId") REFERENCES "Store"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Listing" ADD CONSTRAINT "Listing_itemId_fkey" FOREIGN KEY ("itemId") REFERENCES "Item"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Sale" ADD CONSTRAINT "Sale_itemId_fkey" FOREIGN KEY ("itemId") REFERENCES "Item"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Sale" ADD CONSTRAINT "Sale_listingId_fkey" FOREIGN KEY ("listingId") REFERENCES "Listing"("id") ON DELETE SET NULL ON UPDATE CASCADE;
