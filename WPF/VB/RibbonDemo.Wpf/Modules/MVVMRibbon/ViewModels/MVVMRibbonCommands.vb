Imports System
Imports System.Collections.ObjectModel
Imports System.Windows
Imports System.Windows.Input
Imports System.Windows.Media
Imports DevExpress.Mvvm.DataAnnotations
Imports DevExpress.Mvvm.POCO
Imports DevExpress.Xpf.Core

Namespace RibbonDemo

    <DevExpress.Mvvm.DataAnnotations.POCOViewModelAttribute>
    Public Class PageGroupModel
        Implements System.Windows.Input.ICommand

        Public Sub New()
            Me.Commands = New System.Collections.ObjectModel.ObservableCollection(Of RibbonDemo.CommandModel)()
        End Sub

        Public Overridable Property Name As String

        Public Property Commands As ObservableCollection(Of RibbonDemo.CommandModel)

        Public Overridable Property Glyph As ImageSource

        Protected Friend Sub OnGlyphChanged()
            Me.Glyph.Freeze()
        End Sub

        Public Sub Clear()
            Me.Commands.Clear()
        End Sub

#Region "ICommand"
        Private b As Boolean = False

        Private Event _canExecuteChanged As System.EventHandler

        Private Function CanExecute(ByVal parameter As Object) As Boolean Implements Global.System.Windows.Input.ICommand.CanExecute
            If Me.b = True Then RaiseEvent _canExecuteChanged(Me, New System.EventArgs())
            Return True
        End Function

        Private Custom Event CanExecuteChanged As EventHandler Implements Global.System.Windows.Input.ICommand.CanExecuteChanged
            AddHandler(ByVal value As EventHandler)
                AddHandler _canExecuteChanged, value
            End AddHandler

            RemoveHandler(ByVal value As EventHandler)
                RemoveHandler _canExecuteChanged, value
            End RemoveHandler

            RaiseEvent(ByVal sender As System.Object, ByVal e As Global.System.EventArgs)
                RaiseEvent _canExecuteChanged(sender, e)
            End RaiseEvent
        End Event

        Private Sub Execute(ByVal parameter As Object) Implements Global.System.Windows.Input.ICommand.Execute
            Call System.Windows.MessageBox.Show(Me.Name & "'s command executed")
        End Sub
#End Region
    End Class

    <DevExpress.Mvvm.DataAnnotations.POCOViewModelAttribute>
    Public Class CommandModel
        Implements System.Windows.Input.ICommand

        Private action As System.Action

        Public Sub New()
            Me.New(Nothing)
        End Sub

        Public Sub New(ByVal action As System.Action)
            Me.action = If(action IsNot Nothing, action, New System.Action(AddressOf Me.ShowMessageBox))
            Me.Caption = ""
        End Sub

        Public Overridable Property Caption As String

        Public Overridable Property LargeGlyph As ImageSource

        Public Overridable Property SmallGlyph As ImageSource

        Public Sub ShowMessageBox()
            Call System.Windows.MessageBox.Show(System.[String].Format("Command ""{0}"" executed", Me.Caption))
        End Sub

        Protected Friend Sub OnSmallGlyphChanged()
            Me.OnGlyphChanged(Me.SmallGlyph)
        End Sub

        Protected Friend Sub OnLargeGlyphChanged()
            Me.OnGlyphChanged(Me.LargeGlyph)
        End Sub

        Protected Friend Sub OnGlyphChanged(ByVal e As System.Windows.Media.ImageSource)
            e.Freeze()
        End Sub

#Region "ICommand"
        Private Custom Event CanExecuteChanged As EventHandler Implements Global.System.Windows.Input.ICommand.CanExecuteChanged
            AddHandler(ByVal value As EventHandler)
                AddHandler _canExecuteChanged, value
            End AddHandler

            RemoveHandler(ByVal value As EventHandler)
                RemoveHandler _canExecuteChanged, value
            End RemoveHandler

            RaiseEvent(ByVal sender As System.Object, ByVal e As Global.System.EventArgs)
                RaiseEvent _canExecuteChanged(sender, e)
            End RaiseEvent
        End Event

