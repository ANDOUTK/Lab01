page 50102 "VendorRatingList.Page"
{
    ApplicationArea = All;
    Caption = 'VendorRatingList.Page.al';
    PageType = List;
    SourceTable = VendorRating;
    UsageCategory = Lists;
    CardPageId = "VendorRating Card"; //by Specifying this ate we linking List page to card page?

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Rating Code field.';
                }
                field("Description"; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                }
            }
        }
    }
}
