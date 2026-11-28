using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Http;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading.Tasks;

public static partial class DirectoryManagmentUtils {
    public const int DisposeTimeout = 5;
    const string FolderKey = "WorkSessionDirectory";
    const string DemoPathKey = "CurrentDemoPath";
    static readonly object modifyUserDirectoriesLocker = new object();

    public class DemoDirectoryInfo {
        public string Name { get; set; }
        public DateTime LastUsageTime { get; set; }
    }

    public static string GetDocumentSampleFolderPath(HttpContext context) {
        return Path.Combine(DirectoryManagmentUtils.GetCurrentDataDirectory(context), @"SampleDocuments");
    }

    static string GetCurrentDataDirectory(HttpContext Context) {
        //if(!Utils.IsSiteMode)
        //    return InitialDemoFilesPath;
        lock(modifyUserDirectoriesLocker) {
            var currentDataDirectory = Context.Session.GetString(FolderKey);
            DemoDirectoryInfo directoryInfo = ActualDemoDirectories.Where(i => i.Name == currentDataDirectory).SingleOrDefault();
            if(directoryInfo == null || (Context.Session.GetString(DemoPathKey) != Context.Request.Path && Context.Request.Method == "GET")) {
                currentDataDirectory = CreateNewDemoFolder();
                Context.Session.SetString(DemoPathKey, Context.Request.Path);
                Context.Session.SetString(FolderKey, currentDataDirectory);
                directoryInfo = new DemoDirectoryInfo { Name = currentDataDirectory, LastUsageTime = DateTime.Now };
                ActualDemoDirectories.Add(directoryInfo);

                PurgeOldUserDirectories();
            } else {
                directoryInfo.LastUsageTime = DateTime.Now;
            }
            return currentDataDirectory;
        }
    }

    static IList<DemoDirectoryInfo> actualDemoDirectories;
    static IList<DemoDirectoryInfo> ActualDemoDirectories {
        get {
            if(actualDemoDirectories == null)
                actualDemoDirectories = new List<DemoDirectoryInfo>();
            return actualDemoDirectories;
        }
    }
    static string RootDemoFilesPath { get { return "App_Data"; } }
    static string InitialDemoFilesPath { get { return Path.Combine(RootDemoFilesPath, "Documents"); } }

    static string CreateNewDemoFolder() {
        string demoFilesDirectoty = GenerateDemoFilesFolderName();
        CopyDemoFiles(InitialDemoFilesPath, demoFilesDirectoty);
        return demoFilesDirectoty;
    }
    static void CopyDemoFiles(string sourceFilePath, string destinationPath) {
        IEnumerable<string> documentFileCollection = GetFilesInDirectory(sourceFilePath, "*.xlsx", "*.xls", "*.csv", "*.docx", "*.doc", "*.rtf", "*.txt");
        if(!Directory.Exists(destinationPath))
            Directory.CreateDirectory(destinationPath);
        foreach(var filePath in documentFileCollection) {
            string destinationFile = Path.Combine(destinationPath, Path.GetFileName(filePath));
            File.Copy(filePath, destinationFile, true);
            File.SetAttributes(destinationFile, FileAttributes.Normal);
        }

        foreach(string directoryPath in Directory.GetDirectories(sourceFilePath)) {
            string directoryName = Path.GetFileName(directoryPath);
            CopyDemoFiles(directoryPath, Path.Combine(destinationPath, directoryName));
        }
    }
    static IEnumerable<string> GetFilesInDirectory(string path, params string[] allowedExtensions) {
        IEnumerable<string> documentFileCollection = new string[0];
        foreach(string extension in allowedExtensions) {
            documentFileCollection = documentFileCollection.Concat(Directory.GetFiles(path, extension));
        }
        return documentFileCollection;
    }
    static string GenerateDemoFilesFolderName() {
        string currentFolder = null;
        while(string.IsNullOrEmpty(currentFolder) || Directory.Exists(Path.Combine(RootDemoFilesPath, currentFolder))) {
            currentFolder = Guid.NewGuid().ToString();
        }
        return Path.Combine(RootDemoFilesPath, currentFolder);
    }
    public static void PurgeOldUserDirectories() {
        //if(!Utils.IsSiteMode)
        //    return;

        lock(modifyUserDirectoriesLocker) {
            string[] existingDirectories = Directory.GetDirectories(RootDemoFilesPath);
            foreach(string directoryPath in existingDirectories) {
                Guid guid = Guid.Empty;
                if(!Guid.TryParse(Path.GetFileName(directoryPath), out guid)) continue;

                DemoDirectoryInfo directoryInfo = ActualDemoDirectories.Where(i => i.Name == directoryPath).SingleOrDefault();
                if(directoryInfo == null || (DateTime.Now - directoryInfo.LastUsageTime).TotalMinutes > DisposeTimeout) {
                    Directory.Delete(directoryPath, true);
                    if(directoryInfo != null)
                        ActualDemoDirectories.Remove(directoryInfo);
                }
            }
        }
    }
}

