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
        field(5; "Data Version"; Integer)
        {
            Caption = 'Data Version';
            DataClassification = SystemMetadata;
            InitValue = 1;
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

        // Data Administration
        AddCategory('Data Administration');
        AddPageEntry(Page::"Data Administration", 'Handling table and database sizes. Overview and cleanup', false, false, 'https://demiliani.com/2021/07/02/dynamics-365-business-central-data-administration/');
        AddPageEntry(2680, 'Search across all data defined in the setup', false, false, '');
        AddPageEntry(Page::"Table Information", 'Information about the number of records in all system and business tables', false, false, '');

        // Metadata
        AddCategory('Metadata');
        AddPageEntry(Page::"All Objects with Caption", 'Basic information about all al objects.', true, true, '');
        AddTableEntry(Database::"Field", 'Info about all fields in the DB. Use page for import to Excel.', Page::Fields, true, false, 'https://yzhums.com/1055/');
        AddTableEntry(Database::"Key", 'All keys in all tables', Page::Keys, true, false, '');
        AddTableEntry(Database::"Page Control Field", 'All controls on pages. Useful for API`s', Page::"Page Control Field", false, false, '');
        AddTableEntry(Database::"Add-in", 'All add-ins in the system', 0, false, false, '');
        AddTableEntry(Database::"Table Relations Metadata", 'Lookup relations between table fields', Page::"Table Relations Metadata", false, false, '');
        AddTableEntry(Database::"All Control Fields", 'Page, report, XMLPort controls', Page::"All Control Fields", false, false, '');
        AddTableEntry(Database::"Page Action", 'Info about actions', Page::"Page Actions", false, false, '');

        // Metadata per object type
        AddCategory('Metadata per object type');
        AddTableEntry(Database::"Table Metadata", '', 0, false, false, '');
        AddTableEntry(Database::"CodeUnit Metadata", 'Check if SingleInstance and subtype', 0, false, false, '');
        AddTableEntry(Database::"Page Metadata", '', 0, false, false, '');
        AddTableEntry(Database::"Report Metadata", '', 0, false, false, '');
        AddTableEntry(Database::"Report Data Items", '', 0, false, false, '');
        AddTableEntry(Database::"Query Metadata", '', 0, false, false, '');

        // External systems integrations
        AddCategory('External systems integrations');
        AddTableEntry(Database::"Ext. Business Event Definition", 'All external business event. aka new manual webhooks', 0, false, false, '');
        AddTableEntry(Database::"External Event Subscription", '', 0, false, false, '');
        AddTableEntry(Database::"API Webhook Subscription", '', 0, false, false, '');
        AddTableEntry(Database::"Tenant Web Service", '', 0, false, false, '');
        AddTableEntry(Database::"Api Web Service", '', 0, false, false, '');
        AddPageEntry(Page::"Database Access Intent List", '', false, false, '');
        AddTableEntry(Database::"OData Edm Type", 'Edm types definitions', Page::"OData EDM Definitions", false, false, '');

        // Globalization and Utilities
        AddCategory('Globalization and Utilities');
        AddTableEntry(Database::"Date", 'All about dates: Day of the week, periods etc.', Page::Date, false, false, 'https://www.tharangac.com/2017/02/use-of-virtual-table-date-microsoft-dynamics-nav.html');
        AddTableEntry(Database::"Time Zone", '', 0, false, false, '');
        AddTableEntry(Database::"Windows Language", 'Available windows languages', Page::"Windows Languages", true, true, 'https://yzhums.com/13602/');

        // Debugging
        AddCategory('Debugging');
        AddPageEntry(Page::"Performance Profiler", 'Capture a user flow from within the web client and view high-level information about time spent in the web client itself', false, true, 'https://demiliani.com/2022/03/22/dynamics-365-business-central-introducing-the-in-client-performance-profiler/');
        AddPageEntry(Page::"Latest Error", 'Last known error that occurred in the session', false, true, '');
        AddTableEntry(Database::"Event Subscription", 'Check who subscribed where', Page::"Event Subscriptions", false, false, '');
        AddTableEntry(Database::"Scheduled Task", 'Currently scheduled tasks', Page::"Scheduled Tasks", false, true, 'https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-task-scheduler');
        AddPageEntry(Page::"Event Recorder", 'Tool to record events', false, false, 'https://demiliani.com/2018/09/11/dynamics-365-business-central-using-the-event-recorder-for-developing/');
        AddTableEntry(Database::"Active Session", '', 0, false, false, '');
        AddTableEntry(Database::"Session Event", '', 0, false, false, '');
        AddTableEntry(Database::"Database Locks", 'Snapshot of all current database locks', 0, false, false, 'https://learn.microsoft.com/en-us/dynamics365/business-central/admin-view-database-locks');
        AddTableEntry(Database::"Database Wait Statistics", '', Page::"Database Wait Statistics", false, false, 'https://www.linkedin.com/pulse/analyzing-database-performance-issues-dynamics-365-wait-pontoppidan');
        AddTableEntry(Database::"Database Missing Indexes", '', Page::"Database Missing Indexes", false, false, '');

        // Apps
        AddCategory('Apps');
        AddPageEntry(Page::"Extension Management", '', false, false, '');
        AddTableEntry(Database::"NAV App Installed App", '', 0, false, false, '');
        AddTableEntry(Database::"NAV App Tenant Add-In", '', 0, false, false, '');
        AddTableEntry(Database::"NAV App Tenant Operation", '', 0, false, false, '');
        AddTableEntry(Database::"NAV App Setting", '', 0, false, false, '');

        // Other
        AddCategory('Other');
        AddTableEntry(Database::"License Permission", '', 0, true, false, '');
        AddTableEntry(Database::"Access Control", '', 0, false, false, '');
        AddTableEntry(Database::"Record Link", '', 0, false, false, '');
        AddTableEntry(Database::"User Personalization", '', 0, false, false, '');
        AddTableEntry(Database::"Page Data Personalization", '', 0, false, false, '');
        AddTableEntry(Database::"Tenant Media", '', 0, false, false, '');
        AddTableEntry(Database::"Report Layout List", '', 0, false, false, '');
    end;

    local procedure AddCategory(CategoryName: Text[249])
    begin
        Rec.Init();
        Rec."Entry Type" := Rec."Entry Type"::Category;
        Rec."Display Name" := CategoryName;
        Rec.Insert();
    end;

    local procedure AddTableEntry(TableID: Integer; EntryDescription: Text[250]; PageID: Integer; DirectAccess: Boolean; IsMSPage: Boolean; BlogLink: Text[500])
    begin
        Rec.Init();
        Rec."Entry Type" := Rec."Entry Type"::Entry;
        Rec."Object ID" := TableID;
        Rec.Description := EntryDescription;
        Rec."Page Id" := PageID;
        Rec."Direct Table Access" := DirectAccess;
        Rec."MS page" := IsMSPage;
        Rec."Blog links" := BlogLink;
        Rec."Display Name" := GetTableCaptionAsText(TableID);
        Rec.Insert();
    end;

    local procedure AddPageEntry(PageID: Integer; EntryDescription: Text[250]; DirectAccess: Boolean; IsMSPage: Boolean; BlogLink: Text[500])
    begin
        Rec.Init();
        Rec."Entry Type" := Rec."Entry Type"::Entry;
        Rec."Object ID" := 0;
        Rec.Description := EntryDescription;
        Rec."Page Id" := PageID;
        Rec."Direct Table Access" := DirectAccess;
        Rec."MS page" := IsMSPage;
        Rec."Blog links" := BlogLink;
        Rec."Display Name" := GetPageCaptionAsText(PageID);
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
}
