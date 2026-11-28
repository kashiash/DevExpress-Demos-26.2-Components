using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Threading;
using DevExpress.Web;
using DevExpress.Web.ASPxHtmlEditor;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Features_BinaryImageAutoUpload : System.Web.UI.Page {

        protected void Page_PreInit(object sender, EventArgs e) {
            HtmlEditorUtils.PreventDefaultImageUploadProcessing();
        }

        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 350,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups,
                RightBlockWidth = 300
            });
        }

        protected void Page_Load(object sender, EventArgs e) {
            DemoHtmlEditor.Settings.AllowSaveBinaryImageToServer = AllowSaveBinaryImageToServerCb.Checked;
            if(!IsPostBack)
                HtmlEditorUtils.SetHtml(this, DemoHtmlEditor, "Features/BinaryImageAutoUploadContent.html");
        }
        protected void DemoHtmlEditor_ImageFileSaving(object source, FileSavingEventArgs e) {
            using(Stream fileContent = e.UploadedFile.FileContent) {
                ImageFormat imageFormat = null;
                using(System.Drawing.Image image = GetImageToSave(fileContent, out imageFormat)) {
                    MemoryStream memoryStream = new MemoryStream();
                    image.Save(memoryStream, imageFormat);
                    e.OutputStream = memoryStream;
                    e.FileName = string.Format("{0}_{1}{2}", Path.GetFileNameWithoutExtension(e.FileName), Guid.NewGuid(), Path.GetExtension(e.FileName));
                }
            }
            Thread.Sleep(2000);
        }

        System.Drawing.Image GetImageToSave(Stream stream, out ImageFormat originalFormat) {
            var uploadedImage = System.Drawing.Image.FromStream(stream);
            originalFormat = uploadedImage.RawFormat;
            if(uploadedImage.Height < (int)MaxHeightSpinEdit.Number && uploadedImage.Width < (int)MaxWidthSpinEdit.Number)
                return uploadedImage;
            using(uploadedImage)
                return PhotoUtils.GetReducedImage(uploadedImage, (int)MaxWidthSpinEdit.Number, (int)MaxHeightSpinEdit.Number);
        }
    }
}
