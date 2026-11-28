Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Adaptivity_AdaptiveLayoutWithFormLayoutPage
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                CType(ASPxGridView1.Columns("CategoryID"), GridViewDataColumn).GroupBy()
                ASPxGridView1.ExpandRow(0)
            End If
        End Sub
    End Class
End Namespace
