Imports System
Imports System.ComponentModel
Imports System.Windows
Imports DevExpress.Mvvm.UI.Interactivity
Imports DevExpress.Xpf.Accordion

Namespace DevExpress.DevAV.Behaviors

    Public Class ModuleFilterPaneBehavior
        Inherits Behavior(Of AccordionControl)

        Public Shared ReadOnly ModuleProperty As DependencyProperty = DependencyProperty.Register(NameOf(ModuleFilterPaneBehavior.Module), GetType(Object), GetType(ModuleFilterPaneBehavior), New PropertyMetadata(Nothing, Sub(d, e) CType(d, ModuleFilterPaneBehavior).UpdateVisibility()))

        Public Shared ReadOnly SelectedModuleProperty As DependencyProperty = DependencyProperty.Register(NameOf(ModuleFilterPaneBehavior.SelectedModule), GetType(Object), GetType(ModuleFilterPaneBehavior), New PropertyMetadata(Nothing, Sub(d, e) CType(d, ModuleFilterPaneBehavior).UpdateVisibility()))

        Public Shared ReadOnly PaneStateProperty As DependencyProperty = DependencyProperty.Register(NameOf(ModuleFilterPaneBehavior.PaneState), GetType(AccordionPaneState), GetType(ModuleFilterPaneBehavior), New FrameworkPropertyMetadata(AccordionPaneState.None, FrameworkPropertyMetadataOptions.BindsTwoWayByDefault))

        Private Shared ReadOnly PaneStateDescriptor As DependencyPropertyDescriptor = DependencyPropertyDescriptor.FromProperty(AccordionControl.PaneStateProperty, GetType(AccordionControl))

        Public Property [Module] As Object
            Get
                Return GetValue(ModuleProperty)
            End Get

            Set(ByVal value As Object)
                SetValue(ModuleProperty, value)
            End Set
        End Property

        Public Property SelectedModule As Object
            Get
                Return GetValue(SelectedModuleProperty)
            End Get

            Set(ByVal value As Object)
                SetValue(SelectedModuleProperty, value)
            End Set
        End Property

        Public Property PaneState As AccordionPaneState
            Get
                Return CType(GetValue(PaneStateProperty), AccordionPaneState)
            End Get

            Set(ByVal value As AccordionPaneState)
                SetValue(PaneStateProperty, value)
            End Set
        End Property

        Protected Overrides Sub OnAttached()
            MyBase.OnAttached()
            Call PaneStateDescriptor.AddValueChanged(AssociatedObject, New EventHandler(AddressOf OnPaneStateChanged))
            AddHandler AssociatedObject.IsVisibleChanged, AddressOf OnIsVisibleChanged
            UpdateVisibility()
        End Sub

        Protected Overrides Sub OnDetaching()
            Call PaneStateDescriptor.RemoveValueChanged(AssociatedObject, New EventHandler(AddressOf OnPaneStateChanged))
            RemoveHandler AssociatedObject.IsVisibleChanged, AddressOf OnIsVisibleChanged
            MyBase.OnDetaching()
        End Sub

        Private Sub UpdateVisibility()
            If AssociatedObject Is Nothing Then Return
            Dim isSelected As Boolean = [Module] IsNot Nothing AndAlso ReferenceEquals([Module], SelectedModule)
            AssociatedObject.Visibility = If(isSelected, Visibility.Visible, Visibility.Collapsed)
        End Sub

        Private Sub OnIsVisibleChanged(ByVal sender As Object, ByVal e As DependencyPropertyChangedEventArgs)
            UpdatePaneState()
        End Sub

        Private Sub OnPaneStateChanged(ByVal sender As Object, ByVal e As EventArgs)
            UpdatePaneState()
        End Sub

        Private Sub UpdatePaneState()
            If AssociatedObject.IsVisible Then PaneState = AssociatedObject.PaneState
        End Sub
    End Class
End Namespace
