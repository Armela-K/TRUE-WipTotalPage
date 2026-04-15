

page 50038 "True Job WIP Totals"
{
    Caption = 'True Project WIP Totals';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Job WIP Total";
    ApplicationArea = all;
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = all;
                }
                field("Job No."; Rec."Job No.")
                {
                    ApplicationArea = all;
                }
                field(custname; job."Sell-to Customer Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Customer Name';
                }
                field("Job Task No."; Rec."Job Task No.")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the number of the project task that is associated with the project WIP total. The project task number is generally the final task in a group of tasks that is set to Total or the last project task line.';
                }
                field("WIP Method"; Rec."WIP Method")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the name of the work in process (WIP) calculation method that is associated with a project. The value in the field comes from the WIP method specified on the project card.';
                }
                field("WIP Posting Date"; Rec."WIP Posting Date")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the date when work in process (WIP) was last calculated and entered in the Project WIP Entries window.';
                }
                field("WIP Warnings"; Rec."WIP Warnings")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies if there are WIP warnings associated with a project for which you have calculated WIP.';
                }
                field("Schedule (Total Cost)"; Rec."Schedule (Total Cost)")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the total of the budgeted costs for the project.';
                }
                field("Schedule (Total Price)"; Rec."Schedule (Total Price)")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the total of the budgeted prices for the project.';
                }
                field("Usage (Total Cost)"; Rec."Usage (Total Cost)")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies project usage in relation to total cost up to the date of the last project WIP calculation.';
                }
                field("Usage (Total Price)"; Rec."Usage (Total Price)")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies project usage in relation to total price up to the date of the last project WIP calculation.';
                }
                field("Contract (Total Cost)"; Rec."Contract (Total Cost)")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the value of the billable in relation to total cost up to the date of the last project WIP calculation.';
                }
                field("Contract (Total Price)"; Rec."Contract (Total Price)")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the value of the billable in relation to the total price up to the date of the last project WIP calculation.';
                }
                field("Contract (Invoiced Price)"; Rec."Contract (Invoiced Price)")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the price amount that has been invoiced and posted in relation to the billable for the current WIP calculation.';
                }
                field("Contract (Invoiced Cost)"; Rec."Contract (Invoiced Cost)")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the cost amount that has been invoiced and posted in relation to the billable for the current WIP calculation.';
                }
                field("Calc. Recog. Sales Amount"; Rec."Calc. Recog. Sales Amount")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the calculated sum of recognized sales amounts in the current WIP calculation.';
                }
                field("Calc. Recog. Costs Amount"; Rec."Calc. Recog. Costs Amount")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the calculated sum of recognized costs amounts in the current WIP calculation.';
                }
                field("Cost Completion %"; Rec."Cost Completion %")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the cost completion percentage for project tasks that have been budgeted in the current WIP calculation.';
                }
                field("Invoiced %"; Rec."Invoiced %")
                {
                    ApplicationArea = Jobs;
                    ToolTip = 'Specifies the percentage of contracted project tasks that have been invoiced in the current WIP calculation.';
                }
                field("Hours to Date "; Rec."Hours to Date")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Hours Quoted"; Rec."Hours Quoted")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                //  field("Hours to Date Flow"; Rec."Hours to Date Flow")
                //  {
                //      ApplicationArea = all;
                //}

            }
        }
    }
    trigger OnOpenPage()
    begin
        rec.setrange("Posted to G/L", true);
    end;



    trigger OnAfterGetRecord()
    var
        jobtask: Record "Job Task";
        jobexcluded: Decimal;
    begin
        jobexcluded := 0;
        rec.setrange("Date Filter", 0D, rec."WIP Posting Date");
        clear(job);
        job.setrange("No.", rec."Job No.");
        if job.findset then;
        rec.CalcFields("Hours to Date Flow", "Hours Quoted Flow");
        clear(jobtask);
        jobtask.reset;
        jobtask.setrange("Job No.", rec."Job No.");
        jobtask.setrange("WIP-Total", jobtask."WIP-Total"::Excluded);
        if jobtask.findset then
            repeat
                jobtask.CalcFields("Hours Actual (Internal)", "Hours Quoted");
                jobexcluded += jobtask."Hours Quoted";
            until jobtask.next = 0;
        rec."Hours to Date" := rec."Hours to Date flow";//- jobtask."Hours Actual (Internal)";
        rec."Hours Quoted" := rec."hours Quoted flow" - jobexcluded;
        rec.modify;

    end;

    var
        myInt: Integer;
        job: Record Job;
}

