Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ObjectContainer_ClientSide
        Inherits Page

        Protected Sub Page_Load()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(660)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 280, .RightBlockWidth = 300, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
    End Class
End Namespace
