<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_UploadControl" Codebehind="UploadControl.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Content" runat="server">
    <demo:UploadedFilesContainer runat="server" ID="FilesContainer" />
    <demo:BootstrapDemoItem runat="server" ID="DefaultUploadControl">
        <script type="text/javascript">
            function onFilesUploadStart(s, e) {
                dxbsDemo.uploadedFilesContainer.hide();
            }
            function onFileUploadComplete(s, e) {
                if(e.callbackData) {
                    var fileData = e.callbackData.split('|');
                    var fileName = fileData[0],
                        fileUrl = fileData[1],
                        fileSize = fileData[2];
                    dxbsDemo.uploadedFilesContainer.addFile(s, fileName, fileUrl, fileSize);
                }
            }
        </script>
        <dx:BootstrapUploadControl ID="UploadControlDefault" runat="server" ShowUploadButton="true" OnFileUploadComplete="UploadControl_FileUploadComplete">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClientSideEvents FileUploadComplete="onFileUploadComplete" FilesUploadStart="onFilesUploadStart" />
            <ValidationSettings MaxFileSize="4194304" AllowedFileExtensions=".jpg,.jpeg,.gif,.png" />
        </dx:BootstrapUploadControl>
        <%--BeginCollapse--%>
        <small>Allowed file extensions: .jpg, .jpeg, .gif, .png.</small>
        <br />
        <small>Maximum file size: 4 MB.</small>
        <%--EndCollapse--%>
        <script runat="server">
            protected void UploadControl_FileUploadComplete(object sender, FileUploadCompleteEventArgs e) {
                UploadedFile uploadedFile = e.UploadedFile;
                string fileName = uploadedFile.FileName;
                string resultExtension = Path.GetExtension(fileName);
                string resultFileName = Path.ChangeExtension(Path.GetRandomFileName(), resultExtension);
                string resultFileUrl = "~/Editors/UploadImages/" + resultFileName;
                string resultFilePath = MapPath(resultFileUrl);
                uploadedFile.SaveAs(resultFilePath);
                UploadingUtils.RemoveFileWithDelay(resultFileName, resultFilePath, 5);
                string url = ResolveClientUrl(resultFileUrl);
                var sizeInKilobytes = uploadedFile.ContentLength / 1024;
                string sizeText = sizeInKilobytes.ToString() + " KB";
                e.CallbackData = fileName + "|" + url + "|" + sizeText;
            }
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MultiFileSelection">
        <dx:BootstrapUploadControl ID="UploadControlMultiSelection" runat="server" ShowUploadButton="true" NullText="Select multiple files..."
            OnFileUploadComplete="UploadControl_FileUploadComplete">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClientSideEvents FileUploadComplete="onFileUploadComplete" FilesUploadStart="onFilesUploadStart" />
            <ValidationSettings MaxFileSize="4194304" AllowedFileExtensions=".jpg,.jpeg,.gif,.png" />
            <AdvancedModeSettings EnableMultiSelect="true" EnableFileList="true" />
        </dx:BootstrapUploadControl>
        <%--BeginCollapse--%>
        <small>Allowed file extensions: .jpg, .jpeg, .gif, .png.</small>
        <br />
        <small>Maximum file size: 4 MB.</small>
        <%--EndCollapse--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DragAndDrop">
        <dx:BootstrapUploadControl ID="UploadControlDragAndDrop" runat="server" ShowUploadButton="true"
            ShowClearFileSelectionButton="true" ShowProgressPanel="true" ShowTextBox="true"
            UploadMode="Advanced" OnFileUploadComplete="UploadControl_FileUploadComplete">
            <%--BeginHide--%>
            <CssClasses Control="ctrl-fixed-width-lg" />
            <%--EndHide--%>
            <ClientSideEvents FileUploadComplete="onFileUploadComplete" FilesUploadStart="onFilesUploadStart" />
            <ValidationSettings MaxFileSize="4194304" AllowedFileExtensions=".jpg,.jpeg,.gif,.png" />
            <AdvancedModeSettings EnableMultiSelect="true" EnableDragAndDrop="true" EnableFileList="true" />
        </dx:BootstrapUploadControl>
        <%--BeginCollapse--%>
        <small>Allowed file extensions: .jpg, .jpeg, .gif, .png.</small>
        <br />
        <small>Maximum file size: 4 MB.</small>
        <%--EndCollapse--%>
    </demo:BootstrapDemoItem>
</asp:Content>
