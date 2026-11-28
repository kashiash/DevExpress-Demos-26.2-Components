Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ListEditors_RadioButtonList
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(600)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            radioButtonList.RepeatLayout = DirectCast(System.Enum.Parse(GetType(RepeatLayout), cmbRepeatLayout.Text), RepeatLayout)
            radioButtonList.RepeatDirection = DirectCast(System.Enum.Parse(GetType(RepeatDirection), cmbDirection.Text), RepeatDirection)
            radioButtonList.RepeatColumns = CInt((spnColumnCount.Number))
        End Sub
    End Class
End Namespace
