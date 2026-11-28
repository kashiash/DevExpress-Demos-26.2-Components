using System;
using System.ComponentModel;
using System.Windows;
using DevExpress.Mvvm.UI.Interactivity;
using DevExpress.Xpf.Accordion;

namespace DevExpress.DevAV.Behaviors {
    
    public class ModuleFilterPaneBehavior : Behavior<AccordionControl> {
        public static readonly DependencyProperty ModuleProperty =
            DependencyProperty.Register(nameof(Module), typeof(object), typeof(ModuleFilterPaneBehavior),
                new PropertyMetadata(null, (d, e) => ((ModuleFilterPaneBehavior)d).UpdateVisibility()));
        public static readonly DependencyProperty SelectedModuleProperty =
            DependencyProperty.Register(nameof(SelectedModule), typeof(object), typeof(ModuleFilterPaneBehavior),
                new PropertyMetadata(null, (d, e) => ((ModuleFilterPaneBehavior)d).UpdateVisibility()));
        public static readonly DependencyProperty PaneStateProperty =
            DependencyProperty.Register(nameof(PaneState), typeof(AccordionPaneState), typeof(ModuleFilterPaneBehavior),
                new FrameworkPropertyMetadata(AccordionPaneState.None, FrameworkPropertyMetadataOptions.BindsTwoWayByDefault));

        static readonly DependencyPropertyDescriptor PaneStateDescriptor =
            DependencyPropertyDescriptor.FromProperty(AccordionControl.PaneStateProperty, typeof(AccordionControl));

        public object Module {
            get { return GetValue(ModuleProperty); }
            set { SetValue(ModuleProperty, value); }
        }
        public object SelectedModule {
            get { return GetValue(SelectedModuleProperty); }
            set { SetValue(SelectedModuleProperty, value); }
        }
        public AccordionPaneState PaneState {
            get { return (AccordionPaneState)GetValue(PaneStateProperty); }
            set { SetValue(PaneStateProperty, value); }
        }

        protected override void OnAttached() {
            base.OnAttached();
            PaneStateDescriptor.AddValueChanged(AssociatedObject, OnPaneStateChanged);
            AssociatedObject.IsVisibleChanged += OnIsVisibleChanged;
            UpdateVisibility();
        }
        protected override void OnDetaching() {
            PaneStateDescriptor.RemoveValueChanged(AssociatedObject, OnPaneStateChanged);
            AssociatedObject.IsVisibleChanged -= OnIsVisibleChanged;
            base.OnDetaching();
        }
        void UpdateVisibility() {
            if(AssociatedObject == null)
                return;
            bool isSelected = Module != null && ReferenceEquals(Module, SelectedModule);
            AssociatedObject.Visibility = isSelected ? Visibility.Visible : Visibility.Collapsed;
        }
        void OnIsVisibleChanged(object sender, DependencyPropertyChangedEventArgs e) {
            UpdatePaneState();
        }
        void OnPaneStateChanged(object sender, EventArgs e) {
            UpdatePaneState();
        }
        void UpdatePaneState() {
            if(AssociatedObject.IsVisible)
                PaneState = AssociatedObject.PaneState;
        }
    }
}
