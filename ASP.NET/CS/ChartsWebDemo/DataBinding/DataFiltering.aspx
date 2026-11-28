<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DataFiltering" Codebehind="DataFiltering.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxRoundPanel ID="fp" runat="server" HeaderText="Filter" Width="700px">
        <PanelCollection>
            <dx:PanelContent ID="PanelContent1" runat="server">
                <dx:ASPxFilterControl ID="filter" runat="server" Width="100%" ClientInstanceName="filter" ViewMode="VisualAndText" Theme="MaterialCompactOrange">
                    <ClientSideEvents Applied="function(s, e) { chart.PerformCallback(&quot;FILTER:&quot; + e.filterExpression);}" />
                </dx:ASPxFilterControl>
                <div style="text-align: right">
                    <dx:ASPxButton runat="server" ID="btnApply" Text="Apply" AutoPostBack="false" UseSubmitBehavior="false"
                         Width="80px" style="margin: 12px 1em auto auto;" Theme="MaterialCompactOrange">
                        <ClientSideEvents Click="function() { filter.Apply(); }" />
                    </dx:ASPxButton>
                </div>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxRoundPanel>
    <br/>
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" 
        RenderFormat="Svg"
        ClientInstanceName="chart" ToolTipEnabled="False"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True"
        DataSourceID="chartDataSource" SeriesDataMember="Company">
        <SeriesTemplate  ArgumentDataMember="Year" ValueDataMembersSerializable="Sales"
            CrosshairLabelPattern="{S}: {V:$0.00}M" argumentscaletype="Qualitative" filterstring="[Year] &gt;= 2014">
            <ViewSerializable>
                <dx:SideBySideBarSeriesView />
            </ViewSerializable>
        </SeriesTemplate>
        <Legend Direction="LeftToRight" alignmenthorizontal="Center" alignmentvertical="BottomOutside" />
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Market Share Over Time" />
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram >
                <AxisX VisibleInPanesSerializable="-1" />
                <AxisY Title-Text="Sales, millions of USD" Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True" />
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetBranchesSales" />
</asp:Content>
