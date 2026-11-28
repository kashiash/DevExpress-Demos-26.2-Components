<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Customization_Toolbar" Codebehind="Toolbar.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server" >
    <style>
        .title
        {
            width: 100%;
            text-align: left;
            font-size: 1.2em;
            margin-right: 30px;
        }
        .mailbox .dxm-item:first-child
        {
            vertical-align: middle;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxTreeList ID="TreeList" runat="server" AutoGenerateColumns="false" Width="100%" DataSourceID="NewsGroupDataSource"
        KeyFieldName="ID" ParentFieldName="ParentID" OnBeforeGetCallbackResult="TreeList_BeforeGetCallbackResult" OnNodeInserting="TreeList_NodeInserting" CssClass="mailbox">
        <Columns>
            <dx:TreeListTextColumn FieldName="From">
                <EditFormSettings VisibleIndex="0" Visible="False" />
            </dx:TreeListTextColumn>
            <dx:TreeListTextColumn FieldName="Subject">
                 <EditFormSettings VisibleIndex="1" />
            </dx:TreeListTextColumn>
            <dx:TreeListMemoColumn FieldName="Text" Caption="Message" AllowEllipsisInText="True">
                <EditFormSettings VisibleIndex="2" Visible="true" />
                <PropertiesMemo Rows="6" />
                <EditFormCaptionStyle VerticalAlign="top" />
            </dx:TreeListMemoColumn>
            <dx:TreeListDateTimeColumn FieldName="DateCreated" CellStyle-HorizontalAlign="Right" HeaderStyle-HorizontalAlign="Right">
                <PropertiesDateEdit DisplayFormatString="t" />
                <EditFormSettings Visible="False" />
            </dx:TreeListDateTimeColumn>
        </Columns>
        <Toolbars>
            <dx:TreeListToolbar Enabled="true" Position="Top" ItemAlign="Justify">
                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                <Items>
                    <dx:TreeListToolbarItem ItemStyle-CssClass="toolbar-title" ItemStyle-Width="100%">
                        <Template>
                            <div class="title">
                                <span>Mailbox</span>
                            </div>
                        </Template>
                    </dx:TreeListToolbarItem>
                    <dx:TreeListToolbarItem Command="NewRoot" BeginGroup="true" Image-IconID="mail_newmail_16x16office2013" />
                    <dx:TreeListToolbarItem Command="New" Image-IconID="mail_send_16x16office2013" />
                    <dx:TreeListToolbarItem Command="Update" />
                    <dx:TreeListToolbarItem Command="Cancel" />
                    <dx:TreeListToolbarItem Command="Delete" BeginGroup="true" Image-IconID="edit_delete_16x16office2013" />
                    <dx:TreeListToolbarItem Command="Refresh" BeginGroup="true" Image-IconID="actions_refresh_16x16office2013" />
                </Items>
            </dx:TreeListToolbar>
        </Toolbars>
        <SettingsText ToolbarNew="Reply" ToolbarNewRoot="New Email" />
        <SettingsEditing Mode="EditFormAndDisplayNode" EditFormColumnCount="1" ConfirmDelete="true" AllowRecursiveDelete="true" />
        <SettingsBehavior AllowFocusedNode="true" />
    </dx:ASPxTreeList>
    <asp:ObjectDataSource ID="NewsGroupDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Threads"
        TypeName="DevExpress.Web.Demos.NewsGroupDataProvider" DeleteMethod="Delete" InsertMethod="Insert" SelectMethod="Select" />
</asp:Content>
