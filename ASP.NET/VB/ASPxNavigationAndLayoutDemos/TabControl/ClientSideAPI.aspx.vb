Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class TabControl_ClientSideAPI
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(600)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 200, .RightBlockWidth = 500, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
            cbTabs.Items.Clear()
            For Each tabPage As TabPage In PageControl.TabPages
                cbTabs.Items.Add(New ListEditItem(tabPage.Text, tabPage.Name))
            Next tabPage
            btnApply.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
