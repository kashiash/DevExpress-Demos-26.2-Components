Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_FilterRow
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid)

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1400)
            filterRowModeCombo.Theme = DemoHelper.Instance.Theme
            chkFilterRowMenu.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub Grid_Load(ByVal sender As Object, ByVal e As EventArgs)
            Grid.Settings.ShowFilterRowMenu = chkFilterRowMenu.Checked
            Grid.SettingsBehavior.FilterRowMode = DirectCast(System.Enum.Parse(GetType(GridViewFilterRowMode), filterRowModeCombo.Text, True), GridViewFilterRowMode)
        End Sub
    End Class
End Namespace
