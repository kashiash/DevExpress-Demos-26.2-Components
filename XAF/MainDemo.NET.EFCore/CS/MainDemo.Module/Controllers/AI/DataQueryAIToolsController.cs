using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Castle.Core.Internal;
using DevExpress.AIIntegration;
using DevExpress.AIIntegration.Extensions;
using DevExpress.Data.Filtering;
using DevExpress.Data.Internal;
using DevExpress.DataAccess.ExpressionEditor;
using DevExpress.ExpressApp;
using DevExpress.ExpressApp.AI.Controllers;
using DevExpress.ExpressApp.AI.Services;
using DevExpress.ExpressApp.Utils.Reflection;
using DevExpress.Persistent.BaseImpl.EF.PermissionPolicy;
using MainDemo.Module.BusinessObjects;
using Microsoft.AspNetCore.Components;
using Microsoft.Extensions.DependencyInjection;

namespace MainDemo.Module.Controllers.AI;

public class DataQueryAIToolsController : AIToolsControllerBase {

    private static MarkupString GetRolesMarkup(IEnumerable<PermissionPolicyRole> roles) {
        StringBuilder markup = new StringBuilder();
        markup.AppendLine("<table class='ai-assistant-table'>");
        var typeConverterAttribute = typeof(PermissionPolicyTypePermissionObject).GetProperty(nameof(PermissionPolicyTypePermissionObject.TargetType)).GetAttribute<TypeConverterAttribute>();

        var converterType = SafeTypeResolver.GetKnownUserType(typeConverterAttribute.ConverterTypeName);
        var typeConverter = (TypeConverter)TypeHelper.CreateInstance(converterType);
        foreach(var role in roles) {
            if(role.IsAdministrative) {
                markup.AppendLine("<tr>");
                markup.AppendLine($"<th colspan='3'>Type Permissions for role: {role.Name}</th>");
                markup.AppendLine("</tr>");
                markup.AppendLine("<tr>");
                markup.AppendLine("<td colspan='3'>All allowed by default</td>");
                markup.AppendLine("</tr>");
            }
            else {
                markup.AppendLine("<tr>");
                markup.AppendLine($"<th colspan='3'>Type Permissions for role: {role.Name}</th>");
                markup.AppendLine("</tr>");
                markup.AppendLine("<tr>");
                markup.AppendLine("<th>Type</th>");
                markup.AppendLine("<th>Read</th>");
                markup.AppendLine("<th>Write</th>");
                markup.AppendLine("</tr>");
                foreach(var permission in role.TypePermissions) {
                    markup.AppendLine("<tr>");
                    markup.AppendLine($"<td>{typeConverter.ConvertToString(permission.TargetType) }</td>");
                    markup.AppendLine($"<td>{(permission.ReadState.HasValue ? permission.ReadState.Value.ToString() : "")}</td>");
                    markup.AppendLine($"<td>{(permission.WriteState.HasValue ? permission.WriteState.Value.ToString() : "")}</td>");
                    markup.AppendLine("</tr>");
                }
            }
        }
        markup.AppendLine("</table>");
        // WARNING: The AI agent's content may be untrusted. 
        // Developers must sanitize all HTML before rendering to prevent XSS attacks.
        //return new MarkupString(new Ganss.Xss.HtmlSanitizer().Sanitize(markup.ToString()));
        return new MarkupString(markup.ToString());
    }

    [AIIntegrationTool]
    [Description("Get security roles with permissions available in application. Result is HTML table. Keep HTML formatting of the result unchanged and don't add anything to the answer.")]
    public async Task<MarkupString> GetRoles(
        [Description("Natural-language description of the filter, e.g. Name is 'Users'. Empty if all roles should be returned.")]
            string filter) {

        CriteriaOperator criteriaOperator = await Application.ServiceProvider.GetRequiredService<IPromptToCriteriaService>().PromptToCriteriaAsync(Application.TypesInfo.FindTypeInfo(typeof(PermissionPolicyRole)), filter);
        using var objectSpace = Application.CreateObjectSpace(typeof(PermissionPolicyRole));
        var roles = objectSpace.GetObjects<PermissionPolicyRole>(criteriaOperator);

        return GetRolesMarkup(roles);
    }

    [AIIntegrationTool]
    [Description("Get currently logged user ID")]
    public object GetCurrentUserId() {
        return Application.Security.UserId;
    }

    [AIIntegrationTool]
    [Description("Get user permissions. Result is HTML table. Keep HTML formatting of the result unchanged and don't add anything to the answer.")]
    public MarkupString GetUserPermissions(
        [Description("ID of the user to get permissions for (e.g. based on GetCurrentUserId result)")]
            object userId) {
        using var objectSpace = Application.CreateObjectSpace(typeof(ApplicationUser));
        ApplicationUser user = objectSpace.FindObject<ApplicationUser>(CriteriaOperator.Parse("[ID] = ?", userId.ToString()))
            ?? throw new ArgumentException($"Couldn't find the user '{userId}'.", nameof(userId));
        return GetRolesMarkup(user.Roles);
    }
}
