Imports System
Imports System.Collections.Generic
Imports System.Web.UI
Imports DevExpress.Web

Namespace DevExpress.Web.Demos.Bootstrap
    ' TODO rename file
    Public MustInherit Class BasePage
        Inherits System.Web.UI.Page

        Public MustOverride ReadOnly Property PageName() As String
        Public MustOverride ReadOnly Property FilterBag() As FilterBag

        Public MustOverride Function GetFilterColumns() As IEnumerable(Of FilterControlColumn)
        Public MustOverride Sub OnFilterChanged()

        Public Overridable ReadOnly Property ContentHasScroll() As Boolean
            Get
                Return False
            End Get
        End Property
        Public Overridable ReadOnly Property ContentHasBorder() As Boolean
            Get
                Return True
            End Get
        End Property
        Public Overridable ReadOnly Property HasSearchPanel() As Boolean
            Get
                Return True
            End Get
        End Property

        Public Overridable Sub SaveEditFormChanges(ByVal args As String)
        End Sub
        Public Overridable Sub DeleteEntry(ByVal args As String)
        End Sub
        Public Overridable Sub PrepareToolbarItem(ByVal menuItem As DevExpress.Web.MenuItem)
        End Sub

        Public Function CanHighlightField(ByVal fieldName As String) As Boolean
            Return FilterBag.SearchFieldNames.Contains(fieldName)
        End Function
        Public Function HighlightSearchText(ByVal text As String) As String
            Return If((Not String.IsNullOrWhiteSpace(text)), DemoUtils.HighlightSearchText(text, FilterBag.SearchText), text)
        End Function
    End Class

    Public MustInherit Class MasterDetailPage
        Inherits BasePage

        Public MustOverride ReadOnly Property MasterUC() As MasterUserControl
        Public MustOverride ReadOnly Property DetailUC() As DetailUserControl

        Public ReadOnly Property SelectedItemID() As Long
            Get
                Return MasterUC.SelectedItemID
            End Get
        End Property
        Public Sub Update()
            MasterUC.Update() ' should force update detail
        End Sub
        Public Overridable Sub UpdateDetail()
            If DetailUC IsNot Nothing Then
                DetailUC.Update()
            End If
        End Sub
    End Class
    Public MustInherit Class MasterUserControl
        Inherits ViewUserControl

        Public Shadows ReadOnly Property OwnerPage() As MasterDetailPage
            Get
                Return TryCast(Page, MasterDetailPage)
            End Get
        End Property

        Protected Overridable Sub UpdateDetail()
            OwnerPage.UpdateDetail()
        End Sub
    End Class
    Public MustInherit Class DetailUserControl
        Inherits ViewUserControl

        Public Shadows ReadOnly Property OwnerPage() As MasterDetailPage
            Get
                Return TryCast(Page, MasterDetailPage)
            End Get
        End Property
        Public Overrides Property SelectedItemID() As Long
            Get
                Return OwnerPage.SelectedItemID
            End Get
            Set(ByVal value As Long)
            End Set
        End Property
    End Class

    Public MustInherit Class ViewUserControl
        Inherits UserControl

        Public MustOverride Sub Update()

        Public ReadOnly Property OwnerPage() As BasePage
            Get
                Return TryCast(Page, BasePage)
            End Get
        End Property
        Public Overridable Property SelectedItemID() As Long
        Protected ReadOnly Property Filter() As FilterBag
            Get
                Return If(OwnerPage IsNot Nothing, OwnerPage.FilterBag, Nothing)
            End Get
        End Property
    End Class

    Public MustInherit Class EditFormUserControl
        Inherits UserControl

        Public MustOverride Function SaveChanges(ByVal args As String) As Long
    End Class
End Namespace
