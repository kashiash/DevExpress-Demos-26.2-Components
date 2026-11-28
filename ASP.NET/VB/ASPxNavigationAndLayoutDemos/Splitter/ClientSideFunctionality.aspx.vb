Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Splitter_ClientSideFunctionality
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 300, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200)
        End Sub
    End Class
End Namespace
