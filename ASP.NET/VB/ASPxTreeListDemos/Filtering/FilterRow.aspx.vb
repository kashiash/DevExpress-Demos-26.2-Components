Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_FilterRow
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            TreeList.Settings.ShowFilterRowMenu = chkFilterRowMenu.Checked
            TreeList.SettingsBehavior.FilterRowMode = DirectCast(System.Enum.Parse(GetType(GridViewFilterRowMode), filterRowModeCombo.Text, True), GridViewFilterRowMode)
            filterRowModeCombo.Theme = DemoHelper.Instance.Theme
            chkFilterRowMenu.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
