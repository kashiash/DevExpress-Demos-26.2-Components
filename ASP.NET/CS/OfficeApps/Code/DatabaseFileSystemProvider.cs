using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using DevExpress.Data;
using DevExpress.Data.Filtering;
using DevExpress.Data.Filtering.Helpers;
using DevExpress.Data.Linq;
using DevExpress.Data.Linq.Helpers;
using DevExpress.Web;
using DevExpress.Web.Internal;

namespace DevExpress.Web.Demos {
    public class DatabaseFileSystemProvider<TModel> : FileSystemProviderBase where TModel : class, new() {
        FileSystemProviderConfiguration<TModel> Config { get; set; }
        FileSystemDataProvider<TModel> Data { get; set; }

        public DatabaseFileSystemProvider(FileSystemProviderConfiguration<TModel> config)
            : base(string.Empty) {
            Config = config;
            Data = new FileSystemDataProvider<TModel>(config);
        }

        public override string RootFolderDisplayName { get { return Config.GetNameFieldValue(Data.RootItem); } }

        public override IEnumerable<FileManagerFile> GetFiles(FileManagerFolder folder) {
            object folderId = GetItemId(folder);
            return Data.GetDocumentsInFolder(folderId).
                ToList().
                Select(item => CreateFileManagerFile(item, folder));
        }
        public override IEnumerable<FileManagerFolder> GetFolders(FileManagerFolder parentFolder) {
            object parentId = TryGetItemId(parentFolder);
            return Data.GetFolders(parentId, parentFolder.RelativeName).
                Select(item => CreateFileManagerFolder(item, parentFolder));
        }

        public override void GetFilteredItems(FileManagerGetFilteredItemsArgs args) {
            args.Items = GetItemsByFilter(args.FileListCustomFilter, args.FilterBoxText);
        }
        IEnumerable<FileManagerItem> GetItemsByFilter(string filterName, string filterBoxFilter) {
            return GetDataItemsByFilter(filterName, filterBoxFilter)
                .ToList()
                .Select(item => CreateFileManagerFile(item));
        }
        public IQueryable<TModel> GetDataItemsByFilter(string filterName, string filterBoxFilter) { // TODO remove public
            switch(filterName) {
                case "Recent":
                    return Data.GetRecentDocuments(filterBoxFilter);
                case "Docs":
                    return Data.GetTextDocuments(filterBoxFilter);
                case "Sheets":
                    return Data.GetSheetDocuments(filterBoxFilter);
                case "Images":
                    return Data.GetImageDocuments(filterBoxFilter);
                case "Pdfs":
                    return Data.GetPdfDocuments(filterBoxFilter);
                default:
                    return Data.GetDocumentsByName(filterBoxFilter);
            }
        }

        public override bool Exists(FileManagerFile file) {
            object id = TryGetItemId(file);
            return Data.IsFileExists(id, file.RelativeName);
        }
        public override bool Exists(FileManagerFolder folder) {
            object id = TryGetItemId(folder);
            return Data.IsFolderExists(id, folder.RelativeName);
        }

        public override Stream ReadFile(FileManagerFile file) {
            object id = GetItemId(file);
            return Data.GetDocumentContent(id);
        }

        public override void CreateFolder(FileManagerFolder parent, string name) {
            object parentId = GetItemId(parent);
            Data.CreateNewFolder(parentId, name);
        }

        public override void UploadFile(FileManagerFolder folder, string fileName, Stream fileContent) {
            object folderId = GetItemId(folder);
            Data.CreateNewFile(folderId, fileName, fileContent);
        }

        public override void DeleteFile(FileManagerFile file) {
            object fileId = GetItemId(file);
            Data.DeleteFile(fileId);
        }
        public override void DeleteFolder(FileManagerFolder folder) {
            object folderId = GetItemId(folder);
            Data.DeleteFolder(folderId);
        }

