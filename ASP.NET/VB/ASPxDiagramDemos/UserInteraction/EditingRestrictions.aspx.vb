Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class UserInteraction_EditingRestrictions
        Inherits System.Web.UI.Page

        Private lastInsertedId As Object = Nothing

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub

        Protected Sub DevelopmentDataSource_Inserted(ByVal sender As Object, ByVal e As Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs)
            If TypeOf e.Entity Is DevelopmentOrgItem Then
                lastInsertedId = CType(e.Entity, DevelopmentOrgItem).Id
            End If
        End Sub

        Protected Sub Diagram_NodeInserted(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs)
            e.KeyValue = lastInsertedId
        End Sub
    End Class
End Namespace
