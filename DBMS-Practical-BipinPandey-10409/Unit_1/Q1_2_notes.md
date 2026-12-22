# Q1.2 Clinic Database

**Entities:** Patient, Doctor, Appointment, Prescription, Bill. The script creates them and prints the data dictionary.

**Schema vs instance:** the schema is the structure (tables, columns, constraints). The instance is the rows stored at a given moment.

## Why a DBMS instead of files
- **Redundancy:** patient details are stored once and referenced by ID.
- **Consistency:** keys and constraints reject invalid data.
- **Concurrent access:** transactions and locks stop users overwriting each other.
- **Recovery:** logs and backups restore data after a failure.
