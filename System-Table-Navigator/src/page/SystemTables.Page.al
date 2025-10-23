page 88000 "System Tables"
{
    ApplicationArea = All;
    Caption = 'System Table Navigator';
    PageType = List;
    SourceTable = "System Tables";
    SourceTableTemporary = true;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Display Name"; Rec."Display Name")
                {
                    ToolTip = 'Name of the system table, page, or category';
                    StyleExpr = StyleExp;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Detailed description of purpose and usage';
                }
                field("Object ID"; Rec."Object ID")
                {
                    ToolTip = 'Business Central object ID for the table';
                    HideValue = HideValues;
                }
                field("Page Id"; Rec."Page Id")
                {
                    ToolTip = 'Page ID to open for viewing or managing this table';
                    HideValue = HideValues;
                }
                field("Table Name"; Rec."Table Name")
                {
                    ToolTip = 'Technical table name in Business Central';
                    HideValue = HideValues;
                }
                field("Blog links"; Rec."Blog links")
                {
                    ToolTip = 'External blog articles and documentation links';
                    HideValue = HideValues;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Reset)
            {
                ApplicationArea = All;
                Caption = 'Refresh table list';
                Image = ResetStatus;
                ToolTip = 'Reload the system tables catalog with latest data';

                trigger OnAction()
                begin
                    Rec.FillSystemTables();
                    CurrPage.Update(false);
                end;
            }
            action("Open Table")
            {
                ApplicationArea = All;
                Caption = 'Open Table';
                Image = Open;
                ToolTip = 'Open the selected system table in a new browser tab';
                Enabled = Rec."Object ID" <> 0;

                trigger OnAction()
                begin
                    Hyperlink(GetUrl(ClientType::Current, CompanyName, ObjectType::Table, Rec."Object ID"));
                end;
            }
            action("Open Page")
            {
                ApplicationArea = All;
                Caption = 'Open Page';
                Image = Open;
                ToolTip = 'Open the associated page for this system table';
                Enabled = Rec."Page Id" <> 0;

                trigger OnAction()
                begin
                    Page.Run(Rec."Page Id");
                end;
            }
            action("Open Blog")
            {
                ApplicationArea = All;
                Caption = 'Open Blog';
                Image = Open;
                ToolTip = 'Open related blog article or documentation in browser';
                Enabled = Rec."Blog links" <> '';

                trigger OnAction()
                begin
                    Hyperlink(Rec."Blog links");
                end;
            }
            action("Environment Information")
            {
                ApplicationArea = All;
                Caption = 'Environment  Information';
                Image = Open;
                ToolTip = 'Display environment details including tenant ID, user ID, and Azure AD information';

                trigger OnAction()
                var
                    EnvironmentInfo: Codeunit "Environment Information";
                    AzureAD: Codeunit "Azure AD Tenant";
                    MsgBuilder: TextBuilder;
                begin
                    MsgBuilder.AppendLine('Environment Information');
                    MsgBuilder.AppendLine(StrSubstNo('Environment Name: %1', EnvironmentInfo.GetEnvironmentName()));
                    MsgBuilder.AppendLine(StrSubstNo('Application Family: %1', EnvironmentInfo.GetApplicationFamily()));
                    MsgBuilder.AppendLine(StrSubstNo('Tenant Name: %1', TenantId()));
                    MsgBuilder.AppendLine(StrSubstNo('Tenant Domain Name: %1', AzureAD.GetAadTenantDomainName()));
                    MsgBuilder.AppendLine(StrSubstNo('Microsoft Entra tenant ID: %1', AzureAD.GetAadTenantId()));
                    MsgBuilder.AppendLine(StrSubstNo('User Id: %1', UserId()));
                    MsgBuilder.AppendLine(StrSubstNo('User Security Id: %1', Format(UserSecurityId()).TrimStart('{').TrimEnd('}').ToLower()));
                    Message(MsgBuilder.ToText());
                end;
            }
            action("Application Information")
            {
                ApplicationArea = All;
                Caption = 'Application Information';
                Image = Open;
                ToolTip = 'Display Business Central application version, build, and platform details';

                trigger OnAction()
                var
                    AppSysConstants: Codeunit "Application System Constants";
                    MsgBuilder: TextBuilder;
                begin
                    MsgBuilder.AppendLine('Application Information');
                    MsgBuilder.AppendLine(StrSubstNo('Application Version: %1', AppSysConstants.ApplicationVersion()));
                    MsgBuilder.AppendLine(StrSubstNo('Build File Version: %1', AppSysConstants.BuildFileVersion()));
                    MsgBuilder.AppendLine(StrSubstNo('Application Build: %1', AppSysConstants.ApplicationBuild()));
                    MsgBuilder.AppendLine(StrSubstNo('Platform Product Version: %1', AppSysConstants.PlatformProductVersion()));
                    MsgBuilder.AppendLine(StrSubstNo('Platform File Version: %1', AppSysConstants.PlatformFileVersion()));
                    MsgBuilder.AppendLine(StrSubstNo('Build Branch: %1', AppSysConstants.BuildBranch()));
                    Message(MsgBuilder.ToText());
                end;
            }

        }
        area(Promoted)
        {
            group(Open)
            {
                ShowAs = Standard;
                actionref(OpenPage; "Open Page") { }
                actionref(OpenTable; "Open Table") { }
                actionref(OpenBlog; "Open Blog") { }

            }
            group(Info)
            {
                actionref(EnvInfo; "Environment Information") { }
                actionref(ApplicationInfo; "Application Information") { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.FillSystemTables();
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    local procedure SetStyle()
    begin
        Clear(StyleExp);
        Clear(HideValues);
        if Rec."Entry Type" = Rec."Entry Type"::Category then begin
            StyleExp := 'Strong';
            HideValues := true;
        end;
    end;

    var
        StyleExp: Text;
        HideValues: Boolean;
}