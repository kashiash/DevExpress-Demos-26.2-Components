Imports System
Imports System.Threading

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Editors_ListBox
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If ListBoxCallbacks.IsCallback Then
                Thread.Sleep(500)
            End If
        End Sub
    End Class
End Namespace
