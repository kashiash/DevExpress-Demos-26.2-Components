Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PopupControl_HeaderButtons
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(500)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 250, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
            If IsPostBack Then
                Popup.ShowPinButton = cbShowPinButton.Checked
                Popup.ShowRefreshButton = cbShowRefreshButton.Checked
                Popup.ShowCollapseButton = cbShowCollapseButton.Checked
                Popup.ShowMaximizeButton = cbShowMaximizeButton.Checked
                Popup.ShowCloseButton = cbShowCloseButton.Checked
            End If
        End Sub
    End Class
End Namespace
