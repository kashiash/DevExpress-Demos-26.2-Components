<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.GridEditing_Validation" Codebehind="Validation.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="ObjectDataSource1" KeyFieldName="Id" 
        AutoGenerateColumns="False" Width="100%" OnHtmlRowPrepared="grid_HtmlRowPrepared"
        OnRowValidating="grid_RowValidating" OnStartRowEditing="grid_StartRowEditing"
        OnCellEditorInitialize="grid_CellEditorInitialize">
        <Columns>
            <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowEditButton="true" />
            <dx:GridViewDataTextColumn Caption="First Name" FieldName="FirstName" />
            <dx:GridViewDataTextColumn Caption="Last Name" FieldName="LastName" />
            <dx:GridViewDataTextColumn Caption="Age" FieldName="Age" VisibleIndex="3" PropertiesTextEdit-MaskSettings-Mask="99" />
            <dx:GridViewDataTextColumn Caption="E-mail" FieldName="Email" Settings-AllowEllipsisInText="true" />
            <dx:GridViewDataDateColumn Caption="Arrival Date" FieldName="ArrivalDate" />
        </Columns>
        <EditFormLayoutProperties>
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
        </EditFormLayoutProperties>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" DataObjectTypeName="InMemoryPerson"
        SelectMethod="GetList" TypeName="DevExpress.Web.Demos.InMemoryPersonProvider" UpdateMethod="Update" InsertMethod="Insert" />
</asp:Content>
