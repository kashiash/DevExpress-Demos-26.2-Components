Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class TreeView_ClientSideEvents
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            treeView.ExpandAll()
        End Sub
    End Class
End Namespace
