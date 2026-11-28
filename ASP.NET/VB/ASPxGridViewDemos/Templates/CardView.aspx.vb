Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Templates_CardView
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)
            chkShowHeaders.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub chkShowHeaders_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            grid.Settings.ShowColumnHeaders = chkShowHeaders.Checked
        End Sub
    End Class
End Namespace
