Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Modules_CustomDictionary
        Inherits Page

        Protected Sub Page_PreInit(ByVal sender As Object, ByVal e As EventArgs)
            checkButton.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
