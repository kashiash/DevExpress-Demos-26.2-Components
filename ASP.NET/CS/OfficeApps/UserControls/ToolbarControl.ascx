<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.UserControls_WebUserControl" Codebehind="ToolbarControl.ascx.cs" %>
<div>
    <script type="text/javascript">
        var actionNames = ['markAsRead', 'markAsUnread', 'delete'];
        function isActionItem(item) {
             return actionNames.indexOf(item.name) > -1;
        }
        ControlHandlers.onToolbarAppsSelectorInit = function(s, e) {
            var selectedItem = s.GetSelectedItem();
            if(!isActionItem(selectedItem))
                selectedItem.SetEnabled(false);
        };
        ControlHandlers.onToolbarAppsSelectorItemClick = function(s, e) {
            if(isActionItem(s.GetSelectedItem()))
                ControlHandlers.onMailToolbarItemClick(s, e);
        };
    </script>
    <dx:ASPxMenu ID="ToolbarMenu" runat="server" ShowAsToolbar="true" SeparatorColor="Transparent"
        ClientInstanceName="toolbarAppsSelector" Width="100%" HorizontalAlign="Justify" CssClass="apps-selector-menu" SeparatorCssClass="menu-separator" AllowSelectItem="true" OnInit="ToolbarMenu_Init">
        <ItemImage Height="24" Width="24" />
        <ItemStyle CssClass="menu-item" />
        <ClientSideEvents Init="ControlHandlers.onToolbarAppsSelectorInit" ItemClick="ControlHandlers.onToolbarAppsSelectorItemClick" />
        <Items>
            <dx:MenuItem ToolTip="Mail" Name="Mail">
                <Image Url="~/Content/Icons/bar-mail.svg" UrlDisabled="~/Content/Icons/bar-mail-selected.svg" UrlHottracked="~/Content/Icons/bar-mail-hottracked.svg" />
            </dx:MenuItem>
            <dx:MenuItem ToolTip="Calendar" Name="Calendar">
                <Image Url="~/Content/Icons/bar-calendar.svg" UrlDisabled="~/Content/Icons/bar-calendar-selected.svg" UrlHottracked="~/Content/Icons/bar-calendar-hottracked.svg" />
            </dx:MenuItem>
            <dx:MenuItem ToolTip="Contacts" Name="Contacts">
                <Image Url="~/Content/Icons/bar-contacts.svg" UrlDisabled="~/Content/Icons/bar-contacts-selected.svg" UrlHottracked="~/Content/Icons/bar-contacts-hottracked.svg" />
            </dx:MenuItem>
            <dx:MenuItem ToolTip="Documents" Name="Documents">
                <Image Url="~/Content/Icons/bar-docs.svg" UrlDisabled="~/Content/Icons/bar-docs-selected.svg" UrlHottracked="~/Content/Icons/bar-docs-hottracked.svg" />
            </dx:MenuItem>
            <dx:MenuItem ToolTip="Mark selected as read" Name="markAsRead" ClientVisible="false">
                <Image Url="~/Content/Icons/mail/toolbar-read.svg" UrlHottracked="~/Content/Icons/mail/toolbar-read-hottracked.svg" />
            </dx:MenuItem>
            <dx:MenuItem ToolTip="Mark selected as unread" Name="markAsUnread" ClientVisible="false">
                <Image Url="~/Content/Icons/mail/toolbar-unread.svg" UrlHottracked="~/Content/Icons/mail/toolbar-unread-hottracked.svg" />
            </dx:MenuItem>
            <dx:MenuItem ToolTip="Delete selected" Name="delete" ClientVisible="false">
                <Image Url="~/Content/Icons/mail/toolbar-delete.svg" UrlHottracked="~/Content/Icons/mail/toolbar-delete-hottracked.svg" />
            </dx:MenuItem>
        </Items>
    </dx:ASPxMenu>
</div>
