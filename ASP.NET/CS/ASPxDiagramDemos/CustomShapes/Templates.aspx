<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.Document_Templates" Codebehind="Templates.aspx.cs" %>
<%@ Register Namespace="DevExpress.Web.Demos" TagPrefix="demo" Assembly="ASPxDiagramDemos" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .diagram .template .template-name {
            font-weight: bold;
        }
        .diagram .template .template-button {
            cursor: pointer;
            font-size: 8pt;
            fill: navy;
        }
        .diagram .template .template-button:hover {
            text-decoration: underline;
        }
        .popup p {
            margin: 0 0 10px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <script>
        <%--start highlighted block--%>
        function onCustomShapeCreateTemplate(s, e) {
            var department = getDepartment(e.item.key);
            var svgNS = "http://www.w3.org/2000/svg"
            var svgEl = document.createElementNS(svgNS, "svg");
            svgEl.setAttribute("class", "template");
            e.container.appendChild(svgEl);
            var textEl = document.createElementNS(svgNS, "text");
            textEl.setAttribute("class", "template-name");
            textEl.setAttribute("x", "50%");
            textEl.setAttribute("y", "35%");
            textEl.textContent = department.DepartmentName;
            svgEl.appendChild(textEl);
            var btnEl = document.createElementNS(svgNS, "text");
            btnEl.setAttribute("class", "template-button");
            btnEl.setAttribute("x", "50%");
            btnEl.setAttribute("y", "75%");
            btnEl.textContent = "Show Details";
            btnEl.onclick = function() { showInfo(department); };
            svgEl.appendChild(btnEl);
        }
        <%--end highlighted block--%>
        function getDepartment(id) {
            return diagram.cpDepartmentInfo.filter(function(d) { return d.ID === id; })[0];
        }
        function showInfo(department) {
            var content = "<p>Department Name: <b>" + department.DepartmentName + "</b></p>" +
                "<p>Budget: <b>$" + department.Budget + "</b></p>" +
                "<p>Location: <b>" + department.Location + "</b></p>" +
                "<p>Phone: <b>" + department.Phone1 + "</b></p>" +
                "<p>Fax: <b>" + department.Phone2 + "</b></p>";
            popup.SetContentHTML(content);
            popup.Show();
        }
    </script>
    <dx:ASPxDiagram ID="Diagram" ClientInstanceName="diagram" CssClass="diagram" runat="server" Width="100%" Height="600px" SimpleView="true" ReadOnly="true"
        NodeDataSourceID="DepartmentDemoDataSource" OnNodeDataBound="Diagram_NodeDataBound" OnCustomJSProperties="Diagram_CustomJSProperties">
        <Mappings>
            <Node Key="ID" Text="" ParentKey="ParentID" />
        </Mappings>
        <ClientSideEvents CustomShapeCreateTemplate="onCustomShapeCreateTemplate" />
    </dx:ASPxDiagram>
    <dx:ASPxPopupControl ID="Popup" CssClass="popup" ClientInstanceName="popup" runat="server" Modal="true" 
        PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter" Width="300" Height="220" HeaderText="Information">
    </dx:ASPxPopupControl>
    <demo:DiagramDemoDataSource runat="server" ID="DepartmentDemoDataSource" DataSourceID="DepartmentDataSource" IdentityKey="ID" />
    <ef:EntityDataSource ID="DepartmentDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" EnableDelete="True" EnableUpdate="True" />
</asp:Content>
