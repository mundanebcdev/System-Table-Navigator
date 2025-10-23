codeunit 88000 SystemTablesInstall
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    begin
        // Table is now temporary - no initialization needed on install
        // Data is populated on-demand when page opens
    end;
}