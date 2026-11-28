<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.SeriesTitles" Codebehind="SeriesTitles.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" 
        RenderFormat="Svg"
        OnCustomDrawSeriesPoint="WebChartControl1_CustomDrawSeriesPoint"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        AlternateText="DevAV Sales Mix by Region chart."
        ToolTipEnabled="False"
        SeriesDataMember="Region" DataSourceID="chartDataSource">
        <SeriesTemplate  ArgumentDataMember="ProductCategory" ValueDataMembersSerializable="Sales" LegendTextPattern="{A}"
            LabelsVisibility="False">
            <ViewSerializable>
                <dx:PieSeriesView RuntimeExploding="False">
                    <Titles>
                        <dx:SeriesTitle></dx:SeriesTitle>
                    </Titles>
                </dx:PieSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:PieSeriesLabel DXFont="Tahoma, 8.25pt" TextPattern="${V:F1}M">
                </dx:PieSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>
        <Legend AlignmentHorizontal="Center" AlignmentVertical="BottomOutside" Direction="LeftToRight" MaxHorizontalPercentage="70"></Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="DevAV Sales Mix by Region"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:SimpleDiagram></dx:SimpleDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetSalesMixByRegion"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Series View">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbViewType" runat="server">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(&quot;ViewType&quot;); }" />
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
