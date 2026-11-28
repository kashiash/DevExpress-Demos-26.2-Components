using DevExpress.Web;
using DevExpress.Web.Bootstrap;
using DevExpress.Web.ASPxScheduler.Dialogs;
using DevExpress.Web.ASPxScheduler.Internal;
using DevExpress.XtraScheduler;
using System.Linq;
using System.Collections.Generic;
using System.ComponentModel;

namespace DevExpress.Web.Demos.Bootstrap {
    public class CustomAppointmentEditDialogViewModel : AppointmentEditDialogViewModel<CustomAppointmentEditDialogViewModel> {
        public CustomAppointmentEditDialogViewModel(BootstrapScheduler scheduler) : base() {
            Scheduler = scheduler;
        }

        [DialogFieldViewSettings(Caption = "Phone"), ReadOnly(true)]
        public string Phone { get; set; }
        [DialogFieldViewSettings(Caption = "Photo")]
        public byte[] Photo { get; private set; }

        [DialogFieldViewSettings(Caption = "Doctor", EditorType = DialogFieldEditorType.ComboBox)]
        public override List<object> ResourceIds { get { return base.ResourceIds; } }

        [DialogFieldViewSettings(Caption = "Department", EditorType = DialogFieldEditorType.ComboBox)]
        public override string Location {
            get { return base.Location; }
            set { base.Location = value; }
        }

        protected BootstrapScheduler Scheduler { get; private set; }

        public override void Load(AppointmentFormController appointmentController) {
            base.Load(appointmentController);

            SetDataItemsFor(m => m.Location, PopulateLocations);

            UpdateResourceRelatedProperties();
            TrackPropertyChangeFor(m=> m.ResourceIds, UpdateResourceRelatedProperties);
        }
        void PopulateLocations(AddDataItemMethod<string> addDataItemDelegate) {
            addDataItemDelegate("Hospital", "Hospital");
            addDataItemDelegate("Surgery", "Surgery");
            addDataItemDelegate("Urgent Care", "Urgent Care");
            addDataItemDelegate("Pharmacy", "Pharmacy");
        }
        void UpdateResourceRelatedProperties() {
            if(ResourceIds.Any()) {
                Resource resource = Scheduler.Storage.Resources.GetResourceById(ResourceIds.First());
                Phone = resource.CustomFields["Phone"] as string;
                Photo = resource.CustomFields["Photo"] as byte[];
            }
        }
        public override void SetDialogElementStateConditions() {
            base.SetDialogElementStateConditions();
            SetItemVisibilityCondition(m => m.Description, false);
        }
    }
}
