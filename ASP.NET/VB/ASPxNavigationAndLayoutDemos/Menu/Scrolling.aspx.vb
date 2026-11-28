Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Menu_Scrolling
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ' Store in Session for use in ScrollingPage.aspx
            Session("DXEnableScrolling") = enableScrolling.Checked

            enableScrolling.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
