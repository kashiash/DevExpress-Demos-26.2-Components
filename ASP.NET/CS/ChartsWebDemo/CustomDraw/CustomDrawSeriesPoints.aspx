<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.CustomDrawSeriesPoints" Codebehind="CustomDrawSeriesPoints.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" OnCustomDrawSeriesPoint="WebChartControl1_CustomDrawSeriesPoint"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        AlternateText="The Random Points chart." CrosshairEnabled="False"
        ToolTipEnabled="False" RenderFormat="Svg">
        <SeriesSerializable>
            <dx:Series Name="Series 1">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView>
                        <FillStyle FillMode="Gradient" />
                    </dx:SideBySideBarSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:SideBySideBarSeriesLabel TextPattern="{V:F1}">
                    </dx:SideBySideBarSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend Visibility="False"></Legend>
        <BorderOptions Visibility="False" />
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Arguments" VisibleInPanesSerializable="-1">
                    
                </AxisX>
                <AxisY Title-Text="Values" VisibleInPanesSerializable="-1" Interlaced="True">
                    <Strips>
                        <dx:Strip Color="255, 181, 181" ShowAxisLabel="True" Name="High">
                            <MinLimit AxisValueSerializable="2"></MinLimit>
                            <MaxLimit AxisValueSerializable="3"></MaxLimit>
                            <FillStyle FillMode="Gradient">
                                <OptionsSerializable>
                                    <dx:RectangleGradientFillOptions></dx:RectangleGradientFillOptions>
                                </OptionsSerializable>
                            </FillStyle>
                        </dx:Strip>
                        <dx:Strip Color="255, 220, 113" ShowAxisLabel="True" Name="Middle">
                            <MinLimit AxisValueSerializable="1"></MinLimit>
                            <MaxLimit AxisValueSerializable="2"></MaxLimit>
                            <FillStyle FillMode="Gradient">
                                <OptionsSerializable>
                                    <dx:RectangleGradientFillOptions></dx:RectangleGradientFillOptions>
                                </OptionsSerializable>
                            </FillStyle>
                        </dx:Strip>
                        <dx:Strip Color="192, 227, 125" ShowAxisLabel="True" Name="Low">
                            <MinLimit AxisValueSerializable="0"></MinLimit>
                            <MaxLimit AxisValueSerializable="1"></MaxLimit>
                            <FillStyle FillMode="Gradient">
                                <OptionsSerializable>
                                    <dx:RectangleGradientFillOptions></dx:RectangleGradientFillOptions>
                                </OptionsSerializable>
                            </FillStyle>
                        </dx:Strip>
                    </Strips>                    
                    <WholeRange MinValueSerializable="0" MaxValueSerializable="3" autosidemargins="False" sidemarginsvalue="0.0" />
                    <NumericScaleOptions AutoGrid="False" GridSpacing="75"/>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Custom Points Draw">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbCustomDraw" runat="server" OnCheckedChanged="cbCustomDraw_CheckedChanged">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;CustomDraw&quot;); }" />
                                </dx:ASPxCheckBox>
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
            <dx:LayoutItem ShowCaption="False">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <div style="text-align: center;padding:12px 0px;">
                            <dx:ASPxButton ID="btnCreateBars" runat="server" Text="Create&nbsp;Bars" AutoPostBack="false" style="width:auto;">
                                <ClientSideEvents Click="function(s, e) { chart.PerformCallback(&quot;CreateBars&quot;); }" />
                            </dx:ASPxButton>
                        </div>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
