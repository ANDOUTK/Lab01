permissionset 50100 "VendorRating.permiss"
{
    Assignable = true;
    Caption = 'VendorRating.permissionset', MaxLength = 30;
    Permissions =
        table VendorRating = X,
        tabledata VendorRating = RMID,
        page "VendorRatingList.Page" = X,
        page "VendorRating Card" = X;
}