        public override void MoveFile(FileManagerFile file, FileManagerFolder newParentFolder) {
            object fileId = GetItemId(file);
            object newParentId = GetItemId(newParentFolder);
            Data.MoveFile(fileId, newParentId);
        }
        public override void MoveFolder(FileManagerFolder folder, FileManagerFolder newParentFolder) {
            object folderId = GetItemId(folder);
            object newParentId = GetItemId(newParentFolder);
            Data.MoveFolder(folderId, newParentId);
        }

        public override void RenameFile(FileManagerFile file, string name) {
            object fileId = GetItemId(file);
            Data.RenameFile(fileId, name);
        }
        public override void RenameFolder(FileManagerFolder folder, string name) {
            object folderId = GetItemId(folder);
            Data.RenameFolder(folderId, name);
        }

        public override void CopyFile(FileManagerFile file, FileManagerFolder newParentFolder) {
            object fileId = GetItemId(file);
            object newParentFolderId = GetItemId(newParentFolder);
            Data.CopyFile(fileId, newParentFolderId);
        }
        public override void CopyFolder(FileManagerFolder folder, FileManagerFolder newParentFolder) {
            object folderId = GetItemId(folder);
            object newParentFolderId = GetItemId(newParentFolder);
            Data.CopyFolder(folderId, newParentFolderId);
        }

        object TryGetItemId(FileManagerItem fileManagerItem) {
            if(fileManagerItem.Id == null)
                return null;
            return GetItemId(fileManagerItem);
        }
        object GetItemId(FileManagerItem fileManagerItem) {
            if(string.IsNullOrEmpty(fileManagerItem.RelativeName))
                return Config.GetKeyFieldValue(Data.RootItem);
            return Convert.ChangeType(fileManagerItem.Id, Config.KeyFieldType);
        }

        FileManagerFile CreateFileManagerFile(TModel dataItem) {
            return CreateFileManagerFile(dataItem, CreateParentFileManagerFolder(dataItem));
        }
        FileManagerFile CreateFileManagerFile(TModel dataItem, FileManagerFolder folder) {
            return new FileManagerFile(this, folder, Config.GetNameFieldValue(dataItem), GetKeyFiledValueString(dataItem),
                new FileManagerFileProperties() { LastWriteTime = Config.GetLastWriteTimeFieldValue(dataItem), Length = Config.GetFileSizeFieldValue(dataItem) });
        }
        FileManagerFolder CreateFileManagerFolder(TModel dataItem, FileManagerFolder parentFolder) {
            return new FileManagerFolder(this, parentFolder, Config.GetNameFieldValue(dataItem), GetKeyFiledValueString(dataItem),
                new FileManagerFolderProperties() { LastWriteTime = Config.GetLastWriteTimeFieldValue(dataItem) });
        }
        FileManagerFolder CreateParentFileManagerFolder(TModel item) {
            TModel parentItem = Config.GetParentFolderFieldValue(item);
            string parentRelativeName = Data.GetFolderRelativeName(parentItem);
            return string.IsNullOrEmpty(parentRelativeName)
                ? new FileManagerFolder(this, string.Empty)
                : new FileManagerFolder(this, parentRelativeName, GetKeyFiledValueString(parentItem));
        }

        string GetKeyFiledValueString(TModel item) {
            object key = Config.GetKeyFieldValue(item);
            return key == null ? null : key.ToString();
        }
    }

    public class FileSystemDataProvider<TModel> where TModel : class, new() {
        readonly string[] TextDocsExtensions = new[] { ".rtf", ".doc", ".docx", ".txt" };
        readonly string[] SheetDocsExtensions = new[] { ".xlsx", ".xls" };
        readonly string[] ImageDocsExtensions = new[] { ".png", ".gif", ".jpg", ".jpeg", ".ico", ".bmp" };
        readonly string[] PdfDocsExtensions = new[] { ".pdf" };

        public TModel RootItem { get; private set; }

