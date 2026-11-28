using System;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Adaptivity_Default : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DateEdit.Date = DateTime.Today;
            DateEdit.PickerDisplayMode = (DatePickerDisplayMode)Enum.Parse(typeof(DatePickerDisplayMode), cmbPickerDisplayMode.Value.ToString());
            DateEdit.TimeSectionProperties.Visible = cbShowTimeSection.Checked;
            DateEdit.PickerType = (DatePickerType)Enum.Parse(typeof(DatePickerType), cmbPickerType.Value.ToString());
            DateEdit.EditFormatString = cbShowTimeSection.Checked ? "d MMM yyyy HH:mm" : "d MMM yyyy";
            formlayout.Theme = DemoHelper.Instance.Theme;
            cmbPickerType.Theme = DemoHelper.Instance.Theme;
            cmbPickerDisplayMode.Theme = DemoHelper.Instance.Theme;
            cbShowTimeSection.Theme = DemoHelper.Instance.Theme;
        }
    }
}
