Imports System
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class FeaturedShapes_Images
        Inherits System.Web.UI.Page

        Private lastInsertedId As Object = Nothing

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        End Sub
        Protected Sub OrgItemDataSource_Inserted(ByVal sender As Object, ByVal e As Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs)
            If TypeOf e.Entity Is OrgItemBase Then
                lastInsertedId = CType(e.Entity, OrgItemBase).ID
            End If
        End Sub

        Protected Sub ASPxDiagram1_ItemInserted(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs)
            e.KeyValue = lastInsertedId
        End Sub
    End Class
End Namespace
