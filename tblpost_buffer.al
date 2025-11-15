table 70100 "Post Buffer"
{
    Caption = 'Post Buffer';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "User Id"; Code[20]) { Caption = 'User Id'; }
        field(2; "Post Id"; Code[20]) { Caption = 'Post Id'; }
        field(3; Title; Text[200]) { Caption = 'Title'; }
        field(4; Body; Text[250]) { Caption = 'Body'; }
    }

    keys
    {
        key(PK; "Post Id") { Clustered = true; }
    }
}