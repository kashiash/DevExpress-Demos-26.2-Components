<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.UserInteraction_EditingRestrictions" Codebehind="EditingRestrictions.aspx.cs" %>
<%@ Register Namespace="DevExpress.Web.Demos" TagPrefix="demo" Assembly="ASPxDiagramDemos" %>
<asp:Content ID="ContentStyle" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .warningHint {
            background-color: #f87c1d !important;
            color: #ffffff !important;
            font-size: 10pt !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        <%--start highlighted block--%>
        function onRequestEditOperation(s, e) {
            if(e.operation === DiagramEditOperation.AddShape) {
                if(e.args.shape.type !== "employee" && e.args.shape.type !== "team") {
                    if(e.reason !== DiagramRequestEditOperationReason.CheckUIElementAvailability)
                        showWarning("You can add only a 'Team' or 'Employee' shape.");
                    e.allowed = false;
                }
            }
            else if(e.operation === DiagramEditOperation.DeleteShape) {
                if(e.args.shape.type === "root") {
                    if(e.reason !== DiagramRequestEditOperationReason.CheckUIElementAvailability)
                        showWarning("You cannot delete the 'Development' shape.");
                    e.allowed = false;
                }
                if(e.args.shape.type === "team") {
                    for(var i = 0; i < e.args.shape.attachedConnectorIds.length; i++) {
                        if(s.GetItemById(e.args.shape.attachedConnectorIds[i]).toId != e.args.shape.id) {
                            if(e.reason !== DiagramRequestEditOperationReason.CheckUIElementAvailability)
                                showWarning("You cannot delete a 'Team' shape that has a child shape.");
                            e.allowed = false;
                            break;
                        }
                    }
                }
            }
            else if(e.operation === DiagramEditOperation.ResizeShape) {
                if(e.args.newSize.width < 1 || e.args.newSize.height < 0.75) {
                    if(e.reason !== DiagramRequestEditOperationReason.CheckUIElementAvailability)
                        showWarning("The shape size is too small.");
                    e.allowed = false;
                }
            }
            else if(e.operation === DiagramEditOperation.ChangeConnection) {
                var shapeType = e.args.newShape && e.args.newShape.type;
                if(shapeType === "root" && e.args.connectorPosition === "End") {
                    if(e.reason !== DiagramRequestEditOperationReason.CheckUIElementAvailability)
                        showWarning("The 'Development' shape cannot have an incoming connection.");
                    e.allowed = false;
                }
                if(shapeType === "employee" && e.args.connectorPosition === "Start")
                    e.allowed = false;
            }
            else if(e.operation === DiagramEditOperation.ChangeConnectorPoints) {
                if(e.args.newPoints.length > 2) {
                    if(e.reason !== DiagramRequestEditOperationReason.CheckUIElementAvailability)
                        showWarning("You cannot add points to a connector.");
                    e.allowed = false;
                }
            }
            else if(e.operation === DiagramEditOperation.BeforeChangeShapeText) {
                if(e.args.shape.type === "root") {
                    if(e.reason !== DiagramRequestEditOperationReason.CheckUIElementAvailability)
                        showWarning("You cannot change the 'Development' shape's text.");
                    e.allowed = false;
                }
            }
            else if(e.operation === DiagramEditOperation.ChangeShapeText) {
                if(e.args.text === "") {
                    if(e.reason !== DiagramRequestEditOperationReason.CheckUIElementAvailability)
                        showWarning("A shape text cannot be empty.");
                    e.allowed = false;
                }
            }
            else if(e.operation === DiagramEditOperation.BeforeChangeConnectorText) {
                e.allowed = false;
            }
        }
        <%--end highlighted block--%>
        function showWarning(message) {
            ASPxClientHint.Show('.hintContainer', {
                content: message,
                position: 'top',
                showCallout: false,
                showTitle: false,
                className: 'warningHint'
            });
            window.setTimeout(function () { hideWarning(); }, 3000);
        }
        function hideWarning() {
            ASPxClientHint.Hide('.hintContainer');
        }
    </script>
    <dx:ASPxDiagram ID="Diagram" runat="server" Width="100%" Height="600px" ClientInstanceName="diagram" NodeDataSourceID="DevelopmentDemoDataSource" OnNodeInserted="Diagram_NodeInserted" CssClass="hintContainer">
        <ClientSideEvents RequestEditOperation="onRequestEditOperation" />
        <Mappings>
            <Node Key="Id" Text="Text" ParentKey="ParentId" Type="Type" />
        </Mappings>
        <CustomShapes>
            <dx:DiagramCustomShape CategoryName="hiddenItems" Type="root" BaseType="Octagon" DefaultText="Development" />
            <dx:DiagramCustomShape CategoryName="items" Type="team" BaseType="Ellipse" DefaultText="Team Name" Title="Team" />
            <dx:DiagramCustomShape CategoryName="items" Type="employee" BaseType="Rectangle" DefaultText="Employee Name" Title="Employee" />
        </CustomShapes>
        <SettingsToolbox>
            <Groups>
                <dx:DiagramToolboxGroup Title="Items" CustomCategoryName="items"></dx:DiagramToolboxGroup>
            </Groups>
        </SettingsToolbox>
        <SettingsContextToolbox ShapeIconsPerRow="2" Width="100">
            <Shapes>
                <dx:DiagramToolboxShape CustomShapeType="team" />
                <dx:DiagramToolboxShape CustomShapeType="employee" />
            </Shapes>
        </SettingsContextToolbox>
    </dx:ASPxDiagram>
    <demo:DiagramDemoDataSource runat="server" ID="DevelopmentDemoDataSource" DataSourceID="DevelopmentDataSource" IdentityKey="Id" />
    <ef:EntityDataSource ID="DevelopmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DevelopmentOrgItemsContextSL" EntitySetName="DevelopmentOrgItems" EnableDelete="True" EnableInsert="True" EnableUpdate="True" OnInserted="DevelopmentDataSource_Inserted"/>
</asp:Content>
