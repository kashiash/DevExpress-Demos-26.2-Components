Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ListEditors_CheckBoxList
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(530)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            checkBoxList.RepeatLayout = DirectCast(System.Enum.Parse(GetType(RepeatLayout), cmbRepeatLayout.Text), RepeatLayout)
            checkBoxList.RepeatDirection = DirectCast(System.Enum.Parse(GetType(RepeatDirection), cmbDirection.Text), RepeatDirection)
            checkBoxList.RepeatColumns = CInt((spnColumnCount.Number))
        End Sub
    End Class
End Namespace
