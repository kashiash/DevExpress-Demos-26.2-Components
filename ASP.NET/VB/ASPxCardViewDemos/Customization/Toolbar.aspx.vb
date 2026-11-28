Imports System
Imports System.IO
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Data
Imports DevExpress.Utils
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Customization_Toolbar
        Inherits Page

        Private Const ViewKey As String = "473BF1D7-F1C1-49F5-80E9-B9CA40EF4D09"
        Protected Property IsCardView() As Boolean
            Get
                If Session(ViewKey) Is Nothing Then
                    Session(ViewKey) = True
                End If
                Return DirectCast(Session(ViewKey), Boolean)
            End Get
            Set(ByVal value As Boolean)
                Session(ViewKey) = value
            End Set
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If IsCardView Then
                SetCardView()
            Else
                SetListView()
            End If

            If Not ShopList.IsCallback Then
                SetShopListSorting()
            End If
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1100)
        End Sub

        Protected Sub ShopList_CustomCallback(ByVal sender As Object, ByVal e As ASPxCardViewCustomCallbackEventArgs)
            SetShopListSorting(e.Parameters)
        End Sub
        Private Sub SetShopListSorting(Optional ByVal sortingParameter As String = Nothing)
            ShopList.ClearSort()
            Select Case sortingParameter
                Case "Discount"
                    ShopList.SortBy(ShopList.Columns("Discount"), ColumnSortOrder.Descending)
                Case "AscPrice"
                    ShopList.SortBy(ShopList.Columns("Price"), ColumnSortOrder.Ascending)
                Case "DescPrice"
                    ShopList.SortBy(ShopList.Columns("Price"), ColumnSortOrder.Descending)
                Case Else
                    ShopList.SortBy(ShopList.Columns("MaxFrequency"), ColumnSortOrder.Descending)
                    ShopList.SortBy(ShopList.Columns("MinFrequency"), ColumnSortOrder.Ascending)
                    ShopList.SortBy(ShopList.Columns("Discount"), ColumnSortOrder.Descending)
            End Select
        End Sub

        Protected Sub ShopList_ToolbarItemClick(ByVal source As Object, ByVal e As DevExpress.Web.ASPxGridToolbarItemClickEventArgs)
            Select Case e.Item.Name
                Case "ListView"
                    SetListView()
                    IsCardView = False
                    e.Handled = True
                Case "CardView"
                    SetCardView()
                    IsCardView = True
                    e.Handled = True
                Case Else
            End Select
        End Sub

        Private Sub SetListView()
            SetToolbarViewItemsChecked(True)
            ShopList.SettingsPager.SettingsTableLayout.ColumnCount = 1
            ShopList.CardLayoutProperties.ColCount = 3
            FindLayoutGroup("Specifications").Visible = True
            FindLayoutGroup("Common").ShowCaption = DefaultBoolean.True
            FindLayoutGroup("Common").GroupBoxDecoration = GroupBoxDecoration.HeadingLine
        End Sub
        Private Sub SetCardView()
            SetToolbarViewItemsChecked(False)
            ShopList.SettingsPager.SettingsTableLayout.ColumnCount = 3
            ShopList.CardLayoutProperties.ColCount = 1
            FindLayoutGroup("Specifications").Visible = False
            FindLayoutGroup("Common").ShowCaption = DefaultBoolean.False
            FindLayoutGroup("Common").GroupBoxDecoration = GroupBoxDecoration.None
        End Sub
        Private Function FindLayoutGroup(ByVal name As String) As CardViewLayoutGroup
            Return CType(ShopList.CardLayoutProperties.FindItemOrGroupByName(name), CardViewLayoutGroup)
        End Function
        Private Sub SetToolbarViewItemsChecked(ByVal isListView As Boolean)
            GetMenuItemByName("ListView").Checked = isListView
            GetMenuItemByName("CardView").Checked = Not isListView
        End Sub
        Private Function GetMenuItemByName(ByVal name As String) As DevExpress.Web.MenuItem
            Return CType(ShopList.Toolbars(0), CardViewToolbar).Items.Find(Function(i) i.Name = name)
        End Function
    End Class
End Namespace
