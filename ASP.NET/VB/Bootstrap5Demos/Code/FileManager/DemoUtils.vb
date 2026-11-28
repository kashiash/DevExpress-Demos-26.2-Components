Imports System
Imports DevExpress.Web
Imports DevExpress.Web.Bootstrap
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Public Class FileManagerDemoUtils
        Public Shared Sub AttachDefaultEventHandlers(ByVal fileManager As BootstrapFileManager)
            AddHandler fileManager.ItemCopying, Sub(sender, e) ValidateSiteEdit(e)
            AddHandler fileManager.ItemDeleting, Sub(sender, e) ValidateSiteEdit(e)
            AddHandler fileManager.ItemMoving, Sub(sender, e) ValidateSiteEdit(e)
            AddHandler fileManager.ItemRenaming, Sub(sender, e) ValidateSiteEdit(e)
            AddHandler fileManager.FolderCreating, Sub(sender, e) ValidateSiteEdit(e)
            AddHandler fileManager.FileUploading, Sub(sender, e) ValidateSiteEdit(e)
        End Sub

        Private Shared Sub ValidateSiteEdit(ByVal e As FileManagerActionEventArgsBase)
            e.Cancel = Utils.IsSiteMode
            e.ErrorText = DemoUtils.ReadOnlyMessage
        End Sub
    End Class
End Namespace
