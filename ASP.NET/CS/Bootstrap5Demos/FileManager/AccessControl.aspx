<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.FileManager_AccessControl" Codebehind="AccessControl.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="AccessPermissions">
        <dx:BootstrapFileManager runat="server" ID="FileManagerAccessPermissions" Height="480px">
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <SettingsFileList>
                <ThumbnailsViewSettings ThumbnailWidth="48" ThumbnailHeight="48" />
            </SettingsFileList>
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <SettingsToolbar ShowPath="false" />
            <SettingsBreadcrumbs Visible="true" />
            <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails" />
            <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowCopy="true" AllowRename="true"
                AllowDownload="true" TemporaryFolder="~/Content/FileManager/Temp" />
            <SettingsPermissions>
                <AccessRules>
                    <dx:FileManagerFolderAccessRule Path="" Edit="Deny" />
                    <dx:FileManagerFolderAccessRule Path="Images" EditContents="Allow" />
                    <dx:FileManagerFileAccessRule PathPattern="System\PasswordList.txt" Download="Deny" /> 
                </AccessRules>
            </SettingsPermissions>
        </dx:BootstrapFileManager>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Roles">
        <script runat="server">
            string Role {
                get {
                    var currentValue = Convert.ToString(Session["FileManagerRole"]);
                    return string.IsNullOrEmpty(currentValue) ? "DefaultUser" : currentValue; }
                set {
                    FileManagerRoles.SettingsPermissions.Role = value;
                    Session["FileManagerRole"] = value;
                }
            }
            protected void Page_Load(object sender, EventArgs e) {
                if(IsCallback)
                    System.Threading.Thread.Sleep(1000);
                FileManagerRoles.SettingsPermissions.Role = Role;
                var rolesItem = FileManagerRoles.SettingsToolbar.Items[0] as BootstrapFileManagerToolbarCustomDropDownButton;
                (rolesItem.Items.FindByCommandName(Role) as BootstrapFileManagerToolbarCustomButton).Checked = true;
            }
            protected void FileManagerRoles_CustomCallback(object sender, DevExpress.Web.CallbackEventArgsBase e) {
                Role = e.Parameter.ToString();
            }
        </script>
        <script type="text/javascript">
            function onCustomCommand(s, e) {
                if(e.commandName && e.commandName.length)
                    s.PerformCallback(e.commandName);
            }
        </script>
        <dx:BootstrapFileManager runat="server" ID="FileManagerRoles" Height="500px" OnCustomCallback="FileManagerRoles_CustomCallback">
            <%--BeginHide--%>
            <CssClasses FolderContainer="fm-folders-demo" />
            <%--EndHide--%>
            <SettingsFileList>
                <ThumbnailsViewSettings ThumbnailWidth="48" ThumbnailHeight="48" />
            </SettingsFileList>
            <SettingsAdaptivity Enabled="true" CollapseFolderContainerAtWindowInnerWidth="991" />
            <SettingsBreadcrumbs Visible="true" />            
            <Settings RootFolder="~/Content/FileManager/Files" ThumbnailFolder="~/Content/FileManager/Thumbnails" />
            <SettingsEditing AllowCreate="true" AllowDelete="true" AllowMove="true" AllowRename="true" />
            <ClientSideEvents CustomCommand="onCustomCommand" />
            <SettingsPermissions>
                <AccessRules>
                    <dx:FileManagerFolderAccessRule Path="" Edit="Deny" />
                    <dx:FileManagerFileAccessRule PathPattern="*.xml" Edit="Deny" />
                    <dx:FileManagerFolderAccessRule Path="System" Browse="Deny" />                
                    <dx:FileManagerFolderAccessRule Path="Documents" Role="DocumentManager" EditContents="Allow" />                
                    <dx:FileManagerFolderAccessRule Path="" Role="MediaModerator" Upload="Deny" />
                    <dx:FileManagerFolderAccessRule Path="Music" Role="MediaModerator" EditContents="Allow" />
                    <dx:FileManagerFolderAccessRule Path="Music" Role="MediaModerator" Upload="Allow" />
                    <dx:FileManagerFolderAccessRule Path="Video" Role="MediaModerator" EditContents="Allow" />        
                    <dx:FileManagerFolderAccessRule Path="Video" Role="MediaModerator" Upload="Allow" />        
                    <dx:FileManagerFolderAccessRule Role="Administrator" Edit="Allow" />
                    <dx:FileManagerFolderAccessRule Role="Administrator" Browse="Allow" />
                </AccessRules>
            </SettingsPermissions>
            <SettingsToolbar ShowPath="false">
                <Items>
                    <dx:BootstrapFileManagerToolbarCustomDropDownButton IconCssClass="fa fa-user" Tooltip="Role">
                        <Items>
                            <dx:BootstrapFileManagerToolbarCustomButton GroupName="Roles" Text="Default User" CommandName="DefaultUser" />
                            <dx:BootstrapFileManagerToolbarCustomButton GroupName="Roles" Text="Document Manager" CommandName="DocumentManager" />
                            <dx:BootstrapFileManagerToolbarCustomButton GroupName="Roles" Text="Media Moderator" CommandName="MediaModerator" />
                            <dx:BootstrapFileManagerToolbarCustomButton GroupName="Roles" Text="Administrator" CommandName="Administrator" />
                        </Items>
                    </dx:BootstrapFileManagerToolbarCustomDropDownButton>
                    <%--BeginCollapse--%>
                    <dx:BootstrapFileManagerToolbarCreateButton />
                    <dx:BootstrapFileManagerToolbarRenameButton />
                    <dx:BootstrapFileManagerToolbarMoveButton />
                    <dx:BootstrapFileManagerToolbarCopyButton />
                    <dx:BootstrapFileManagerToolbarDeleteButton />
                    <dx:BootstrapFileManagerToolbarRefreshButton />
                    <%--EndCollapse--%>
                </Items>
            </SettingsToolbar>
        </dx:BootstrapFileManager>
    </demo:BootstrapDemoItem>
</asp:Content>
