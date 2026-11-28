Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Ellipsis
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            CardView.SettingsBehavior.AllowEllipsisInText = EnableEllipsisCheckBox.Checked
            DemoHelper.Instance.ControlAreaMinWidth = Unit.Pixel(450)
            EnableEllipsisCheckBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
