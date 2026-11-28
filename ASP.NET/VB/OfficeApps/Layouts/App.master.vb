Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web

Namespace DevExpress.Web.Demos
    Partial Public Class Layout_App
        Inherits System.Web.UI.MasterPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RootTitle.Text = Utils.DemoTitle
        End Sub

        Public Function GetMobileSearchBox() As ASPxButtonEdit
            Return MobileSearchBox
        End Function

        Public Function GetSearchBox() As ASPxButtonEdit
            Return SearchBox
        End Function

        Public Function GetLeftPanel() As ASPxPanel
            Return AppLeftPanel
        End Function

        Public Function GetRightPanel() As ASPxPanel
            Return AppRightPanel
        End Function

        Public Function GetBottomPanel() As ASPxPanel
            Return AppBottomPanel
        End Function

        Public Function GetLoadingContainer() As LoadingContainer
            Return LoadingContainer
        End Function
    End Class
End Namespace
