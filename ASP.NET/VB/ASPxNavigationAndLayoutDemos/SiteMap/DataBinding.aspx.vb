Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports System.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class SiteMap_DataBinding
        Inherits Page

        Private ReadOnly Property CurrentSiteMapProvider() As String
            Get
                Return SiteMapProviderComboBox.SelectedItem.Value.ToString()
            End Get
        End Property

        Private ReadOnly Property CurrentStartingNodeUrl() As String
            Get
                Return StartingNodeUrlComboBox.SelectedItem.Value.ToString()
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If (Not IsPostBack) OrElse SiteMapDataSource.SiteMapProvider <> CurrentSiteMapProvider Then
                SiteMapDataSource.SiteMapProvider = CurrentSiteMapProvider
                StartingNodeUrlComboBox.Items.Clear()
                StartingNodeUrlComboBox.Items.Add(New ListEditItem(" ", ""))
                StartingNodeUrlComboBox.SelectedIndex = 0
                For Each node As SiteMapNode In SiteMapDataSource.Provider.RootNode.ChildNodes
                    StartingNodeUrlComboBox.Items.Add(New ListEditItem(node.Title, node.Url))
                Next node
            End If
            SiteMapDataSource.StartingNodeUrl = CurrentStartingNodeUrl
            SiteMapDataSource.ShowStartingNode = ShowStartingNodeCheckBox.Checked
            ShowStartingNodeCheckBox.Theme = DemoHelper.Instance.Theme
            StartingNodeUrlComboBox.Theme = DemoHelper.Instance.Theme
            SiteMapProviderComboBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
