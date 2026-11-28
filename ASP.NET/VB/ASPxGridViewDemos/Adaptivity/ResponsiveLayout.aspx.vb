Imports System
Imports System.Web.UI


Namespace DevExpress.Web.Demos
    Partial Public Class Adaptivity_ResponsiveLayout
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            TryCast(Master, DeviceViewer).Url = "~/Adaptivity/ResponsiveLayoutPage.aspx"
        End Sub
    End Class
End Namespace
