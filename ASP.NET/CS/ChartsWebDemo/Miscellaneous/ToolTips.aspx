<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ToolTips" Codebehind="ToolTips.aspx.cs" %>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        div[class*="dxchartsuiTooltip"] {
            padding: 8px;
        }
        div[class*="dxchartsuiTooltip"] img {
            width: 90px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="480px"
        Width="700px" ClientInstanceName="chart" SeriesDataMember="LastName"
        DataSourceID="AccessDataSource1"
        OnBoundDataChanged="WebChartControl1_BoundDataChanged"
        OnCustomCallback="WebChartControl1_CustomCallback"
        CrosshairEnabled="False" ToolTipEnabled="True" RenderFormat="Svg">
        <SeriesTemplate ArgumentDataMember="OrderDate" ArgumentScaleType="DateTime" ToolTipHintDataMember="FirstName" ToolTipPointPattern="<div style='margin-left:8px;'>Name: {HINT} {S}&lt;br /&gt;&lt;br /&gt;Year: {A:yyyy}&lt;br /&gt;Total sales: {V}</div>">
            <ViewSerializable>
                <dx:SideBySideBarSeriesView></dx:SideBySideBarSeriesView>
            </ViewSerializable>
            <DateTimeSummaryOptions SummaryFunction="SUM([Freight])" />
            <LabelSerializable>
                <dx:SideBySideBarSeriesLabel ResolveOverlappingMode="Default"></dx:SideBySideBarSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <Legend Visibility="False"></Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Sales Volume by Year"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Date" VisibleInPanesSerializable="-1">
                    <DateTimeScaleOptions MeasureUnit="Year" GridAlignment="Year" />                     
                    <Label TextPattern="{A:yyyy}">
                    </Label>
                </AxisX>
                <AxisY Title-Text="Thousands of Dollars" Title-Visibility="True" VisibleInPanesSerializable="-1">
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:AccessDataSource ID="AccessDataSource1" runat="server" DataFile="~/App_Data/nwind.mdb"
        SelectCommand="SELECT Orders.OrderDate, Orders.Freight, Employees.LastName, Employees.FirstName, Employees.Photo FROM (Orders INNER JOIN Employees ON Orders.EmployeeID = Employees.EmployeeID)">
    </asp:AccessDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Tool Tip Settings">
                <Items>
                     <dx:LayoutItem Caption="Opening Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbOpenMode" runat="server" ValueType="System.String" ClientInstanceName="cbOpenMode" >
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;OpenMode&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbPosition" runat="server" ValueType="System.String" ClientInstanceName="cbPosition" >
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Position&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
