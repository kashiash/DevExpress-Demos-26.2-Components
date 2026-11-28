<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.DataBinding_XPOLargeDB" EnableSessionState="ReadOnly" Codebehind="XPOLargeDB.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        var start;
        function grid_Init(s, e) {
            grid.Refresh();
        }
        function grid_BeginCallback(s, e) {
            start = new Date();
            ClientCommandLabel.SetText(e.command);
            ClientTimeLabel.SetText("working...");
        }
        function grid_EndCallback(s, e) {
            ClientTimeLabel.SetText(new Date() - start);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:CreateDatabaseControl runat="server" ID="CreateDatabaseControl" TableKey="GeneratedEmailTable" />
    <div runat="server" id="GridContainer">
        <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="XpoDataSource1"
            KeyFieldName="ID" Width="100%" AutoGenerateColumns="False" OnCustomColumnDisplayText="grid_CustomColumnDisplayText" OnSummaryDisplayText="grid_SummaryDisplayText">
            <Columns>
                <dx:GridViewDataTextColumn FieldName="From" Width="200px" />                
                <dx:GridViewDataTextColumn FieldName="Subject" />                                    
                <dx:GridViewDataDateColumn FieldName="Sent" Width="100px" />
                <dx:GridViewDataCheckColumn Caption="Attachment?" FieldName="HasAttachment" Width="100px" />                
                <dx:GridViewDataTextColumn FieldName="Size" Width="80px">
                    <Settings AllowAutoFilter="false" />                    
                </dx:GridViewDataTextColumn>                
            </Columns>
            <Settings ShowFilterRow="true" ShowFilterRowMenu="true" ShowGroupPanel="true" ShowFooter="true" />
            <SettingsPager>
                <PageSizeItemSettings Visible="true" Items="10, 20, 50" />
            </SettingsPager>
            <SettingsDataSecurity AllowInsert="false" AllowEdit="false" AllowDelete="false" />
            <ClientSideEvents Init="grid_Init" BeginCallback="grid_BeginCallback" EndCallback="grid_EndCallback" />            
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="Size" SummaryType="Sum" />                
            </TotalSummary>            
            <GroupSummary>
                <dx:ASPxSummaryItem SummaryType="Count" />
            </GroupSummary>
        </dx:ASPxGridView>
    </div>
    <dx:XpoDataSource ID="XpoDataSource1" runat="server" ServerMode="true" TypeName="DevExpress.Web.Demos.XpoEmailEntity" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Test Results">
                <Items>
                    <dx:LayoutItem Caption="Command:">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ClientInstanceName="ClientCommandLabel" Text="..." />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Time taken (ms):">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxLabel runat="server" ClientInstanceName="ClientTimeLabel" Text="..." />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
