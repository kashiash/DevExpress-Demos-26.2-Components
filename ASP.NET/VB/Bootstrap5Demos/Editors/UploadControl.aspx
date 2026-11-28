<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_UploadControl" Codebehind="UploadControl.aspx.vb" %>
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
            Protected Sub UploadControl_FileUploadComplete(ByVal sender As Object, ByVal e As FileUploadCompleteEventArgs)
                Dim uploadedFile As UploadedFile = e.UploadedFile
                Dim fileName As String = uploadedFile.FileName
                Dim resultExtension As String = Path.GetExtension(fileName)
                Dim resultFileName As String = Path.ChangeExtension(Path.GetRandomFileName(), resultExtension)
                Dim resultFileUrl As String = "~/Editors/UploadImages/" & resultFileName
                Dim resultFilePath As String = MapPath(resultFileUrl)
                uploadedFile.SaveAs(resultFilePath)
                UploadingUtils.RemoveFileWithDelay(resultFileName, resultFilePath, 5)
                Dim url As String = ResolveClientUrl(resultFileUrl)
                Dim sizeInKilobytes = uploadedFile.ContentLength / 1024
                Dim sizeText As String = sizeInKilobytes.ToString() & " KB"
                e.CallbackData = fileName & "|" & url & "|" & sizeText
            End Sub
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