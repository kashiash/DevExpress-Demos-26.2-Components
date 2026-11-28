<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.GridEditing_EditModes" Codebehind="EditModes.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="ddlEditMode" AutoPostBack="true" Width="200"
                OnSelectedIndexChanged="ddlEditMode_SelectedIndexChanged" Caption="Edit Mode">
                <RootStyle CssClass="OptionsBottomMargin" />
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="DemoDataSource1" KeyFieldName="CustomerID" Width="100%" EnableRowsCache="False">
        <Columns>
            <dx:GridViewCommandColumn ShowEditButton="true" />
            <dx:GridViewDataColumn FieldName="ContactName" />
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Region" />
            <dx:GridViewDataColumn FieldName="Country" />
        </Columns>
        <SettingsDataSecurity AllowInsert="false" />
        <EditFormLayoutProperties>
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
        </EditFormLayoutProperties>
        <SettingsPopup>
            <EditForm Width="600">
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768"  />
            </EditForm>
        </SettingsPopup>
    </dx:ASPxGridView>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="CustomerID" DataSourceID="CustomersDataSource" />
    <ef:EntityDataSource runat="server" ID="CustomersDataSource"
        ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True"
        EntitySetName="Customers" />
</asp:Content>
