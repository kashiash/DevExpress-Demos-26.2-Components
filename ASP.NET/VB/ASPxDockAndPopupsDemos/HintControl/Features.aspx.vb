Imports System
Imports System.Collections.Generic
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class HintControl_Features
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(700)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            Dim hints() As ASPxHint = { hintBottom, hintLeft, hintRight, hintTop }

            For Each hint In hints
                hint.Animation = chAnimation.Checked
                hint.ShowCallout = chShowCallout.Checked
                hint.Title = If(chShowTitle.Checked, "Hint title", "")
                hint.AppearAfter = Integer.Parse(tbAppearAfter.Text)
                hint.DisappearAfter = Integer.Parse(tbDisappearAfter.Text)
                hint.TriggerAction = DirectCast(System.Enum.Parse(GetType(HintTriggerAction), ddlTrigger.SelectedItem.Value.ToString()), HintTriggerAction)
            Next hint
        End Sub
    End Class
End Namespace
