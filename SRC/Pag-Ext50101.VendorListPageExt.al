pageextension 60101 "VendorList.PageExt" extends "VendorRatingList.Page"
{
    layout
    {
        addlast(General)
        {
            field("Vendor Rating"; Rec."Vendor Rating")
            {
                ToolTip = 'The rating of the vendor.';
                ApplicationArea = All;
            }
        }
    }
}
