<%@ Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Customization_Toolbar" Codebehind="Toolbar.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {
            if(e.item.name == "All" || e.item.name == "Distinct")
                e.processOnServer = true;
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxVerticalGrid runat="server" ID="VerticalGrid" Width="100%" OnToolbarItemClick="VerticalGrid_ToolbarItemClick">
        <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
        <Toolbars>
            <dx:VerticalGridToolbar>
                <Items>
                    <dx:VerticalGridToolbarItem GroupName="View" Name="All" Text="Display all" Checked="true" />
                    <dx:VerticalGridToolbarItem GroupName="View" Name="Distinct" Text="Display differences" />
                    <dx:VerticalGridToolbarItem Command="ShowFilterEditor" BeginGroup="true" />
                    <dx:VerticalGridToolbarItem Command="ShowSearchPanel" BeginGroup="true" />
                </Items>
            </dx:VerticalGridToolbar>
        </Toolbars>
        <Rows>
            <dx:VerticalGridImageRow FieldName="PhotoUrl" Caption="Photo">
                <PropertiesImage ImageHeight="180" />
            </dx:VerticalGridImageRow>
            <dx:VerticalGridDataRow FieldName="Model" RecordStyle-HorizontalAlign="Center" />
            <dx:VerticalGridTextRow FieldName="Power" Caption="Power, MW" RecordStyle-HorizontalAlign="Center" />
            <dx:VerticalGridTextRow FieldName="Impedance" Caption="Impendance, ohms" RecordStyle-HorizontalAlign="Center" />
            <dx:VerticalGridCheckRow FieldName="Wireless" />
            <dx:VerticalGridCheckRow FieldName="Bluetooth" />
            <dx:VerticalGridCheckRow FieldName="SoundIsolating" />
            <dx:VerticalGridCheckRow FieldName="WaterResistant" />
            <dx:VerticalGridCheckRow FieldName="PhoneControl" />
            <dx:VerticalGridCheckRow FieldName="InLineVolumeControl" />
            <dx:VerticalGridCheckRow FieldName="CarryingCase" />
            <dx:VerticalGridCheckRow FieldName="BuiltInMicrophone" />
        </Rows>
        <Settings ShowCategoryIndents="false" HeaderAreaWidth="180" VerticalScrollableHeight="600" />
    </dx:ASPxVerticalGrid>
</asp:Content>
