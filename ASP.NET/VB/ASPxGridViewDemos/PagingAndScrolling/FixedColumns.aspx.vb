Imports System
Imports System.Drawing
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_FixedColumns
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(770)
            Grid.Styles.FixedColumn.BackColor = If(ASPxWebControl.GlobalTheme <> "Office365Dark", Color.LightYellow, Color.DarkGray)
        End Sub
    End Class
End Namespace
