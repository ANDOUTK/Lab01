tableextension 50100 "Vendor.TableExt.al" extends VendorRating
{
    fields
    {
        field(50100; "Vendor Rating"; Code[10])
        {
            Caption = 'Vendor Rating';
            DataClassification = CustomerContent;
            TableRelation = VendorRating; //Why Have We defined This in Extension if we are extending the same table
        }
    }
}
