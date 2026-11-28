Imports System
Imports System.Web.UI
Imports DevExpress.Data
Imports DevExpress.Web.ASPxTreeList

Namespace DevExpress.Web.Demos
    Partial Public Class Customization_Toolbar
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                NewsGroupDataProvider.Restore()
                TreeList.DataBind()
                TreeList.ExpandToLevel(3)
                RefreshToolbarButtonVisibility()
            End If
        End Sub

        Protected Sub TreeList_BeforeGetCallbackResult(ByVal sender As Object, ByVal e As EventArgs)
            RefreshToolbarButtonVisibility()
        End Sub

        Private Sub RefreshToolbarButtonVisibility()
            Dim displayUpdateCancelButtons As Boolean = TreeList.EditingNodeKey IsNot Nothing OrElse TreeList.IsNewNodeEditing
            For Each item As TreeListToolbarItem In TreeList.Toolbars(0).Items
                If item.Template IsNot Nothing Then
                    Continue For
                End If
                item.Visible = Not(displayUpdateCancelButtons Xor (item.Command = TreeListToolbarCommand.Update OrElse item.Command = TreeListToolbarCommand.Cancel))
            Next item
        End Sub

        Protected Sub TreeList_NodeInserting(ByVal sender As Object, ByVal e As DevExpress.Web.Data.ASPxDataInsertingEventArgs)
            e.NewValues("From") = "DevExpress demo"
            e.NewValues("DateCreated") = Date.Now
        End Sub
    End Class
End Namespace
