Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Xml
Imports DevExpress.Web
Imports DevExpress.Web.Bootstrap

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class SiteMaster
        Inherits System.Web.UI.MasterPage

        Private ReportNames As New Dictionary(Of String, String)()

        Protected ReadOnly Property BasePage() As BasePage
            Get
                Return TryCast(Page, BasePage)
            End Get
        End Property
        Protected ReadOnly Property FilterBag() As FilterBag
            Get
                Return BasePage.FilterBag
            End Get
        End Property

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            SetupPage()
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SearchBox.Visible = BasePage.HasSearchPanel
            LoadFilterNavBarItems()
            FillThemesMenu()
        End Sub

        Public Sub SetupPage()
            BasePage.Title = BasePage.PageName & " - DevAV Bootstrap Demo | ASP.NET Controls by DevExpress"
            ReadOnlyPopup.Visible = DemoUtils.IsSiteMode
        End Sub

        Protected Sub MainCallbackPanel_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            Dim args = DemoUtils.DeserializeCallbackArgs(e.Parameter)
            If args.Count = 0 Then
                Return
            End If
            If args(0) = "SaveEditForm" Then
                BasePage.SaveEditFormChanges(args(2))
            End If
            If args(0) = "DeleteEntry" Then
                BasePage.DeleteEntry(args(1))
            End If
            If args(0) = "FilterChanged" Then
                FilterBag.FilterControlExpression = args(1)
                MainCallbackPanel.JSProperties("cpSelectedFilterNavBarItemName") = FilterBag.GetActiveFilterName()
                BasePage.OnFilterChanged()
            End If
        End Sub

        Protected Sub FillThemesMenu()
            Dim currentTheme = DemoUtils.CurrentTheme
            Dim themesItem = MainMenu.Items.FindByName("Themes")
            For Each theme In ThemesModel.Current.Themes
                Dim item = themesItem.Items.Add(theme.Title, theme.Name)
                item.GroupName = "Themes"
                If theme.Name = currentTheme Then
                    item.Checked = True
                End If
            Next theme
        End Sub

        Protected Sub LoadFilterNavBarItems()
            Dim filterItems = FilterBag.GetFilterItems()
            Dim group = FilterNavBar.Groups.FindByName("Favorites")
            group.Items.Clear()
            For Each key In filterItems.Keys
                Dim fi = filterItems(key)
                Dim item = group.Items.Add(fi.Name, key)
                If FilterBag.GetIsActiveFilter(fi.Expression) Then
                    item.Selected = True
                End If
            Next key
            FilterNavBar.JSProperties("cpFilterExpressions") = filterItems.ToDictionary(Function(p) p.Key, Function(p) p.Value.Expression)
        End Sub

        Protected Sub EditMessagePopup_CustomJSProperties(ByVal sender As Object, ByVal e As CustomJSPropertiesEventArgs)
            e.Properties("cpEmployeeEditMessageTemplate") = EmployeeEditMessageTemplate
            e.Properties("cpEditMessageTemplate") = EditMessageTemplate
        End Sub

        Protected ReadOnly Property EmployeeEditMessageTemplate() As String
            Get
                Return "This sample web application does not allow you to <<Operation>> records into the database."
            End Get
        End Property
        Protected ReadOnly Property EditMessageTemplate() As String
            Get
                Return EmployeeEditMessageTemplate & " To see how DevExpress ASP.NET Controls can help you build amazing data entry forms, navigate to the Employees Module."
            End Get
        End Property

        Protected Sub HiddenField_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoUtils.RegisterStateHiddenField(HiddenField)
        End Sub

        Protected Sub ToolbarMenu_ItemDataBound(ByVal source As Object, ByVal e As MenuItemEventArgs)
            Dim item = e.Item
            Dim itemHierarchyData As IHierarchyData = DirectCast(item.DataItem, IHierarchyData)
            Dim element = CType(itemHierarchyData.Item, XmlElement)

            Dim attr = element.Attributes("BeginGroup")
            If attr IsNot Nothing Then
                e.Item.BeginGroup = attr.Value = "True"
            End If
            attr = element.Attributes("Checked")
            If attr IsNot Nothing Then
                e.Item.Checked = attr.Value = "True"
            End If
            attr = element.Attributes("DropDownMode")
            If attr IsNot Nothing Then
                e.Item.DropDownMode = attr.Value = "True"
            End If
            attr = element.Attributes("UrlDisabled")
            If attr IsNot Nothing Then
                e.Item.Image.UrlDisabled = attr.Value
            End If
            attr = element.Attributes("ReportName")
            If attr IsNot Nothing Then
                ReportNames(e.Item.Name) = attr.Value
            End If
            attr = element.Attributes("TextCssClass")
            If attr IsNot Nothing Then
                CType(e.Item, BootstrapToolbarItemBase).TextCssClass = attr.Value
            End If
            BasePage.PrepareToolbarItem(e.Item) 'TODO rename
        End Sub
        Protected Sub ToolbarMenu_CustomJSProperties(ByVal sender As Object, ByVal e As CustomJSPropertiesEventArgs)
            e.Properties("cpReportNames") = ReportNames
        End Sub
        Protected Sub ToolbarMenuDataSource_Init(ByVal sender As Object, ByVal e As EventArgs)
            ToolbarMenuDataSource.XPath = String.Format("Pages/{0}/Item", BasePage.PageName)
        End Sub
    End Class
End Namespace
