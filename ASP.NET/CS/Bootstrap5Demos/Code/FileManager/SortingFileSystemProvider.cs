using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Linq.Expressions;
using System.Web;
using System.Web.Hosting;
using DevExpress.Web;

namespace DevExpress.Web.Demos.Bootstrap {
    public class FileManagerSortOptions {
        public FileManagerSortOptions() {
            ItemProperty = "Name";
            IsAscendingOrder = true;
        }
        public string ItemProperty { get; set; }
        public bool IsAscendingOrder { get; set; }
    }

    public class SortingFileSystemProvider : PhysicalFileSystemProvider {
        public SortingFileSystemProvider(string rootFolder)
            : base(rootFolder) {
        }

        protected FileManagerSortOptions SortOptions {
            get {
                var options = HttpContext.Current.Session["FileManagerSortOptions"];
                return options != null ? (FileManagerSortOptions)options : new FileManagerSortOptions();
            }
        }

        public override IEnumerable<FileManagerFile> GetFiles(FileManagerFolder folder) {
            return GetSortedItems(base.GetFiles(folder));
        }
        public override IEnumerable<FileManagerFolder> GetFolders(FileManagerFolder parentFolder) {
            IEnumerable<FileManagerFolder> folders = base.GetFolders(parentFolder);
            Func<FileManagerFolder, object> sortExpression = null;
            if(SortOptions.ItemProperty.Equals("Length"))
                sortExpression = folder => GetFolderSize(folder);
            return GetSortedItems(folders, sortExpression);
        }

        IEnumerable<T> GetSortedItems<T>(IEnumerable<T> items, Func<T, object> sortExpression = null) {
            if(sortExpression == null)
                sortExpression = GetSortByItemPropertyExpression<T>(SortOptions.ItemProperty);
            return SortOptions.IsAscendingOrder ? items.OrderBy(sortExpression) : items.OrderByDescending(sortExpression);
        }
        Func<T, object> GetSortByItemPropertyExpression<T>(string propertyName) {
            var item = Expression.Parameter(typeof(T), "item");
            var prop = Expression.Property(item, propertyName);
            return Expression.Lambda<Func<T, object>>(Expression.Convert(prop, typeof(object)), item).Compile();
        }
        long GetFolderSize(FileManagerFolder folder) {
            DirectoryInfo directoryInfo = new DirectoryInfo(HostingEnvironment.MapPath(folder.FullName));
            FileInfo[] filesInfo = directoryInfo.GetFiles("*", SearchOption.AllDirectories);
            long folderSize = 0;
            foreach(FileInfo info in filesInfo)
                folderSize += info.Length;
            return folderSize;
        }
    }
}
