pageextension 50289 JObWipFIelds extends "Job WIP Totals"
{

    layout
    {
        // Add changes to page layout here
        addbefore("Job Task No.")
        {
            field(custname; job."Sell-to Customer Name")
            {
                ApplicationArea = all;
                Editable = false;
                Caption = 'Customer Name';
            }
        }
        addlast(Group)
        {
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

        }
    }

    actions
    {
        // Add changes to page actions here
    }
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