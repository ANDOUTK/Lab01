page 50100 "VendorRating Card"
{
    PageType = Card;
    Caption = 'VendorRating Card';
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = VendorRating;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; rec.Code)
                {
                    ToolTip = 'Specifies the value of the Rating Code field.';

                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Rating Description field';
                }
            }
        }
    }


}