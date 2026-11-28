Imports System

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class FileManager_AccessControl
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerAccessPermissions)
            FileManagerDemoUtils.AttachDefaultEventHandlers(FileManagerRoles)
        End Sub
    End Class
End Namespace
