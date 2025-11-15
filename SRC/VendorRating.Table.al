table 50100 "VendorRating"
{
    DataClassification = ToBeClassified;
    Caption = 'Vendor Rating';
    LookupPageId = "VendorRatingList.Page";//Why have we defined this
    fields
    {
        field(1; Code; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Rating Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Rating Description';
        }
    }

    keys
    {
        key(pk; Code)
        {
            Clustered = true;
        }
    }


}