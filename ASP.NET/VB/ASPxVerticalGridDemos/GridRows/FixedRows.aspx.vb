Imports System
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_FixedRows
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1048)
            chbEnableFixedRows.Theme = DemoHelper.Instance.Theme
            chbEnableVerticalScrolling.Theme = DemoHelper.Instance.Theme

            VerticalGrid.Settings.VerticalScrollBarMode = If(chbEnableVerticalScrolling.Checked, ScrollBarMode.Visible, ScrollBarMode.Hidden)
            VerticalGrid.Settings.RecordWidth = If(Utils.IsLargeTheme, 200, 185)

            Dim rowsToFix() As String = { "PhotoUrl", "Brand", "Model" }
            For Each row In rowsToFix
                VerticalGrid.Rows(row).Fixed = chbEnableFixedRows.Checked
            Next row

            Dim headphones = DevExpress.Web.Demos.HeadphonesDataProvider.SelectHeadphones().Take(4)
            VerticalGrid.DataSource = headphones
            VerticalGrid.DataBind()
        End Sub
    End Class
End Namespace
