BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "diagnoses" (
	"id"	INTEGER,
	"code"	TEXT,
	"description"	TEXT NOT NULL,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "encounters" (
	"id"	INTEGER,
	"patient_id"	INTEGER NOT NULL,
	"encounter_date"	 DEFAULT CURRENT_TIMESTAMP,
	"department"	TEXT,
	"clinician"	TEXT,
	"triage"	TEXT,
	"notes"	TEXT,
	"created_by"	INTEGER,
	"created_at"	 DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("created_by") REFERENCES "users"("id"),
	FOREIGN KEY("patient_id") REFERENCES "patients"("id") on DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS "patient_diagnoses" (
	"id"	INTEGER,
	"encounter_id"	INTEGER NOT NULL,
	"diagnosis_id"	INTEGER NOT NULL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("diagnosis_id") REFERENCES "diagnoses"("id") on DELETE CASCADE,
	FOREIGN KEY("encounter_id") REFERENCES "encounters"("id") on DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS "patients" (
	"id"	INTEGER,
	"medical_record_number"	TEXT NOT NULL UNIQUE,
	"first_name"	TEXT NOT NULL,
	"last_name"	TEXT NOT NULL,
	"gender"	TEXT,
	"date_of_birth"	TEXT NOT NULL,
	"national_id"	TEXT UNIQUE,
	"address"	TEXT,
	"city"	text,
	"province"	TEXT,
	"postal_code"	TEXT,
	"metadata"	JSON,
	"primary_contact"	INTEGER,
	"secondary_contact"	INTEGER,
	"created_by"	INTEGER,
	"created_at"	 DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("created_by") REFERENCES "users"("id")
);
CREATE TABLE IF NOT EXISTS "users" (
	"id"	INTEGER,
	"username"	TEXT NOT NULL UNIQUE,
	"password_hash"	TEXT NOT NULL,
	"role"	TEXT NOT NULL,
	"created_at"	 DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("id" AUTOINCREMENT)
);
INSERT INTO "encounters" VALUES (1,1,'2025-12-12 13:06:24','Emergency','Dr Khumalo',NULL,NULL,NULL,'2025-12-12 13:06:24');
INSERT INTO "patients" VALUES (1,'MRN1001','Anna','Moyo',NULL,'1997-08-24',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2025-12-12 13:06:24');
COMMIT;
