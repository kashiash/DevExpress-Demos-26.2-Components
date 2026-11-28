<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bar3DSeries" Codebehind="Bar3DSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        OnCustomCallback="WebChartControl1_CustomCallback" ClientInstanceName="chart" CrosshairEnabled="True"
        SeriesDataMember="Year" DataSourceID="chartDataSource">
        <SeriesTemplate  ArgumentDataMember="Region" ValueDataMembersSerializable="Sales" LabelsVisibility="False">
            <ViewSerializable>
                <dx:SideBySideBar3DSeriesView></dx:SideBySideBar3DSeriesView>
            </ViewSerializable>
            <LabelSerializable>
                <dx:Bar3DSeriesLabel TextPattern="{V:F2}">
                </dx:Bar3DSeriesLabel>
            </LabelSerializable>
        </SeriesTemplate>       
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="DevAV Sales by Regions"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram3D RotationMatrixSerializable="0.766044443118978;-0.219846310392954;0.604022773555054;0;0;0.939692620785908;0.342020143325669;0;-0.642787609686539;-0.262002630229385;0.719846310392954;0;0;0;0;1" ZoomPercent="140" VerticalScrollPercent="4">                
                <AxisY>
                    <NumericScaleOptions GridSpacing="1" AutoGrid="False" />
                    <label TextPattern="${V}M"/>
                </AxisY>
            </dx:XYDiagram3D>
        </DiagramSerializable>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.DevAV" DataObjectTypeName="DevAVDataItem" SelectMethod="GetSales"></asp:ObjectDataSource>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <script type="text/javascript">
        function updateControls() {
            var showFacetEnabled = cb3DModel.GetSelectedItem().text == 'Cylinder' || cb3DModel.GetSelectedItem().text == 'Box';
            cbShowFacet.SetEnabled(showFacetEnabled);
        }
    </script>
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="3D Model">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cb3DModel" runat="server" ClientInstanceName="cb3DModel">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { 
                                        updateControls();                        
                                        chart.PerformCallback(&quot;Bar3DModel&quot;); 
                                    }" />
                                </dx:ASPxComboBox>    
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Facet">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowFacet" runat="server" ClientInstanceName="cbShowFacet">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowFacet&quot;); }" />
                                </dx:ASPxCheckBox>       
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Transparency">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTransparency" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Transparency&quot;); }" />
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
             <dx:LayoutGroup Caption="Diagram Settings">
                <Items>
                    <dx:LayoutItem Caption="Perspective Angle">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbPerspectiveAngle" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;PerspectiveAngle&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Zoom Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbZoomPercent" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ZoomPercent&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>