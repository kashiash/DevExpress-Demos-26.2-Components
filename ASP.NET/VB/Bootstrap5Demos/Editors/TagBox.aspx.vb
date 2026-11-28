Imports System
Imports System.Threading

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Editors_TagBox
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If TagBoxCallbacks.IsCallback Then
                Thread.Sleep(500)
            End If
        End Sub
    End Class
End Namespace
