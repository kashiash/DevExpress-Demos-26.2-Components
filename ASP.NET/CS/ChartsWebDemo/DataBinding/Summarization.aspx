<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Summarization" Codebehind="Summarization.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        DataSourceID="AccessDataSource1" ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" OnCallbackStateLoad="WebChartControl1_CallbackStateLoad">
        <SeriesSerializable>
            <dx:Series Name="Quantity" ArgumentDataMember="CategoryName" LegendTextPattern="{A:F2}">
                <qualitativesummaryoptions summaryfunction="SUM([Sum])" />
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView ColorEach="True"></dx:SideBySideBarSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:SideBySideBarSeriesLabel LineLength="20" TextPattern="{V:N0}">
                    </dx:SideBySideBarSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="" DXFont="Tahoma, 14pt"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Categories" VisibleInPanesSerializable="-1">
                    <Label Staggered="True"></Label>                    
                </AxisX>
                <AxisY Title-Text="Volume (USD)" Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True">                    
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:AccessDataSource ID="AccessDataSource1" runat="server" DataFile="~/App_Data/nwind.mdb"
        SelectCommand="SELECT  Categories.CategoryName, [Order Details].Quantity, [Order Details].UnitPrice, [Order Details].Quantity * [Order Details].UnitPrice AS [Sum]&#13;&#10;FROM  ((Categories INNER JOIN&#13;&#10; Products ON Categories.CategoryID = Products.CategoryID) INNER JOIN&#13;&#10;  [Order Details] ON Products.ProductID = [Order Details].ProductID)">
    </asp:AccessDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Data Settings">
                <Items>
                     <dx:LayoutItem Caption="Summary Function">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxComboBox ID="cbSummaryFunction" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;SummaryFunction&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
