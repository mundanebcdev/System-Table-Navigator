page 88107 "Page Control Field"
{
    ApplicationArea = All;
    Caption = 'Page Control Field';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Page Control Field";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(PageNo; Rec.PageNo)
                {
                    Caption = 'Page No.';
                    ToolTip = 'The ID of the page that contains this control field.';
                }
                field(ControlId; Rec.ControlId)
                {
                    Caption = 'Control ID';
                    ToolTip = 'The unique identifier of the control within the page.';
                }
                field(ControlName; Rec.ControlName)
                {
                    Caption = 'Control Name';
                    ToolTip = 'The name of the control as defined in the page AL code.';
                }
                field(TableNo; Rec.TableNo)
                {
                    Caption = 'Table No.';
                    ToolTip = 'The number of the table that this control field is bound to.';
                }
                field(FieldNo; Rec.FieldNo)
                {
                    Caption = 'Field No.';
                    ToolTip = 'The field number in the table that this control is bound to.';
                }
                field(Enabled; Rec.Enabled)
                {
                    Caption = 'Enabled';
                    ToolTip = 'The expression that determines whether this control is enabled.';
                }
                field(Editable; Rec.Editable)
                {
                    Caption = 'Editable';
                    ToolTip = 'The expression that determines whether this control is editable.';
                }
                field(Visible; Rec.Visible)
                {
                    Caption = 'Visible';
                    ToolTip = 'The expression that determines whether this control is visible.';
                }
                field(SourceExpression; Rec.SourceExpression)
                {
                    Caption = 'Source Expression';
                    ToolTip = 'The source expression that provides the data for this control.';
                }
                field(OptionString; Rec.OptionString)
                {
                    Caption = 'Option String';
                    ToolTip = 'The option string for controls bound to option fields.';
                }
                field(Sequence; Rec.Sequence)
                {
                    Caption = 'Sequence';
                    ToolTip = 'The sequence number indicating the order of this control on the page.';
                }
            }
        }
    }
}
