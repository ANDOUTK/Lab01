report 60002 Customer_Ledeger
{
    ApplicationArea = All;
    Caption = 'Customer_Ledeger';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'Customer_Ledeger.rdl';
    dataset
    {
        dataitem(CustLedgerEntry; "Cust. Ledger Entry")
        {
            DataItemTableView = sorting("Customer No.");
            column(CustomerNo; "Customer No.")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(CustomerName; "Customer Name")
            {
            }
            column(PostingDate; "Posting Date")
            {
            }
            column(AmountLCY; "Amount (LCY)")
            {
            }
            column(RemainingAmtLCY; "Remaining Amt. (LCY)")
            {
            }
            column(cominName; comin.Name)
            {

            }
            column(cominAddress; comin.Address)
            {

            }
            column(cominPicture; comin.Picture)
            {

            }
            column(SRNo; SerialNo) { }

            trigger OnPreDataItem()
            begin
                comin.get();
                comin.CalcFields(Picture);
                PrevCustomerNo := '';
                SerialNo := 0;
            end;

            trigger OnAfterGetRecord()
            begin
                // increment serial only when we encounter a new Customer No
                if "Customer No." <> PrevCustomerNo then
                    SerialNo += 1;
                // remember the current customer for next comparison
                PrevCustomerNo := "Customer No.";
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }


    var
        comin: Record "Company Information";
        PrevCustomerNo: Code[20];
        SerialNo: Integer;
}
