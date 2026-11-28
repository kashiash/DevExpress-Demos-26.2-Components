Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Editors_Overview
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            MultiView.ActiveViewIndex = If(Request.QueryString("ShowLogin") = "true", 1, 0)
        End Sub
    End Class
End Namespace
