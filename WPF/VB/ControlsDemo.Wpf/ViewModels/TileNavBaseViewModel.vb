Imports System
Imports System.Collections.Generic
Imports System.Collections.ObjectModel
Imports System.Windows.Input
Imports System.Windows.Media
Imports CommonDemo.Helpers
Imports DevExpress.Data.Utils
Imports DevExpress.IconLibrary
Imports DevExpress.Mvvm
Imports DevExpress.Mvvm.Native
Imports DevExpress.Mvvm.POCO
Imports DevExpress.Mvvm.UI
Imports DevExpress.Xpf.Navigation.Internal

Namespace ControlsDemo

    Public Class TileNavViewLocator
        Inherits ViewLocator

        Public Sub New()
            MyBase.New(GetType(TileNavViewLocator).Assembly)
        End Sub
    End Class

    Public Class TileNavBaseViewModel
        Inherits ViewModelBase

        Private _BackCommand As ICommand, _ViewUnloadedCommand As ICommand

        Private _Actions As ObservableCollection(Of TileNavBaseItemViewModel)

        Private _Categories As ObservableCollection(Of TileNavBaseItemViewModel)

        Private Selected As TileNavBaseItemViewModel

        Public Sub New()
            Call Messenger.Default.Register(Of NavigationMessage)(Me, New Action(Of NavigationMessage)(AddressOf OnNavigationMessage))
            _Categories = New ObservableCollection(Of TileNavBaseItemViewModel)(TileNavBaseViewModelDataProvider.CreateCategories())
            _Actions = New ObservableCollection(Of TileNavBaseItemViewModel)(TileNavBaseViewModelDataProvider.CreateActions())
            BackCommand = DelegateCommandFactory.Create(New Action(AddressOf OnBackCommand), New Func(Of Boolean)(AddressOf CanBackCommand))
            ViewUnloadedCommand = New DelegateCommand(AddressOf OnViewUnloaded)
        End Sub

        Public ReadOnly Property Actions As ObservableCollection(Of TileNavBaseItemViewModel)
            Get
                Return _Actions
            End Get
        End Property

        Public Property BackCommand As ICommand
            Get
                Return _BackCommand
            End Get

            Private Set(ByVal value As ICommand)
                _BackCommand = value
            End Set
        End Property

        Public ReadOnly Property Categories As ObservableCollection(Of TileNavBaseItemViewModel)
            Get
                Return _Categories
            End Get
        End Property

        Public Property ViewUnloadedCommand As ICommand
            Get
                Return _ViewUnloadedCommand
            End Get

            Private Set(ByVal value As ICommand)
                _ViewUnloadedCommand = value
            End Set
        End Property

        Private ReadOnly Property NavigationService As INavigationService
            Get
                Return ServiceContainer.GetService(Of INavigationService)()
            End Get
        End Property

        Protected Overridable Sub OnNavigationMessage(ByVal message As NavigationMessage)
            Select Case message.MessageType
                Case NavigationMessageType.New
                    Dim vm As TileNavBaseItemViewModel = TryCast(message.Source, TileNavBaseItemViewModel)
                    If vm IsNot Nothing AndAlso vm.IsSelected Then
                        NavigationService.Navigate("TileNavDetailsView", vm)
                        If Selected IsNot Nothing Then Selected.IsSelected = False
                        Selected = vm
                    End If

                Case NavigationMessageType.Back
                    OnBackCommand()
            End Select
        End Sub

        Protected Overridable Sub OnViewUnloaded()
            Call Messenger.Default.Unregister(Of NavigationMessage)(Me, New Action(Of NavigationMessage)(AddressOf OnNavigationMessage))
        End Sub

        Private Function CanBackCommand() As Boolean
            Return NavigationService IsNot Nothing AndAlso NavigationService.CanGoBack
        End Function

        Private Sub OnBackCommand()
            If NavigationService.CanGoBack Then
                NavigationService.GoBack()
                If Selected IsNot Nothing Then Selected.IsSelected = False
                Selected = Nothing
            End If
        End Sub
    End Class

    Public Class TileNavBaseItemViewModel

        Private _BackCommand As ICommand, _Items As ObservableCollection(Of ControlsDemo.TileNavBaseItemViewModel)

        Protected Sub New()
            Items = New ObservableCollection(Of TileNavBaseItemViewModel)()
            BackCommand = DelegateCommandFactory.Create(New Action(AddressOf OnBackCommand))
            ShowNotificationCommand = DelegateCommandFactory.Create(New Action(Of String)(AddressOf OnShowNotificationCommand))
        End Sub

        Public Property BackCommand As ICommand
            Get
                Return _BackCommand
            End Get

            Private Set(ByVal value As ICommand)
                _BackCommand = value
            End Set
        End Property

        Public Overridable Property Color As Color

        Public Overridable Property ContentImage As ImageSource

        Public Overridable Property DisplayName As String

        Public Overridable Property Image As ImageSource

        Public Overridable Property IsSelected As Boolean

        Public Property Items As ObservableCollection(Of TileNavBaseItemViewModel)
            Get
                Return _Items
            End Get

            Private Set(ByVal value As ObservableCollection(Of TileNavBaseItemViewModel))
                _Items = value
            End Set
        End Property

        Public Overridable Property ShowNotificationCommand As ICommand

        Public Property Size As TileSize

        Public Shared Function Create() As TileNavBaseItemViewModel
            Return ViewModelSource.Create(Function() New TileNavBaseItemViewModel())
        End Function

        Private Sub OnBackCommand()
            Call Messenger.Default.Send(New NavigationMessage(NavigationMessageType.Back))
        End Sub

        Protected Sub OnIsSelectedChanged()
            If IsSelected Then Call Messenger.Default.Send(New NavigationMessage(Me))
        End Sub

        Private Sub OnShowNotificationCommand(ByVal message As String)
            Call Messenger.Default.Send(New NotificationMessage(DisplayName & " clicked"))
        End Sub
    End Class

    Friend Module TileNavBaseViewModelDataProvider

        Private Class TileIcon

            Private _Name As String, _Palette As IconPalette

            Public Sub New(ByVal name As String, ByVal Optional palette As IconPalette = IconPalette.Default)
                Me.Name = name
                Me.Palette = palette
            End Sub

            Public Property Name As String
                Get
                    Return _Name
                End Get

                Private Set(ByVal value As String)
                    _Name = value
                End Set
            End Property

            Public Property Palette As IconPalette
                Get
                    Return _Palette
                End Get

                Private Set(ByVal value As IconPalette)
                    _Palette = value
                End Set
            End Property
        End Class

        Private ContentImages As TileIcon() = New TileIcon() {New TileIcon("calculator"), New TileIcon("format_number_percent", IconPalette.Neutral), New TileIcon("search", IconPalette.Neutral), New TileIcon("arrow_trending_up"), New TileIcon("settings_gear", IconPalette.Neutral), New TileIcon("user"), New TileIcon("home", IconPalette.Neutral)}

        Private ItemImages As TileIcon() = New TileIcon() {New TileIcon("document_page_add"), New TileIcon("question_circle_green"), New TileIcon("settings_gear", IconPalette.Neutral), New TileIcon("clipboard_content", IconPalette.Neutral), New TileIcon("merge_field_insert"), New TileIcon("document_lock"), New TileIcon("text_replace"), New TileIcon("money"), New TileIcon("page_multiple_3", IconPalette.Neutral), New TileIcon("timeline_clock"), New TileIcon("comment_next"), New TileIcon("comment_new"), New TileIcon("folder_open"), New TileIcon("clipboard_content", IconPalette.Neutral), New TileIcon("folder_open_globe"), New TileIcon("page_multiple_3", IconPalette.Neutral), New TileIcon("formatting_rule_settings"), New TileIcon("mail"), New TileIcon("settings_gear", IconPalette.Neutral), New TileIcon("book_information"), New TileIcon("comment_previous"), New TileIcon("copy", IconPalette.Neutral), New TileIcon("datasource_add")}

        Private SubItemImages As TileIcon() = New TileIcon() {New TileIcon("add_circle"), New TileIcon("chart_bar_vertical_settings"), New TileIcon("chart_pie"), New TileIcon("paint_brush"), New TileIcon("split_horizontal"), New TileIcon("arrow_sync"), New TileIcon("arrow_counterclockwise"), New TileIcon("clipboard_paste"), New TileIcon("search_incremental"), New TileIcon("box_isometric"), New TileIcon("money"), New TileIcon("settings_gear_multiple"), New TileIcon("tree_list_print_tree_lines"), New TileIcon("save_page_new"), New TileIcon("color_background_blue"), New TileIcon("filter_funnel_yellow"), New TileIcon("image")}

        Private Colors As Color() = New Color() {CType(ColorConverter.ConvertFromString("#FFC3213F"), Color), CType(ColorConverter.ConvertFromString("#FFE65E20"), Color), CType(ColorConverter.ConvertFromString("#FFD4AF00"), Color), CType(ColorConverter.ConvertFromString("#FF6652A2"), Color), CType(ColorConverter.ConvertFromString("#FF54AF0E"), Color), CType(ColorConverter.ConvertFromString("#FF00ABDC"), Color), CType(ColorConverter.ConvertFromString("#FFDA8515"), Color)}

        Private random As NonCryptographicRandom = NonCryptographicRandom.System

        Private Function CreateItem(ByVal displayName As String, ByVal Images As TileIcon(), ByVal imageSize As IconSize) As TileNavBaseItemViewModel
            Dim vm As TileNavBaseItemViewModel = TileNavBaseItemViewModel.Create()
            vm.[Do](Sub(x)
                x.DisplayName = displayName
                x.Color = Colors(random.Next(Colors.Length))
                Dim image As TileIcon = Images(random.Next(Images.Length))
                x.Image = ImagesHelper.GetIcon(image.Name, image.Palette, imageSize)
                Dim contentImage As TileIcon = ContentImages(random.Next(ContentImages.Length))
                x.ContentImage = ImagesHelper.GetIcon(contentImage.Name, contentImage.Palette)
            End Sub)
            Return vm
        End Function

        Public Function CreateCategories() As IEnumerable(Of TileNavBaseItemViewModel)
            Dim categories = New List(Of TileNavBaseItemViewModel)()
            For i As Integer = 1 To 6 - 1
                Dim category As TileNavBaseItemViewModel = CreateItem(String.Format("Category {0}", i), ItemImages, IconSize.Default)
                For j As Integer = 1 To 5 - 1
                    Dim item As TileNavBaseItemViewModel = CreateItem(String.Format("Item {0}.{1}", i, j), ItemImages, IconSize.Default)
                    For k As Integer = 1 To 4 - 1
                        Dim subItem As TileNavBaseItemViewModel = CreateItem(String.Format("SubItem {0}.{1}.{2}", i, j, k), SubItemImages, IconSize.Size16)
                        item.Items.Add(subItem)
                    Next

                    category.Items.Add(item)
                Next

                categories.Add(category)
            Next

            Return categories
        End Function

        Public Function CreateActions() As IEnumerable(Of TileNavBaseItemViewModel)
            Dim actions = New List(Of TileNavBaseItemViewModel)()
            For i As Integer = 1 To 5 - 1
                Dim action As TileNavBaseItemViewModel = CreateItem(String.Format("Action {0}", i), ItemImages, IconSize.Default)
                If i < 3 Then action.Size = TileSize.Small
                actions.Add(action)
            Next

            Return actions
        End Function
    End Module

    Public Enum NavigationMessageType
        [New]
        Back
    End Enum

    Public NotInheritable Class NavigationMessage

        Private _Source As Object, _MessageType As NavigationMessageType

        Public Sub New(ByVal source As Object)
            Me.Source = source
        End Sub

        Public Sub New(ByVal messageType As NavigationMessageType, ByVal Optional source As Object = Nothing)
            Me.New(source)
            Me.MessageType = messageType
        End Sub

        Public Property Source As Object
            Get
                Return _Source
            End Get

            Private Set(ByVal value As Object)
                _Source = value
            End Set
        End Property

        Public Property MessageType As NavigationMessageType
            Get
                Return _MessageType
            End Get

            Private Set(ByVal value As NavigationMessageType)
                _MessageType = value
            End Set
        End Property
    End Class

    Public NotInheritable Class NotificationMessage

        Private _Source As String

        Public Sub New(ByVal source As String)
            Me.Source = source
        End Sub

        Public Property Source As String
            Get
                Return _Source
            End Get

            Private Set(ByVal value As String)
                _Source = value
            End Set
        End Property
    End Class
End Namespace
