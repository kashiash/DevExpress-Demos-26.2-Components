<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.MSAjax_UpdatePanel" Codebehind="UpdatePanel.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style>
        .selectionInfo 
        {
            clear: left;
            padding-top: 24px;
            margin-bottom: 16px;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <asp:ScriptManager ID="ScriptManager" runat="server" />
    <asp:UpdatePanel ID="UpdatePanel" runat="server">
        <contenttemplate>
            <div style="float: left; padding-right: 10px">
                <dx:ASPxComboBox runat="server" ID="cbCountry" DataSourceID="CountriesDataSource" TextField="Country" AutoPostBack="true" SelectedIndex="0" Caption="Country" OnDataBound="cbCountry_DataBound" OnSelectedIndexChanged="cbCountry_SelectedIndexChanged" />
            </div>
            <div style="float: left">
                <dx:ASPxComboBox runat="server" ID="cbYear" AutoPostBack="true" SelectedIndex="0" Caption="Year" OnSelectedIndexChanged="cbYear_SelectedIndexChanged" />
            </div>
            <div class="selectionInfo">Total for selected invoices: <%=GetSelectedAmount() %></div>            
            <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="OrdersDataSource" KeyFieldName="OrderID" 
                OnCustomUnboundColumnData="grid_CustomUnboundColumnData" Width="100%" AutoGenerateColumns="False" EnableCallBacks="False">
                <Columns>
                    <dx:GridViewCommandColumn ShowSelectCheckbox="true" />
                    <dx:GridViewDataColumn FieldName="CompanyName" />
                    <dx:GridViewDataColumn FieldName="City" />
                    <dx:GridViewDataColumn FieldName="Region" />
                    <dx:GridViewDataColumn FieldName="OrderDate" />
                    <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal">
                        <FooterCellStyle ForeColor="Brown" />
                        <PropertiesTextEdit DisplayFormatString="c" />
                    </dx:GridViewDataTextColumn>
                </Columns>
                <Settings ShowGroupPanel="true" ShowFooter="true" />
                <SettingsBehavior ProcessSelectionChangedOnServer="true" />
                <TotalSummary>
                    <dx:ASPxSummaryItem FieldName="CompanyName" SummaryType="Count"/>
                    <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
                </TotalSummary>
            </dx:ASPxGridView>
            <br />
            <asp:UpdateProgress runat="server" ID="UpdateProgress" AssociatedUpdatePanelID="UpdatePanel" DisplayAfter="0" DynamicLayout="false">
                <ProgressTemplate>                    
                    <img alt="In progress..." src="Images/progress.gif" />
                </ProgressTemplate>
            </asp:UpdateProgress>
        </contenttemplate>
    </asp:UpdatePanel>
    <ef:EntityDataSource runat="server" ID="OrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" 
        CommandText="SELECT o.OrderID, o.OrderDate, o.ShipName as CompanyName, o.ShipCity as City, o.ShipRegion as Region, o.ShipCountry as Country,  Sum(d.Quantity * CAST(d.UnitPrice as System.Double) * (1 - d.Discount)) as Total From Orders AS o INNER JOIN OrderDetails AS d ON o.OrderID = d.OrderID WHERE o.ShipCountry=@Country and (Year(o.OrderDate) = @Year or @AllYears) Group By o.OrderID, o.OrderDate, o.ShipName, o.ShipCity, o.ShipRegion, o.ShipCountry">
        <CommandParameters>
            <asp:SessionParameter Name="Country" SessionField="Country" Type="String" DefaultValue="Argentina" />
            <asp:SessionParameter Name="Year" SessionField="Year" Type="int32" DefaultValue="1995" />
            <asp:SessionParameter Name="AllYears" SessionField="AllYears" Type="boolean" DefaultValue="true" />
        </CommandParameters>
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CountriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" Select="DISTINCT it.Country" OrderBy="it.Country" EntitySetName="Invoices" />
</asp:Content>
