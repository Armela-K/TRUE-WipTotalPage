tableextension 50150 JobWipFields extends "Job WIP Total"
{
    fields
    {
        field(50100; "Hours Quoted Flow"; Decimal)
        {
            Caption = 'Hours Quoted Flow';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("Job Planning Line".Quantity WHERE("Job No." = FIELD("Job No."),
                                                                  // "Job Task No." = FIELD("Job Task No."),
                                                                  //     "Job Task No." = FIELD(FILTER(Totaling)),
                                                                  "Line Type" = CONST(Budget), Type = CONST(Resource),
                                                                  "CCS Cost Category Group" = const(Labor)));
        }


        field(50001; "Hours to Date Flow"; Decimal)
        {
            Caption = 'Hours to Date Flow';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("Job Ledger Entry".Quantity WHERE("Job No." = FIELD("Job No."),
            //  "Job Task No." = FIELD("Job Task No."),
            //    "Job Task No." = FIELD(FILTER(Totaling)),
            "Posting Date" = field("Date FIlter"),
            Type = CONST(Resource), "Entry Type" = CONST(Usage),
            "CCS Cost Category Group" = const(Labor), "No." = filter('<>EXT LABOR')));
        }

        field(50102; "Hours Quoted"; Decimal)
        {
            Caption = 'Hours Quoted';

            Editable = false;
            DataClassification = CustomerContent;
        }


        field(50003; "Hours to Date"; Decimal)
        {
            Caption = 'Hours to Date';
            DataClassification = CustomerContent;
            Editable = false;

        }
        field(50004; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }

    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}