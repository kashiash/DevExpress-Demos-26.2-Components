Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Data_ClientSideEvents
        Inherits System.Web.UI.Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 600, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
    End Class
End Namespace
