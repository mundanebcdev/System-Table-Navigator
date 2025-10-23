codeunit 88001 "Environment Warm Up"
{
    trigger OnRun()
    var
        AllObj: Record AllObj;
        RecRef: RecordRef;
        CryptographyMgt: Codeunit "Cryptography Management";
        HashAlgorithmType: Option MD5,SHA1,SHA256,SHA384,SHA512;
        TempText: Text;
        SessionId: Integer;
        i: Integer;
        ListOfTables: List of [Integer];
        TableNo: Integer;
        ListOfSeesions: List of [Integer];
        ActiveSession: Boolean;
        FinishedSessions: List of [Integer];
        Session: Integer;
    begin
        AllObj.SetRange("Object Type", AllObj."Object Type"::Table);
        AllObj.SetRange("Object ID", 1, 100000);
        AllObj.FindSet();
        repeat
            if TryOpen(AllObj) then begin
                // StartSession(SessionId, Codeunit::GenerateSessions, CompanyName, AllObj);
                RecRef.Open(AllObj."Object ID");
                if RecRef.ReadPermission then
                    if RecRef.FindSet(false) then
                        ListOfTables.Add(RecRef.Number);
                RecRef.Close();
            end;
        until AllObj.Next() = 0;

        for i := 0 to 10 do begin
            ListOfTables.Get(Random(ListOfTables.Count), TableNo);
            ListOfTables.Remove(TableNo);
            AllObj.Reset();
            AllObj.SetRange("Object Type", AllObj."Object Type"::Table);
            AllObj.SetRange("Object ID", TableNo);
            StartSession(SessionId, Codeunit::GenerateSessions, CompanyName, AllObj);
            ListOfSeesions.Add(SessionId);
        end;
        repeat
            Clear(ActiveSession);
            foreach Session in ListOfSeesions do
                if not IsSessionActive(Session) then
                    FinishedSessions.Add(Session);
            foreach Session in FinishedSessions do
                ListOfSeesions.Remove(Session);
            Sleep(1000);
        until ListOfSeesions.Count = 0;



    end;

    [TryFunction]
    local procedure TryOpen(var AllObj: Record AllObj)
    var
        RecRef: RecordRef;
    begin
        RecRef.Open(AllObj."Object ID");
        RecRef.Close();
    end;
}