        FileSystemProviderConfiguration<TModel> Config { get; set; }
        IQueryable<TModel> Items { get { return Config.Items; } }
        Dictionary<object, TModel> FolderCache { get; set; }
        ICriteriaToExpressionConverter Converter { get { return new CriteriaToExpressionConverter(); } }

        public FileSystemDataProvider(FileSystemProviderConfiguration<TModel> config) {
            Config = config;
            RefreshFolderCache();
        }

        public void RefreshFolderCache() {
            FolderCache = FilterItemsByType(Items, true)
                .Cast<TModel>()
                .ToDictionary(item => Config.GetKeyFieldValue(item));

            RootItem = FolderCache.Values.First(IsRootItem);
        }
        public IQueryable<TModel> GetDocumentsInFolder(object folderId) {
            IQueryable items = GetItemsInFolder(folderId);
            return FilterItemsByType(items, false)
                .Cast<TModel>();
        }
        public IEnumerable<TModel> GetFolders(object parentId, string parentRelativeName) {
            TModel parentFolder = FindFolder(parentId, parentRelativeName);
            return GetFolders(parentFolder);
        }
        IQueryable FilterItemsByType(IQueryable items, bool isFolder) {
            var criteria = new BinaryOperator(Config.IsFolderFieldName, isFolder, BinaryOperatorType.Equal);
            return items.AppendWhere(Converter, criteria);
        }
        IQueryable GetItemsInFolder(object folderId) {
            var criteria = GroupOperator.And(
                new BinaryOperator(Config.ParentFolderFieldName, (TModel)null, BinaryOperatorType.NotEqual),
                new BinaryOperator(Config.ParentFolderFieldName + "." + Config.KeyFieldName, folderId, BinaryOperatorType.Equal)
            );
            return Items.AppendWhere(Converter, criteria);
        }
        IEnumerable<TModel> GetFolders(TModel parentFolder) {
            return FolderCache.Values.Where(i => Config.GetParentFolderFieldValue(i) == parentFolder && Config.GetIsFolderFieldValue(i));
        }

        public bool IsFileExists(object id, string relativeName) {
            return FindFile(id, relativeName) != null;
        }
        public bool IsFolderExists(object id, string relativeName) {
            return FindFolder(id, relativeName) != null;
        }

        public IQueryable<TModel> GetRecentDocuments(string nameFilter) {
            var orderDescriptor = new ServerModeOrderDescriptor(new OperandProperty(Config.LastWriteTimeFieldName), true);
            return GetDocumentsByName(nameFilter)
                .MakeOrderBy(Converter, orderDescriptor)
                .Take(10)
                .Cast<TModel>();
        }
        public IQueryable<TModel> GetTextDocuments(string nameFilter) {
            return GetDocumentsByExtension(TextDocsExtensions, nameFilter);
        }
        public IQueryable<TModel> GetSheetDocuments(string nameFilter) {
            return GetDocumentsByExtension(SheetDocsExtensions, nameFilter);
        }
        public IQueryable<TModel> GetImageDocuments(string nameFilter) {
            return GetDocumentsByExtension(ImageDocsExtensions, nameFilter);
        }
        public IQueryable<TModel> GetPdfDocuments(string nameFilter) {
            return GetDocumentsByExtension(PdfDocsExtensions, nameFilter);
        }
        IQueryable<TModel> GetDocumentsByExtension(string[] extensions, string nameFilter) {
            var criteria = GroupOperator.Or(extensions.Select(ext =>
                new FunctionOperator(FunctionOperatorType.EndsWith,
                    new FunctionOperator(FunctionOperatorType.Lower, new OperandProperty(Config.NameFieldName)),
                    new OperandValue(ext))
            ));
            return GetDocumentsByName(nameFilter)
                .AppendWhere(Converter, criteria)
                .Cast<TModel>();
        }
        public IQueryable<TModel> GetDocumentsByName(string nameFilter) {
            IQueryable documents = FilterItemsByType(Items, false);

            if(string.IsNullOrEmpty(nameFilter))
                return documents.Cast<TModel>();

            nameFilter = nameFilter.ToLower();
            var criteria =
                new FunctionOperator(FunctionOperatorType.Contains,
                    new FunctionOperator(FunctionOperatorType.Lower, new OperandProperty(Config.NameFieldName)),
                    new OperandValue(nameFilter)
            );
            return documents
                .AppendWhere(Converter, criteria)
                .Cast<TModel>();
        }

