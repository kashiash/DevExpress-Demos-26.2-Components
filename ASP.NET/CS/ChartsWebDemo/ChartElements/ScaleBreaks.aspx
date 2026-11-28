<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ScaleBreaks" Codebehind="ScaleBreaks.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" >
        <SeriesSerializable>
            <dx:Series Name="Planets" LegendTextPattern="{A}: {V}">
                <Points>
                    <dx:SeriesPoint Values="0.06" ArgumentSerializable="Mercury"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.82" ArgumentSerializable="Venus"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="1" ArgumentSerializable="Earth"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.11" ArgumentSerializable="Mars"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="318" ArgumentSerializable="Jupiter"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="95" ArgumentSerializable="Saturn"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="14.6" ArgumentSerializable="Uranus"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="17.2" ArgumentSerializable="Neptune"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView ColorEach="True"></dx:SideBySideBarSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False"></BorderOptions>
        <Titles>
            <dx:ChartTitle Text="Mass of Planets in the Solar System"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Planets" VisibleInPanesSerializable="-1">
                    
                </AxisX>
                <AxisY Title-Text="Mass (Earth's)" Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True">
                    <AutoScaleBreaks Enabled="True" MaxCount="4"></AutoScaleBreaks>
                    
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <script type="text/javascript">
<!--
    function UpdateControlsState() {
        var enabled = checkShowScaleBreaks.GetChecked();
        spinMaxCount.SetEnabled(enabled);
        comboStyle.SetEnabled(enabled);
        spinSize.SetEnabled(enabled);
        comboColor.SetEnabled(enabled);
        buttonDefaultColor.SetEnabled(enabled && comboColor.GetColor() != null);
    }
    //-->
    </script>
    <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server">
        <ClientSideEvents ControlsInitialized="function(s, e) { UpdateControlsState(); }" />
    </dx:ASPxGlobalEvents>
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Scale Breaks Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Scale Breaks">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbShowScaleBreaks" runat="server" ClientInstanceName="checkShowScaleBreaks">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        UpdateControlsState();
                                        chart.PerformCallback(&quot;ShowScaleBreaks&quot;);                            
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Max Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="spnMaxCount" runat="server" MinValue="1" MaxValue="4" NumberType="Integer" ClientInstanceName="spinMaxCount">
                                    <ClientSideEvents ValueChanged="function(s, e) {chart.PerformCallback(&quot;ChangeMaxCount&quot;);}" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Style">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbStyle" runat="server" ClientInstanceName="comboStyle">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) {chart.PerformCallback(&quot;ChangeStyle&quot;);}" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="spnSize" runat="server" MinValue="-1" MaxValue="50" NumberType="Integer" ClientInstanceName="spinSize">
                                    <ClientSideEvents ValueChanged="function(s, e) {chart.PerformCallback(&quot;ChangeSize&quot;);}" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Color">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxColorEdit ID="ceColor" runat="server" AllowUserInput="False" ClientInstanceName="comboColor">
                                    <ClientSideEvents ValueChanged="function(s, e) {chart.PerformCallback(&quot;ChangeColor&quot;);}" />
                                </dx:ASPxColorEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton ID="btnDefaultColor" runat="server" Text="Restore Default Color" AutoPostBack="False" ClientInstanceName="buttonDefaultColor">
                                    <ClientSideEvents Click="function(s, e) {                
                                        comboColor.SetColor(null);
                                        UpdateControlsState();
                                        chart.PerformCallback(&quot;ResetColor&quot;);
                                    }" />
                                </dx:ASPxButton>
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
                                <dx:ASPxCheckBox ID="chbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;);}" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