#End Region
        Private b As Boolean = False

        Public Overridable Function CanExecute(ByVal parameter As Object) As Boolean Implements Global.System.Windows.Input.ICommand.CanExecute
            If Me.b = True Then RaiseEvent _canExecuteChanged(Me, New System.EventArgs())
            Return True
        End Function

        Private Event _canExecuteChanged As System.EventHandler

        Public Overridable Sub Execute(ByVal parameter As Object) Implements Global.System.Windows.Input.ICommand.Execute
            Me.action()
        End Sub
    End Class

    Public Enum MyParentCommandType
        CommandCreation
        GroupCreation
        PageCreation
    End Enum

    <DevExpress.Mvvm.DataAnnotations.POCOViewModelAttribute>
    Public Class MyParentCommand
        Inherits RibbonDemo.CommandModel

        Private viewModel As RibbonDemo.MVVMRibbonViewModel

        Private type As RibbonDemo.MyParentCommandType

        Public Sub New(ByVal viewModel As RibbonDemo.MVVMRibbonViewModel, ByVal type As RibbonDemo.MyParentCommandType)
            Me.viewModel = viewModel
            Me.type = type
        End Sub

        Public Overrides Sub Execute(ByVal parameter As Object)
            Select Case Me.type
                Case RibbonDemo.MyParentCommandType.CommandCreation
                    Me.CommandCreation()
                Case RibbonDemo.MyParentCommandType.GroupCreation
                    Me.PageGroupCreation()
                Case RibbonDemo.MyParentCommandType.PageCreation
                    Me.PageCreation()
            End Select

            Me.viewModel.RibbonMergeingService.Remerge()
        End Sub

        Private Sub PageCreation()
            Me.viewModel.Categories(CInt((0))).Pages.Add(DevExpress.Mvvm.POCO.ViewModelSource.Create(Function() New RibbonDemo.PageModel() With {.Name = "New Page" & RibbonDemo.IndexCreator.GetIndex()}))
        End Sub

        Private Sub PageGroupCreation()
            Dim glyph = DevExpress.Xpf.Core.DXImageExtension.CreateImageSource("image")
            Me.viewModel.Categories(CInt((0))).Pages(CInt((0))).Groups.Add(DevExpress.Mvvm.POCO.ViewModelSource.Create(Function() New RibbonDemo.PageGroupModel() With {.Name = "New Group", .Glyph = glyph}))
        End Sub

        Private Sub CommandCreation()
            Dim glyph = DevExpress.Xpf.Core.DXImageExtension.CreateImageSource("image")
            Dim newCommand As RibbonDemo.CommandModel = DevExpress.Mvvm.POCO.ViewModelSource.Create(Function() New RibbonDemo.CommandModel() With {.Caption = "New Command", .LargeGlyph = glyph, .SmallGlyph = glyph})
            Me.viewModel.Categories(CInt((0))).Pages(CInt((0))).Groups(CInt((0))).Commands.Add(newCommand)
        End Sub
    End Class

    Public Class MyGroupCommand
        Inherits RibbonDemo.CommandModel

        Public Property Commands As ObservableCollection(Of RibbonDemo.CommandModel)

        Public Sub New()
            MyBase.New(AddressOf RibbonDemo.MyGroupCommand.emptyFunc)
            Me.Commands = New System.Collections.ObjectModel.ObservableCollection(Of RibbonDemo.CommandModel)()
        End Sub

        Public Shared Sub emptyFunc()
        End Sub
    End Class

    Public Module IndexCreator

        Private Value As Integer = 0

        Public Function GetIndex() As String
            RibbonDemo.IndexCreator.Value += 1
            Return RibbonDemo.IndexCreator.Value.ToString()
        End Function

        Public Sub Refresh()
            RibbonDemo.IndexCreator.Value = 0
        End Sub
    End Module
End Namespace
