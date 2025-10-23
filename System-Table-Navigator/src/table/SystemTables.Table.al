table 88000 "System Tables"
{
    DataClassification = SystemMetadata;
    TableType = Temporary;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = SystemMetadata;
            AutoIncrement = true;
        }
        field(2; "Object ID"; Integer)
        {
            BlankZero = true;
            Caption = 'Object ID';
            DataClassification = SystemMetadata;
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
            Editable = false;
        }
        field(3; "Entry Type"; Enum "System Table Entry Type")
        {
            Caption = 'Entry Type';
            DataClassification = SystemMetadata;
            InitValue = Entry;
        }
        field(20; "Table Name"; Text[100])
        {
            CalcFormula = lookup(AllObjWithCaption."Object Name" where("Object Type" = filter(Table), "Object ID" = field("Object ID")));
            Caption = 'Table Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Display Name"; Text[249])
        {
            Caption = 'Display Name';
            DataClassification = SystemMetadata;
            Editable = false;
        }
        field(30; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = SystemMetadata;
        }
        field(41; "Direct Table Access"; Boolean)
        {
            Caption = 'Direct Table Access';
            DataClassification = SystemMetadata;
        }
        field(42; "MS page"; Boolean)
        {
            Caption = 'MS page';
            DataClassification = SystemMetadata;
        }
        field(43; "Page Id"; Integer)
        {
            Caption = 'Page Id';
            DataClassification = SystemMetadata;
        }
        field(44; "Blog links"; Text[500])
        {
            Caption = 'Blog';
            ExtendedDatatype = URL;
            DataClassification = SystemMetadata;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

    procedure FillSystemTables()
    begin
        if not Rec.IsEmpty() then
            Rec.DeleteAll();

        this.EntryNo := 0;

        // Data Administration
        this.AddCategory('Data Administration');
        this.AddPageEntry(Page::"Data Administration", 'Handling table and database sizes. Overview and cleanup', false, false, 'https://demiliani.com/2021/07/02/dynamics-365-business-central-data-administration/');
        this.AddPageEntry(2680, 'Search across all data defined in the setup', false, false, '');
        this.AddPageEntry(Page::"Table Information", 'Information about the number of records in all system and business tables', false, false, '');

        // Metadata
        this.AddCategory('Metadata');
        this.AddPageEntry(Page::"All Objects with Caption", 'Basic information about all al objects.', true, true, '');
        this.AddTableEntry(Database::"Field", 'Info about all fields in the DB. Use page for import to Excel.', Page::Fields, true, false, 'https://yzhums.com/1055/');
        this.AddTableEntry(Database::"Key", 'All keys in all tables', Page::Keys, true, false, '');
        this.AddTableEntry(Database::"Page Control Field", 'All controls on pages. Useful for API`s', Page::"Page Control Field", false, false, '');
        this.AddTableEntry(Database::"Add-in", 'All add-ins in the system', 0, false, false, '');
        this.AddTableEntry(Database::"Table Relations Metadata", 'Lookup relations between table fields', Page::"Table Relations Metadata", false, false, '');
        this.AddTableEntry(Database::"All Control Fields", 'Page, report, XMLPort controls', Page::"All Control Fields", false, false, '');
        this.AddTableEntry(Database::"Page Action", 'Info about actions', Page::"Page Actions", false, false, '');

        // Metadata per object type
        this.AddCategory('Metadata per object type');
        this.AddTableEntry(Database::"Table Metadata", 'Metadata for all table objects including DataPerCompany and ReplicateData properties', 0, false, false, '');
        this.AddTableEntry(Database::"CodeUnit Metadata", 'Check if SingleInstance and subtype', 0, false, false, '');
        this.AddTableEntry(Database::"Page Metadata", 'Metadata for all page objects including PageType, SourceTable, and other properties', 0, false, false, '');
        this.AddTableEntry(Database::"Report Metadata", 'Metadata for all report objects including ProcessingOnly and DefaultLayout properties', 0, false, false, '');
        this.AddTableEntry(Database::"Report Data Items", 'DataItems hierarchy and structure for each report', 0, false, false, '');
        this.AddTableEntry(Database::"Query Metadata", 'Metadata for all query objects including TopNumberOfRows and OrderBy settings', 0, false, false, '');

        // External systems integrations
        this.AddCategory('External systems integrations');
        this.AddTableEntry(Database::"Ext. Business Event Definition", 'All external business event. aka new manual webhooks', 0, false, false, '');
        this.AddTableEntry(Database::"External Event Subscription", 'Subscriptions to external business events from other apps', 0, false, false, '');
        this.AddTableEntry(Database::"API Webhook Subscription", 'Active webhook subscriptions for API notifications', 0, false, false, '');
        this.AddTableEntry(Database::"Tenant Web Service", 'Published SOAP and OData web services available for integration', 0, false, false, '');
        this.AddTableEntry(Database::"Api Web Service", 'System API web services metadata and availability', 0, false, false, '');
        this.AddPageEntry(Page::"Database Access Intent List", 'Configure read-only vs read-write database access intent for reports and queries', false, false, '');
        this.AddTableEntry(Database::"OData Edm Type", 'Edm types definitions', Page::"OData EDM Definitions", false, false, '');

        // Globalization and Utilities
        this.AddCategory('Globalization and Utilities');
        this.AddTableEntry(Database::"Date", 'All about dates: Day of the week, periods etc.', Page::Date, false, false, 'https://www.tharangac.com/2017/02/use-of-virtual-table-date-microsoft-dynamics-nav.html');
        this.AddTableEntry(Database::"Time Zone", 'Time zone definitions for multi-region deployments and UTC conversions', 0, false, false, '');
        this.AddTableEntry(Database::"Windows Language", 'Available windows languages', Page::"Windows Languages", true, true, 'https://yzhums.com/13602/');

        // Debugging
        this.AddCategory('Debugging');
        this.AddPageEntry(Page::"Performance Profiler", 'Capture a user flow from within the web client and view high-level information about time spent in the web client itself', false, true, 'https://demiliani.com/2022/03/22/dynamics-365-business-central-introducing-the-in-client-performance-profiler/');
        this.AddPageEntry(Page::"Latest Error", 'Last known error that occurred in the session', false, true, '');
        this.AddTableEntry(Database::"Event Subscription", 'Check who subscribed where', Page::"Event Subscriptions", false, false, '');
        this.AddTableEntry(Database::"Scheduled Task", 'Currently scheduled tasks', Page::"Scheduled Tasks", false, true, 'https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-task-scheduler');
        this.AddPageEntry(Page::"Event Recorder", 'Tool to record events', false, false, 'https://demiliani.com/2018/09/11/dynamics-365-business-central-using-the-event-recorder-for-developing/');
        this.AddTableEntry(Database::"Active Session", 'Currently active user sessions with login time and session details', 0, false, false, '');
        this.AddTableEntry(Database::"Session Event", 'Events logged during user sessions for diagnostics and troubleshooting', 0, false, false, '');
        this.AddTableEntry(Database::"Database Locks", 'Snapshot of all current database locks', 0, false, false, 'https://learn.microsoft.com/en-us/dynamics365/business-central/admin-view-database-locks');
        this.AddTableEntry(Database::"Database Wait Statistics", 'SQL wait statistics to identify database performance bottlenecks', Page::"Database Wait Statistics", false, false, 'https://www.linkedin.com/pulse/analyzing-database-performance-issues-dynamics-365-wait-pontoppidan');
        this.AddTableEntry(Database::"Database Missing Indexes", 'Suggested indexes that could improve query performance', Page::"Database Missing Indexes", false, false, '');

        // Apps
        this.AddCategory('Apps');
        this.AddPageEntry(Page::"Extension Management", 'Manage installed extensions: install, uninstall, configure, and view details', false, false, '');
        this.AddTableEntry(Database::"NAV App Installed App", 'List of currently installed extensions with version and publisher info', 0, false, false, '');
        this.AddTableEntry(Database::"NAV App Tenant Add-In", 'Control add-ins registered by installed extensions', 0, false, false, '');
        this.AddTableEntry(Database::"NAV App Tenant Operation", 'Extension installation and upgrade operations history', 0, false, false, '');
        this.AddTableEntry(Database::"NAV App Setting", 'Configuration settings for installed extensions', 0, false, false, '');

        // Other
        this.AddCategory('Other');
        this.AddTableEntry(Database::"License Permission", 'Permissions granted by the current license', 0, true, false, '');
        this.AddTableEntry(Database::"Access Control", 'User permission set assignments and effective permissions', 0, false, false, '');
        this.AddTableEntry(Database::"Record Link", 'Links and notes attached to records across all tables', 0, false, false, '');
        this.AddTableEntry(Database::"User Personalization", 'User-specific settings: profile, language, time zone, and preferences', 0, false, false, '');
        this.AddTableEntry(Database::"Page Data Personalization", 'User page customizations: hidden fields, column order, filters', 0, false, false, '');
        this.AddTableEntry(Database::"Tenant Media", 'Media files (images, documents) stored in the database', 0, false, false, '');
        this.AddTableEntry(Database::"Report Layout List", 'Available report layouts: RDLC, Word, and custom layouts', 0, false, false, '');

        // Reset to first record so page opens at the top
        Rec.FindFirst();
    end;

    local procedure AddCategory(CategoryName: Text[249])
    begin
        this.EntryNo += 1;
        Rec.Init();
        Rec."Entry No." := this.EntryNo;
        Rec."Entry Type" := Rec."Entry Type"::Category;
        Rec."Display Name" := CategoryName;
        Rec.Insert();
    end;

    local procedure AddTableEntry(TableID: Integer; EntryDescription: Text[250]; PageID: Integer; DirectAccess: Boolean; IsMSPage: Boolean; BlogLink: Text[500])
    begin
        this.EntryNo += 1;
        Rec.Init();
        Rec."Entry No." := this.EntryNo;
        Rec."Entry Type" := Rec."Entry Type"::Entry;
        Rec."Object ID" := TableID;
        Rec.Description := EntryDescription;
        Rec."Page Id" := PageID;
        Rec."Direct Table Access" := DirectAccess;
        Rec."MS page" := IsMSPage;
        Rec."Blog links" := BlogLink;
        Rec."Display Name" := this.GetTableCaptionAsText(TableID);
        Rec.Insert();
    end;

    local procedure AddPageEntry(PageID: Integer; EntryDescription: Text[250]; DirectAccess: Boolean; IsMSPage: Boolean; BlogLink: Text[500])
    begin
        this.EntryNo += 1;
        Rec.Init();
        Rec."Entry No." := this.EntryNo;
        Rec."Entry Type" := Rec."Entry Type"::Entry;
        Rec."Object ID" := 0;
        Rec.Description := EntryDescription;
        Rec."Page Id" := PageID;
        Rec."Direct Table Access" := DirectAccess;
        Rec."MS page" := IsMSPage;
        Rec."Blog links" := BlogLink;
        Rec."Display Name" := this.GetPageCaptionAsText(PageID);
        Rec.Insert();
    end;

    local procedure GetTableCaptionAsText(ObjectID: Integer): Text[249]
    var
        AllObjWithCaption: Record AllObjWithCaption;
    begin
        if not AllObjWithCaption.Get(AllObjWithCaption."Object Type"::Table, ObjectID) then
            exit('');
        exit(AllObjWithCaption."Object Caption");
    end;

    local procedure GetPageCaptionAsText(ObjectID: Integer): Text[249]
    var
        AllObjWithCaption: Record AllObjWithCaption;
    begin
        if not AllObjWithCaption.Get(AllObjWithCaption."Object Type"::Page, ObjectID) then
            exit('');
        exit(AllObjWithCaption."Object Caption");
    end;

    var
        EntryNo: Integer;
}
