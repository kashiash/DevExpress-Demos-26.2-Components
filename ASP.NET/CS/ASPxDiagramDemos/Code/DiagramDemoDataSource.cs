using DevExpress.Web.DemoUtils;
using DevExpress.Web.Internal;
using Microsoft.AspNet.EntityDataSource;
using System;
using System.Collections;
using System.Data.Entity.Core.Objects;
using System.Reflection;
using System.Web;

namespace DevExpress.Web.Demos {
    public class DiagramDemoDataSource : DemoDataSource {
        protected override DemoDataSourceView CreateDemoDataSourceView(string viewName, HttpContext context) {
            return new DiagramDemoDataSourceView(this, viewName, context);
        }
    }
    public class DiagramDemoDataSourceView : DemoDataSourceView {
        public DiagramDemoDataSourceView(DemoDataSource owner, string viewName, HttpContext context)
            : base(owner, viewName, context) { }
        protected override int ExecuteInsert(IDictionary values) {
            var result = base.ExecuteInsert(values);
            EntityDataSourceView underlyingView = (EntityDataSourceView)Owner.GetUnderlyingView();
            ReflectionUtils.InvokeInstanceMethod(underlyingView, "ConstructContext", new object[0]);
            Type entityType = (Type)ReflectionUtils.GetNonPublicInstancePropertyValue(underlyingView, "EntityClrType");
            var entity = entityType
                .GetConstructor(BindingFlags.Instance | BindingFlags.Public | BindingFlags.NonPublic | BindingFlags.CreateInstance, null, Type.EmptyTypes, null)
                .Invoke(new object[0]);
            var args = typeof(EntityDataSourceChangedEventArgs).GetConstructor(BindingFlags.Instance | BindingFlags.NonPublic | BindingFlags.CreateInstance, null, 
                new Type[] { typeof(ObjectContext), typeof(object) }, null)
                .Invoke(new object[] { null, entity });
            ReflectionUtils.SetPropertyValue(entity, Owner.IdentityKey, LastGeneratedIdentity);
            ReflectionUtils.InvokeInstanceMethod(underlyingView, "OnInserted", args);
            return result;
        }
    }
}
