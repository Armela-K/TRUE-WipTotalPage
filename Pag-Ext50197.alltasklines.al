pageextension 50197 alltasklines extends "Job List"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
        addafter("Co&mments")
        {
            action("All Project Task Lines")
            {
                ApplicationArea = all;
                RunObject = page 1002;

            }
        }
    }

    var
        myInt: Integer;
}