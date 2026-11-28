Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class API_ClientSideEvents
        Inherits System.Web.UI.Page

        Private lastInsertedId As Object = Nothing
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)

        End Sub

        Protected Sub FlowNodeDataSource_Inserted(ByVal sender As Object, ByVal e As Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs)
            If TypeOf e.Entity Is FlowEntity Then
                lastInsertedId = CType(e.Entity, FlowEntity).ID
            End If
        End Sub

        Protected Sub ASPxDiagram1_ItemInserted(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs)
            e.KeyValue = lastInsertedId
        End Sub
    End Class
End Namespace
