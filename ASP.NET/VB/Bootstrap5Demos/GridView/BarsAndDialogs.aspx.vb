Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GridView_BarsAndDialogs
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                GridViewCustomToolbar.DataBind()
                GridViewCustomToolbar.ExpandRow(1)
                GridViewContextMenu.DataBind()
                GridViewContextMenu.ExpandRow(1)
            End If
        End Sub
    End Class
End Namespace
