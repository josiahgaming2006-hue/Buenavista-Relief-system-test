# Beneficiaries Module - Setup Instructions

## Database Migration

If using an existing database, run the migration:

```sql
ALTER TABLE `beneficiaries` 
ADD COLUMN `household_id` VARCHAR(20) NOT NULL UNIQUE AFTER `id`,
ADD COLUMN `status` VARCHAR(20) DEFAULT 'Active' AFTER `household_size`,
ADD COLUMN `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP AFTER `created_at`,
ADD COLUMN `deleted_at` TIMESTAMP NULL DEFAULT NULL AFTER `updated_at`,
ADD INDEX (`deleted_at`);
```

Or if starting fresh, use the updated `database.sql` file.

## Module Features

### 1. Beneficiary List
- Paginated table with 10 items per page
- Search by household ID, name, or address
- Filter by barangay
- Filter by status (Active/Inactive)
- Display QR codes for each beneficiary
- Actions: View, Edit, Delete

### 2. Add Beneficiary
- Automatic household ID generation (BV-YYYY-XXXXXX format)
- Auto-generated QR code saved to `uploads/qrcodes/`
- Dynamic add/remove family members
- Form validation with CSRF protection
- XSS and SQL injection protection

### 3. Edit Beneficiary
- Update household information
- Modify family members list
- All validations apply

### 4. View Beneficiary
- Full details display
- QR code display
- Family members list
- Links to edit or delete

### 5. QR Code Generation
- Automatic generation when adding beneficiary
- Stored in `uploads/qrcodes/` directory
- Uses QR Server API (external, free)
- Displays on list and view pages

## Routing

All beneficiary routes use query string routing:

- `/relief-system/index.php?page=beneficiaries` - List
- `/relief-system/index.php?page=beneficiaries-add` - Add form
- `/relief-system/index.php?page=beneficiaries-store` - Save beneficiary (POST)
- `/relief-system/index.php?page=beneficiaries-view&id=1` - View details
- `/relief-system/index.php?page=beneficiaries-edit&id=1` - Edit form
- `/relief-system/index.php?page=beneficiaries-update` - Update beneficiary (POST)
- `/relief-system/index.php?page=beneficiaries-delete` - Delete beneficiary (POST)

## File Structure

```
app/
├── models/
│   ├── Beneficiary.php       (NEW)
│   ├── FamilyMember.php      (NEW)
│   └── Barangay.php          (NEW)
├── controllers/
│   ├── BeneficiaryController.php  (NEW)
│   └── DashboardController.php    (UPDATED)

helpers/
└── QRCodeHelper.php          (NEW)

views/
├── beneficiaries/            (NEW)
│   ├── list.php
│   ├── add.php
│   ├── edit.php
│   └── view.php
├── dashboard/
│   └── index.php             (UPDATED)
└── layouts/
    └── sidebar.php           (UPDATED)

database/
└── migration_add_beneficiaries_module.sql  (NEW)

uploads/
└── qrcodes/                  (Directory for QR code images)
```

## Security Features

- ✓ PDO prepared statements (all database queries)
- ✓ CSRF token validation (forms)
- ✓ XSS protection (htmlspecialchars on all outputs)
- ✓ SQL injection protection (parameterized queries)
- ✓ Authentication check (all beneficiary pages)
- ✓ Soft delete (beneficiaries marked as deleted, not removed)

## Dependencies

- PHP 8.0+
- MySQL/MariaDB
- Bootstrap 5
- No external PHP libraries required
- QR code generation via external API (internet required)

## Notes

- Family members are optional (at least one field can be empty)
- Household ID is auto-generated and unique
- QR codes require internet connection for generation
- All dates use timestamps for audit trail
- Beneficiaries can be filtered by deletion status (deleted_at field)
