codeunit 88002 GenerateSessions
{
    TableNo = AllObj;
    trigger OnRun()
    var
        CryptographyMgt: Codeunit "Cryptography Management";
        HashAlgorithmType: Option MD5,SHA1,SHA256,SHA384,SHA512;
        TempText: Text;
        RecRef: RecordRef;
        i: Integer;
    begin
        RecRef.Open(Rec."Object ID");
        if RecRef.ReadPermission then
            if RecRef.FindSet(false) then
                repeat
                    TempText := CryptographyMgt.GenerateHashAsBase64String(Format(RecRef), HashAlgorithmType::SHA512);
                    i += 1;
                    if i = 100 then
                        exit;
                until RecRef.Next() = 0;
        RecRef.Close();
    end;

}