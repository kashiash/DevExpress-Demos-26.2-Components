Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class Common_RightToLeft
        Inherits Page

        Protected Function GetRatingValue(ByVal value As Object) As Decimal
            Return If(value IsNot Nothing, Decimal.Parse(DirectCast(value, String)), 0)
        End Function
        Protected Sub fileManager_FileUploading(ByVal sender As Object, ByVal e As FileManagerFileUploadEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub fileManager_ItemRenaming(ByVal sender As Object, ByVal e As FileManagerItemRenameEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub fileManager_ItemMoving(ByVal sender As Object, ByVal e As FileManagerItemMoveEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub fileManager_ItemDeleting(ByVal sender As Object, ByVal e As FileManagerItemDeleteEventArgs)
            ValidateSiteEdit(e)
        End Sub

        Protected Sub fileManager_FolderCreating(ByVal sender As Object, ByVal e As FileManagerFolderCreateEventArgs)
            ValidateSiteEdit(e)
        End Sub
        Private Sub ValidateSiteEdit(ByVal e As FileManagerActionEventArgsBase)
            e.Cancel = Utils.IsSiteMode
            e.ErrorText = Utils.GetReadOnlyMessageText()
        End Sub
    End Class
End Namespace
