-- ===== Location =====
CREATE TABLE Location (
  location_id     INTEGER PRIMARY KEY,
  address         TEXT NOT NULL,
  city            TEXT NOT NULL,
  state           TEXT NOT NULL,
  zip             TEXT NOT NULL,
  name            TEXT NOT NULL,
  business_hours  TEXT NOT NULL
);

-- ===== Machine =====
CREATE TABLE Machine (
  machine_id    INTEGER PRIMARY KEY,
  location_id   INTEGER NOT NULL,
  model         TEXT,
  install_date  TEXT, -- store as ISO string YYYY-MM-DD
  status        TEXT NOT NULL CHECK(status IN ('Active','Down','Maintenance')) DEFAULT 'Active',
  FOREIGN KEY(location_id) REFERENCES Location(location_id)
);

-- ===== Product =====
CREATE TABLE Product (
  product_id INTEGER PRIMARY KEY,
  brand      TEXT NOT NULL,
  category   TEXT NOT NULL,
  size       TEXT NOT NULL,
  MSRP       REAL NOT NULL
);

-- ===== Slot =====
CREATE TABLE Slot (
  slot_id       INTEGER PRIMARY KEY,
  machine_id    INTEGER NOT NULL,
  code          TEXT NOT NULL,
  product_id    INTEGER NOT NULL,
  capacity      INTEGER NOT NULL,
  current_price REAL NOT NULL,
  parlevel      INTEGER NOT NULL,
  UNIQUE(machine_id, code),
  FOREIGN KEY(machine_id) REFERENCES Machine(machine_id),
  FOREIGN KEY(product_id) REFERENCES Product(product_id)
);

-- ===== PaymentMethod =====
CREATE TABLE PaymentMethod (
  payment_method_id INTEGER PRIMARY KEY,
  name              TEXT NOT NULL UNIQUE
);

-- ===== Transaction =====
CREATE TABLE "Transaction" (
  txn_id            INTEGER PRIMARY KEY,
  machine_id        INTEGER NOT NULL,
  slot_id           INTEGER NOT NULL,
  payment_method_id INTEGER NOT NULL,
  qty               INTEGER NOT NULL DEFAULT 1,
  unitPrice         REAL NOT NULL,
  txnTimestamp      TEXT NOT NULL, 
  FOREIGN KEY(machine_id) REFERENCES Machine(machine_id),
  FOREIGN KEY(slot_id) REFERENCES Slot(slot_id),
  FOREIGN KEY(payment_method_id) REFERENCES PaymentMethod(payment_method_id)
);

-- ===== Staff =====
CREATE TABLE Staff (
  staff_id INTEGER PRIMARY KEY,
  name     TEXT NOT NULL,
  phone    TEXT NOT NULL,
  role     TEXT NOT NULL CHECK(role IN ('manager','staff'))
);

-- ===== RestockEvent =====
CREATE TABLE RestockEvent (
  restock_id        INTEGER PRIMARY KEY,
  machine_id        INTEGER NOT NULL,
  staff_id          INTEGER NOT NULL,
  restock_timestamp TEXT NOT NULL,
  notes             TEXT,
  FOREIGN KEY(machine_id) REFERENCES Machine(machine_id),
  FOREIGN KEY(staff_id)   REFERENCES Staff(staff_id)
);

-- ===== RestockLine =====
CREATE TABLE RestockLine (
  restockLine_id INTEGER PRIMARY KEY,
  restock_id     INTEGER NOT NULL,
  slot_id        INTEGER NOT NULL,
  quantityAdded  INTEGER NOT NULL,
  endingCount    INTEGER NOT NULL,
  UNIQUE(restock_id, slot_id),
  FOREIGN KEY(restock_id) REFERENCES RestockEvent(restock_id),
  FOREIGN KEY(slot_id)    REFERENCES Slot(slot_id)
);

