Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class ImageSlider_NavigationBarMode
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ImageSlider.SettingsNavigationBar.VisibleItemsCount = Convert.ToInt32(ddlItemCount.Value)
            ddlItemCount.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
