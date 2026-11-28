<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.FileManager_AccessControl" Codebehind="AccessControl.aspx.vb" %>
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
            Property Role() As String
                Get
                    Dim currentValue = Convert.ToString(Session("FileManagerRole"))
                    Return If(String.IsNullOrEmpty(currentValue), "DefaultUser", currentValue)
                End Get
                Set(ByVal value As String)
                    FileManagerRoles.SettingsPermissions.Role = value
                    Session("FileManagerRole") = value
                End Set
            End Property
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                If IsCallback Then
                    System.Threading.Thread.Sleep(1000)
                End If
                FileManagerRoles.SettingsPermissions.Role = Role
                Dim rolesItem = TryCast(FileManagerRoles.SettingsToolbar.Items(0), BootstrapFileManagerToolbarCustomDropDownButton)
                TryCast(rolesItem.Items.FindByCommandName(Role), BootstrapFileManagerToolbarCustomButton).Checked = True
            End Sub
            Protected Sub FileManagerRoles_CustomCallback(ByVal sender As Object, ByVal e As DevExpress.Web.CallbackEventArgsBase)
                Role = e.Parameter.ToString()
            End Sub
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