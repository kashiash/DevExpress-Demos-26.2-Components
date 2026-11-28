Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Features_DataBinding
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                ClubMemberCard.ChangeMode(DetailsViewMode.Edit)
            End If
        End Sub

        Protected Sub OnDataBound(ByVal sender As Object, ByVal e As EventArgs)
            Dim detailsView As DetailsView = DirectCast(sender, DetailsView)
            If detailsView.Rows.Count = 0 Then
                detailsView.ChangeMode(DetailsViewMode.Insert)
            End If
        End Sub
    End Class
End Namespace