        public Stream GetDocumentContent(object id) {
            TModel fileItem = FindFileById(id);
            byte[] content = Config.GetFileBinaryContentFieldValue(fileItem);
            return new MemoryStream(content);
        }

        public void CreateNewFolder(object parentId, string name) {
            TModel parentItem = FindFolderById(parentId);
            TModel newItem = new TModel();
            Config.SetFolderFields(newItem, name, DateTime.UtcNow, parentItem);
            Config.AddItem(newItem, null);
            SaveChanges();
            RefreshFolderCache();
        }
        public void CreateNewFile(object folderId, string fileName, Stream fileContent) {
            TModel folder = FindFolderById(folderId);
            byte[] data = ReadAllBytes(fileContent);
            var file = new TModel();
            Config.SetFileFields(file, fileName, DateTime.UtcNow, folder, data.LongLength);
            Config.AddItem(file, data);
            SaveChanges();
        }

        public void DeleteFile(object fileId) {
            TModel file = FindFileById(fileId);
            DeleteItemInternal(file);
            SaveChanges();
        }
        public void DeleteFolder(object folderId) {
            TModel folder = FindFolderById(folderId);
            DeleteItemInternal(folder);
            SaveChanges();
            RefreshFolderCache();
        }
        void DeleteItemInternal(TModel item) {
            if(Config.GetIsFolderFieldValue(item)) {
                object id = Config.GetKeyFieldValue(item);
                var childItems = GetItemsInFolder(id)
                    .Cast<TModel>()
                    .ToList();

                foreach(TModel childItem in childItems)
                    DeleteItemInternal(childItem);
            }
            Config.DeleteItem(item);
        }

        public void RenameFile(object fileId, string newName) {
            TModel file = FindFileById(fileId);
            EnsureItemExists(file, false);
            Config.SetNameFieldValue(file, newName);
            SaveChanges();
        }
        public void RenameFolder(object folderId, string newName) {
            TModel folder = FindFolderById(folderId);
            EnsureItemExists(folder, true);
            Config.SetNameFieldValue(folder, newName);
            SaveChanges();
            RefreshFolderCache();
        }

        public void MoveFile(object fileId, object newParentFolderId) {
            TModel file = FindFileById(fileId);
            TModel folder = FindFolderById(newParentFolderId);
            EnsureItemExists(folder, true);
            if(file != null) {
                Config.SetParentFolderFieldValue(file, folder);
                SaveChanges();
            }
        }
        public void MoveFolder(object folderId, object newParentFolderId) {
            TModel folder = FindFolderById(folderId);
            TModel newParentFolder = FindFolderById(newParentFolderId);
            EnsureItemExists(newParentFolder, true);
            if(folder != null) {
                Config.SetParentFolderFieldValue(folder, newParentFolder);
                SaveChanges();
            }
            RefreshFolderCache();
        }

