Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class _Default
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        End Sub

        Protected Function GetProductUrl(ByVal key As String) As String
            Return ResolveClientUrl(BootstrapUtils.GenerateDemoPageUrl(BootstrapDemosModel.Instance.FindGroup(key)))
        End Function
    End Class
End Namespace
