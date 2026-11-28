Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Shaping_Sorting
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ASPxButton1.Theme = DemoHelper.Instance.Theme
            ASPxButton2.Theme = DemoHelper.Instance.Theme
            ASPxButton3.Theme = DemoHelper.Instance.Theme
            ASPxLabel1.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