        public void CopyFile(object fileId, object newParentFolderId) {
            TModel file = FindFileById(fileId);
            TModel newParentFolder = FindFolderById(newParentFolderId);
            EnsureItemExists(newParentFolder, true);
            if(file != null) {
                CopyItemInternal(file, newParentFolder);
                SaveChanges();
            }
        }
        public void CopyFolder(object folderId, object newParentFolderId) {
            TModel folder = FindFileById(folderId);
            TModel newParentFolder = FindFolderById(newParentFolderId);
            EnsureItemExists(newParentFolder, true);
            if(folder != null) {
                CopyFolderInternal(folder, newParentFolder);
                SaveChanges();
            }
            RefreshFolderCache();
        }
        void CopyFolderInternal(TModel folder, TModel newParentFolder) {
            object folderId = Config.GetKeyFieldValue(folder);
            TModel copiedFolder = CopyItemInternal(folder, newParentFolder);

            List<TModel> files = GetDocumentsInFolder(folderId).ToList();
            foreach(TModel file in files)
                CopyItemInternal(file, copiedFolder);

            List<TModel> subFolders = GetFolders(folder).ToList();
            foreach(TModel subFolder in subFolders)
                CopyFolderInternal(subFolder, copiedFolder);
        }
        TModel CopyItemInternal(TModel item, TModel newParentItem) {
            var newFile = new TModel();
            bool isFolder = Config.GetIsFolderFieldValue(item);
            long fileSize = isFolder ? 0 : Config.GetFileSizeFieldValue(item);
            byte[] data = isFolder ? null : Config.GetFileBinaryContentFieldValue(item);
            Config.SetItemFields(newFile, isFolder, Config.GetNameFieldValue(item), DateTime.UtcNow, newParentItem, fileSize);
            Config.AddItem(newFile, data);
            return newFile;
        }

        public string GetFolderRelativeName(TModel folderItem) {
            if(folderItem == null)
                throw new ArgumentNullException("folderItem");
            if(IsRootItem(folderItem))
                return string.Empty;
            TModel parentItem = Config.GetParentFolderFieldValue(folderItem);
            string folderName = Config.GetNameFieldValue(folderItem);
            if(IsRootItem(parentItem))
                return folderName;
            string parentRelativeName = GetFolderRelativeName(parentItem);
            return Path.Combine(parentRelativeName, folderName);
        }

        void SaveChanges() {
            Config.SaveChanges();
        }

        TModel FindFile(object id, string relativeName) {
            if(id == null)
                return FindFileByRelativeName(relativeName);
            return FindFileById(id);
        }
        TModel FindFileByRelativeName(string relativeName) {
            string relativePath = Path.GetDirectoryName(relativeName);
            string name = Path.GetFileName(relativeName);
            TModel parentItem = FindFolderByRelativeName(relativePath);
            object parentItemKey = Config.GetKeyFieldValue(parentItem);
            var criteria = new BinaryOperator(Config.NameFieldName, name, BinaryOperatorType.Equal);
            return GetDocumentsInFolder(parentItemKey)
                .AppendWhere(Converter, criteria)
                .Cast<TModel>()
                .FirstOrDefault();
        }
        TModel FindFileById(object id) {
            var criteria = new BinaryOperator(Config.KeyFieldName, id, BinaryOperatorType.Equal);
            return Items
                .AppendWhere(Converter, criteria)
                .Cast<TModel>()
                .FirstOrDefault();
        }
        TModel FindFolder(object id, string relativeName) {
            return id != null ? FindFolderById(id) : FindFolderByRelativeName(relativeName);
        }
        TModel FindFolderById(object id) {
            return FolderCache[id];
        }
        TModel FindFolderByRelativeName(string relativeName) {
            return FolderCache.Values.
                Where(item => Config.GetIsFolderFieldValue(item) && GetFolderRelativeName(item) == relativeName).
                FirstOrDefault();
        }

        bool IsRootItem(TModel item) {
            return Config.GetParentFolderFieldValue(item) == null;
        }

        void EnsureItemExists(TModel item, bool isFolder) {
            if(item == null) {
                string message = (isFolder ? "Folder" : "File") + " not found";
                throw new Exception(message);
            }
        }

        byte[] ReadAllBytes(Stream stream) {
            byte[] buffer = new byte[16 * 1024];
            int readCount;
            using(MemoryStream ms = new MemoryStream()) {
                while((readCount = stream.Read(buffer, 0, buffer.Length)) > 0) {
                    ms.Write(buffer, 0, readCount);
                }
                return ms.ToArray();
            }
        }
    }

    public abstract class FileSystemProviderConfiguration<TModel> where TModel : class, new() {
        Type keyFieldType;

