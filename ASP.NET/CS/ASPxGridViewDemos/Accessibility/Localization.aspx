<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Accessibility_Localization" meta:resourcekey="PageResource1" Codebehind="Localization.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <script type="text/javascript">
        function LanguageComboBox_SelectedIndexChanged(s, e) {
            ASPxClientUtils.SetCookie("DXCurrentLanguage", s.GetValue());
        }
    </script>
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="LanguageComboBox" runat="server" AutoPostBack="True">
                <Items>
                    <dx:ListEditItem Text="English" Value="en" meta:resourcekey="ListEditItemResource1" />
                    <dx:ListEditItem Text="Deutsch" Value="de" meta:resourcekey="ListEditItemResource2" />
                </Items>
                <ClientSideEvents SelectedIndexChanged="LanguageComboBox_SelectedIndexChanged" />
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="DemoDataSource1" KeyFieldName="EmployeeID" AutoGenerateColumns="False" Width="100%">
        <Columns>
            <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowEditButton="true" />
            <dx:GridViewDataTextColumn FieldName="FirstName" meta:resourcekey="GridViewDataTextColumnResource1">
                <EditFormSettings VisibleIndex="0" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataColumn FieldName="LastName" meta:resourcekey="GridViewDataColumnResource1">
                <EditFormSettings VisibleIndex="1" />
            </dx:GridViewDataColumn>
            <dx:GridViewDataColumn FieldName="HomePhone" meta:resourcekey="GridViewDataColumnResource2">
                <EditFormSettings VisibleIndex="2" />
            </dx:GridViewDataColumn>
            <dx:GridViewDataColumn FieldName="BirthDate" meta:resourcekey="GridViewDataColumnResource3">
                <EditFormSettings VisibleIndex="3" />
            </dx:GridViewDataColumn>
            <dx:GridViewDataColumn FieldName="HireDate" meta:resourcekey="GridViewDataColumnResource4">
                <EditFormSettings VisibleIndex="4" />
            </dx:GridViewDataColumn>
        </Columns>
        <Settings ShowGroupPanel="true" ShowFilterRow="true" ShowFilterRowMenu="true" />
        <SettingsEditing EditFormColumnCount="3" />
        <SettingsPager PageSize="5" PageSizeItemSettings-Visible="true" PageSizeItemSettings-ShowAllItem="true" />
    </dx:ASPxGridView>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" DataSourceID="EmployeesDataSource" IdentityKey="EmployeeID" />
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" EnableInsert="true" EnableUpdate="true" />
</asp:Content>
