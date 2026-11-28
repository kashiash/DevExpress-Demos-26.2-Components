Imports System
Imports System.Threading

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GridView_MasterDetail
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                MasterGridView.DataBind()
                MasterGridView.DetailRows.ExpandRow(0)
            End If
        End Sub
    End Class
End Namespace
