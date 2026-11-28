using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text.RegularExpressions;
using DevExpress.Web.ASPxThemes;
using DevExpress.Web.Internal;

namespace DevExpress.Web.Demos {
    public class IconInfo {
        public IconInfo(string name, string fullIconID, string iconGroup) {
            IconName = name;
            FullIconID = fullIconID;
            IconGroup = iconGroup;

            AdditionalIcons = new List<string>();
        }
        public string IconGroup { get; set; }
        public string IconName { get; set; }
        public string FullIconID { get; set; }

        public List<string> AdditionalIcons { get; set; }
    }
    public static class IconLibraryDataHelper {

        public static List<IconInfo> GenerateIconList() {
            List<IconInfo> list = new List<IconInfo>();
            List<string> iconNames = typeof(IconID).GetFields().Select(x => x.GetValue("").ToString()).ToList();
            iconNames.Sort();

            Dictionary<string, IconInfo> cache = new Dictionary<string, IconInfo>();

            foreach(var fullIconID in iconNames) {
                string iconGroup = GetIconGroup(fullIconID);
                if(!cache.ContainsKey(iconGroup)) {
                    string iconDisplayName = GetIconDisplayName(fullIconID);

                    IconInfo icon = new IconInfo(iconDisplayName, fullIconID, iconGroup);
                    cache.Add(iconGroup, icon);
                    list.Add(icon);
                }
                else {
                    IconInfo currentIcon = cache[iconGroup];
                    if(fullIconID.Contains("32x32")) {
                        currentIcon.AdditionalIcons.Add(currentIcon.FullIconID);
                        currentIcon.FullIconID = fullIconID;
                    }
                    else
                        currentIcon.AdditionalIcons.Add(fullIconID);
                }
            }
            return list;
        }

        private static string GetIconDisplayName(string fullIconID) {
            List<string> iconNameParts = fullIconID.Split('_').ToList();
            List<string> keyWordsToRemove = new List<string>() { "svg", "white", "gray", "dark", "16x16", "32x32" };

            iconNameParts.RemoveAll(x => keyWordsToRemove.Contains(x) || keyWordsToRemove.Exists(e => x.StartsWith(e)));
            string iconName = "";

            if(iconNameParts.Count > 3)
                iconName = iconNameParts[iconNameParts.Count - 2] + " " + iconNameParts[iconNameParts.Count - 1];
            else
                iconName = iconNameParts[iconNameParts.Count - 1];

            return iconName.Length > 30 ? iconName.Substring(0, 30) : iconName;
        }

        private static string GetIconGroup(string fullIconID) {
            return fullIconID.Replace("16x16", "").Replace("32x32", "");
        }
    }
}
