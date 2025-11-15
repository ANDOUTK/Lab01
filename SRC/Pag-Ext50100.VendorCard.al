pageextension 50600 VendorCard extends "VendorRating Card"
{
    layout
    {
        addlast(General)
        {
            field("Vendor Rating"; Rec."Vendor Rating")
            {
                ToolTip = 'The rating of the vendor';
                ApplicationArea = All;
            }
        }
    }
}
