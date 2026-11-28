Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Docking_LayoutManagement
        Inherits Page

        Private Const LayoutSessionName As String = "1e38ba85-292e-494e-8f3e-5c8654a9dfef"

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            btnEditLayout.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub btnEditLayout_Click(ByVal sender As Object, ByVal e As EventArgs)
            Response.Redirect("~/Docking/LayoutManagement/EditLayout.aspx", True)
        End Sub

        Protected Sub dockManager_ClientLayout(ByVal sender As Object, ByVal e As ASPxClientLayoutArgs)
            If e.LayoutMode = ClientLayoutMode.Loading Then
                e.LayoutData = TryCast(Session(LayoutSessionName), String)
            End If
        End Sub
    End Class
End Namespace
