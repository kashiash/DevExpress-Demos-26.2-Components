using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection;
using System.Web;
using System.Xml.Serialization;
using DevExpress.Utils;

namespace DevExpress.Web.Demos.Bootstrap {
    public class ThemeModel {
        [XmlAttribute]
        public string Name { get; set; }
        [XmlAttribute]
        public string Title { get; set; }
    }

    [XmlRoot("Themes")]
    public class ThemesModel {
        static ThemesModel _current;
        static readonly object _currentLock = new object();

        List<ThemeModel> _themes = new List<ThemeModel>();

        public static ThemesModel Current {
            get {
                lock(_currentLock) {
                    if(_current == null) {
                        var path = HttpContext.Current.Server.MapPath("~/App_Data/Themes.xml");
                        using(Stream stream = new FileStream(path, FileMode.Open)) {
                            _current = SafeXml.Deserialize<ThemesModel>(stream);
                        }
                    }
                    return _current;
                }
            }
        }

        [XmlElement("Theme")]
        public List<ThemeModel> Themes {
            get { return _themes; }
        }
    }

}
