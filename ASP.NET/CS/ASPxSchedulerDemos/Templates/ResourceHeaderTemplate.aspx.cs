using System;
using System.Data;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Linq;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Templates_ResourceHeaderTemplate : System.Web.UI.Page {
        protected void Page_Init() {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);
            rbVisibility.Theme = DemoHelper.Instance.Theme;
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!string.IsNullOrEmpty(Request.Params["Image"]))
                PostImage(Convert.ToInt32(Request.Params["Image"]));

            SchedulerDemoUtils.ApplyDefaults(this, ASPxScheduler1);
            SchedulerDemoUtils.ApplyWorkTime(this, ASPxScheduler1);
            DataHelper.SetupDefaultMappings(ASPxScheduler1);
            DataHelper.ProvideRowInsertion(ASPxScheduler1, AppointmentDataSource);
            DataHelper.SetupStatuses(ASPxScheduler1);
            DataHelper.SetupLabels(ASPxScheduler1);
            ASPxScheduler1.DataBind();
        }
        void PostImage(int id) {
            byte[] image = FindImage(id);
            WriteBinaryImage(image);
        }
        void WriteBinaryImage(byte[] image) {
            if(image != null) {
                Response.ContentType = "image/jpeg";
                using(MemoryStream ms = new MemoryStream(image)) {
                    using(Bitmap bmp = (Bitmap)Bitmap.FromStream(ms)) {
                        Bitmap thumb = new Bitmap(bmp, new Size(120, 120));
                        thumb.Save(Response.OutputStream, ImageFormat.Jpeg);
                    }
                }
            }
            else {
                Response.ContentType = "image/gif";
            }
            Response.End();
        }
        byte[] FindImage(int id) {
            if(!Utils.IsSiteMode) {
                using(var context = new DevExpress.Web.Demos.MedicsSchedulingDBContext()) {
                    return context.Medics.Single(medic => medic.ID.Equals(id)).PhotoBytes;
                }
            }
            else {
                // Site Mode support
                string virtualPath = String.Format("~/App_Data/resource_{0}.jpg", id);
                string path = Page.MapPath(virtualPath);
                FileInfo fi = new FileInfo(path);
                if(!fi.Exists) {
                    virtualPath = "~/App_Data/resource_1.jpg";
                    path = Page.MapPath(virtualPath);
                    fi = new FileInfo(path);
                }
                using(FileStream stream = fi.OpenRead()) {
                    byte[] bytes = new byte[stream.Length];
                    stream.Read(bytes, 0, (int)stream.Length);
                    return bytes;
                }
            }
        }
    }
}
