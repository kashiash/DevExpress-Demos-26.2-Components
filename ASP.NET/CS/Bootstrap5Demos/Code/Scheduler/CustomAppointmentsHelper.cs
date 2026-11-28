using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.ASPxScheduler.Drawing;

namespace DevExpress.Web.Demos.Bootstrap {
    public static class CustomAppointmentsHelper {
        public const string ImagePath = "~/Content/CustomAppointments/";
        public const int CustomImagesOccurenceIndex = 0;
        public const int CustomImagesExceptionIndex = 1;
        public const int CustomImagesBizTripIndex = 2;
        public const int CustomImagesHolidayIndex = 3;

        static ImagePropertiesCollection customImages;
        public static ImagePropertiesCollection CustomImages {
            get {
                if(customImages == null)
                    customImages = CreateCustomImages();
                return customImages;
            }
        }
        static ImagePropertiesCollection CreateCustomImages() {
            ImagePropertiesCollection images = new ImagePropertiesCollection();
            AddCustomImage(images, "CustomReccurence.png");
            AddCustomImage(images, "CustomException.png");
            AddCustomImage(images, "CustomBizTrip.png");
            AddCustomImage(images, "CustomHoliday.png");
            return images;
        }
        static void AddCustomImage(ImagePropertiesCollection target, string fileName) {
            string url = ImagePath + fileName;
            ImageProperties image = new ImageProperties(url);
            image.Width = Unit.Pixel(15);
            image.Height = Unit.Pixel(15);
            target.Add(image);
        }
        public static void AddNotRecurrentAppointmentImages(AppointmentImageInfoCollection c) {
            AddImageByIndex(c, CustomImagesBizTripIndex);
            AddImageByIndex(c, CustomImagesHolidayIndex);
        }
        public static void AddRecurrentAppointmentImages(AppointmentImageInfoCollection c, bool isException) {
            if(isException) {
                AddImageByIndex(c, CustomImagesExceptionIndex);
                AddImageByUrl(c, "~/Content/CustomAppointments/Warning.png", Unit.Pixel(24), Unit.Pixel(24));
            }
            else
                AddImageByIndex(c, CustomImagesOccurenceIndex);
        }
        static void AddImageByIndex(AppointmentImageInfoCollection c, int index) {
            AppointmentImageInfo info = new AppointmentImageInfo();
            info.ImageIndex = index;
            c.Add(info);
        }
        static void AddImageByUrl(AppointmentImageInfoCollection c, string url, Unit width, Unit height) {
            ImageProperties imageProperties = new ImageProperties(url);
            imageProperties.Width = width;
            imageProperties.Height = height;
            AppointmentImageInfo info = new AppointmentImageInfo();
            info.ImageProperties = imageProperties;
            c.Add(info);
        }
        static void AddImageByType(AppointmentImageInfoCollection c, DevExpress.XtraScheduler.Drawing.AppointmentImageType type) {
            c.AddStandard(type);
        }
    }
}
