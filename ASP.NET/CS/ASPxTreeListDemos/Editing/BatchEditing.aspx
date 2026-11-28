<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Editing_BatchEditing" Codebehind="BatchEditing.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" Runat="Server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="EditModeCombo" AutoPostBack="true" SelectedIndex="0" Caption="Edit mode">
                <Items>
                    <dx:ListEditItem Value="Cell" />
                    <dx:ListEditItem Value="Row" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="StartEditActionCombo" AutoPostBack="true" SelectedIndex="2" Caption="Start edit action">
                <Items>
                    <dx:ListEditItem Value="Click" />
                    <dx:ListEditItem Value="DblClick" />
                    <dx:ListEditItem Value="FocusedCellClick" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="Server">
    
    <%--start highlighted block--%>
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="false" Width="100%" OnNodeInserted="treeList_NodeInserted"
        DataSourceID="dataSource" KeyFieldName="ID" ParentFieldName="ParentID">
        <Settings GridLines="Both" />
        <SettingsEditing Mode="Batch" AllowRecursiveDelete="true" />
        <Toolbars>
            <dx:TreeListToolbar ItemAlign="Right" Position="Bottom">
                <Items>
                    <dx:TreeListToolbarItem Command="Update"></dx:TreeListToolbarItem>
                    <dx:TreeListToolbarItem Command="Cancel"></dx:TreeListToolbarItem>
                </Items>
            </dx:TreeListToolbar>
        </Toolbars>
        <Columns>
            <dx:TreeListTextColumn FieldName="From">
                <PropertiesTextEdit>
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="True"></ValidationSettings>
                </PropertiesTextEdit>
            </dx:TreeListTextColumn>
            <dx:TreeListTextColumn FieldName="Subject">
                <PropertiesTextEdit>
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="True"></ValidationSettings>
                </PropertiesTextEdit>
            </dx:TreeListTextColumn>
            <dx:TreeListDateTimeColumn FieldName="DateCreated">
                <PropertiesDateEdit>
                    <ValidationSettings Display="Dynamic" RequiredField-IsRequired="True"></ValidationSettings>
                </PropertiesDateEdit>
            </dx:TreeListDateTimeColumn>
            <dx:TreeListCheckColumn FieldName="HasAttachment">
            </dx:TreeListCheckColumn>
            <dx:TreeListCommandColumn ShowNewButtonInHeader="true">
                <NewButton Visible="true" />
                <DeleteButton Visible="true"></DeleteButton>
            </dx:TreeListCommandColumn>
        </Columns>
    </dx:ASPxTreeList>
    <%--end highlighted block--%>
    <asp:ObjectDataSource ID="dataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Threads"
        TypeName="DevExpress.Web.Demos.NewsGroupDataProvider" DeleteMethod="Delete" InsertMethod="Insert"
        SelectMethod="Select" UpdateMethod="Update">
        <UpdateParameters>
            <asp:Parameter Name="ParentID" />
            <asp:Parameter Name="From" />
            <asp:Parameter Name="Subject" />
            <asp:Parameter Name="Text" />
            <asp:Parameter Name="DateCreated" />
            <asp:Parameter Name="HasAttachment" />
        </UpdateParameters>
    </asp:ObjectDataSource>
</asp:Content>