        public string KeyFieldName { get; set; }
        public string ParentFolderFieldName { get; set; }
        public string NameFieldName { get; set; }
        public string IsFolderFieldName { get; set; }
        public string FileBinaryContentFieldName { get; set; }
        public string LastWriteTimeFieldName { get; set; }
        public string FileSizeFieldName { get; set; }

        public Type KeyFieldType {
            get {
                if(this.keyFieldType == null)
                    this.keyFieldType = GetKeyFieldType();
                return this.keyFieldType;
            }
        }

        public abstract IQueryable<TModel> Items { get; }

        public abstract void AddItem(TModel item, byte[] content);
        public abstract void DeleteItem(TModel item);
        public abstract void SaveChanges();

        public virtual void SetParentFolderFieldValue(TModel model, TModel value) {
            SetModelFieldValue(model, ParentFolderFieldName, value);
        }
        public virtual void SetNameFieldValue(TModel model, string value) {
            SetModelFieldValue(model, NameFieldName, value);
        }
        public virtual void SetIsFolderFieldValue(TModel model, bool value) {
            SetModelFieldValue(model, IsFolderFieldName, value);
        }
        public virtual void SetLastWriteTimeFieldValue(TModel model, DateTime value) {
            SetModelFieldValue(model, LastWriteTimeFieldName, value);
        }
        public virtual void SetFileSizeFieldValue(TModel model, long value) {
            SetModelFieldValue(model, FileSizeFieldName, value);
        }

        public virtual object GetKeyFieldValue(TModel model) {
            return GetModelFieldValue(model, KeyFieldName);
        }
        public virtual TModel GetParentFolderFieldValue(TModel model) {
            return (TModel)GetModelFieldValue(model, ParentFolderFieldName);
        }
        public virtual string GetNameFieldValue(TModel model) {
            return (string)GetModelFieldValue(model, NameFieldName);
        }
        public virtual bool GetIsFolderFieldValue(TModel model) {
            return (bool)GetModelFieldValue(model, IsFolderFieldName);
        }
        public virtual byte[] GetFileBinaryContentFieldValue(TModel model) {
            return (byte[])GetModelFieldValue(model, FileBinaryContentFieldName);
        }
        public virtual DateTime GetLastWriteTimeFieldValue(TModel model) {
            return (DateTime)GetModelFieldValue(model, LastWriteTimeFieldName);
        }
        public virtual long GetFileSizeFieldValue(TModel model) {
            return (long)GetModelFieldValue(model, FileSizeFieldName);
        }

        public void SetFileFields(TModel item, string name, DateTime lastWriteTime, TModel parentItem, long size) {
            SetItemFields(item, false, name, lastWriteTime, parentItem, size);
        }
        public void SetFolderFields(TModel item, string name, DateTime lastWriteTime, TModel parentItem) {
            SetItemFields(item, true, name, lastWriteTime, parentItem, 0);
        }
        public void SetItemFields(TModel item, bool isFolder, string name, DateTime lastWriteTime, TModel parentItem, long size) {
            SetIsFolderFieldValue(item, isFolder);
            SetLastWriteTimeFieldValue(item, lastWriteTime);
            SetFileSizeFieldValue(item, size);
            SetNameFieldValue(item, name);
            SetParentFolderFieldValue(item, parentItem);
            if(!isFolder)
                SetFileSizeFieldValue(item, size);
        }

        protected virtual Type GetKeyFieldType() {
            var propertyInfo = ReflectionUtils.GetProperty(typeof(TModel), KeyFieldName);
            return propertyInfo.PropertyType;
        }
        protected virtual object GetModelFieldValue(TModel model, string fieldName) {
            return ReflectionUtils.GetPropertyValue(model, fieldName);
        }
        protected virtual void SetModelFieldValue(TModel model, string fieldName, object value) {
            ReflectionUtils.SetPropertyValue(model, fieldName, value);
        }
    }
}
