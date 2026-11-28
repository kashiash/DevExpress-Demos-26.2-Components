using System;
using System.Collections;
using System.ComponentModel;

namespace DevExpress.Web.Demos.Bootstrap {
    [Serializable]
    public class SchedulerCustomResourceList : BindingList<SchedulerCustomResource> {
        public void AddRange(SchedulerCustomResourceList resources) {
            foreach(SchedulerCustomResource customResource in resources)
                this.Add(customResource);
        }
        public int GetResourceIndex(object resourceId) {
            for(int i = 0; i < Count; i++)
                if(this[i].ID == resourceId)
                    return i;
            return -1;
        }
    }
    public class SchedulerCustomResourceDataSource {
        SchedulerCustomResourceList resources;
        public SchedulerCustomResourceDataSource(SchedulerCustomResourceList resources) {
            if(resources == null)
                DevExpress.XtraScheduler.Native.Exceptions.ThrowArgumentNullException("resources");
            this.resources = resources;
        }
        public SchedulerCustomResourceDataSource()
            : this(new SchedulerCustomResourceList()) {
        }
        public SchedulerCustomResourceList Resources { get { return resources; } set { resources = value; } }

        #region ObjectDataSource methods
        public void InsertMethodHandler(SchedulerCustomResource customResource) {
            Resources.Add(customResource);
        }
        public void DeleteMethodHandler(SchedulerCustomResource customResource) {
            int resourceIndex = Resources.GetResourceIndex(customResource.ID);
            if(resourceIndex >= 0)
                Resources.RemoveAt(resourceIndex);
        }
        public void UpdateMethodHandler(SchedulerCustomResource customResource) {
            int resourceIndex = Resources.GetResourceIndex(customResource.ID);
            if(resourceIndex >= 0) {
                Resources.RemoveAt(resourceIndex);
                Resources.Insert(resourceIndex, customResource);
            }
        }
        public IEnumerable SelectMethodHandler() {
            SchedulerCustomResourceList result = new SchedulerCustomResourceList();
            result.AddRange(Resources);
            return result;
        }
        #endregion
    }

    [Serializable]
    public class SchedulerCustomResource {
        object id;
        string caption;

        public SchedulerCustomResource() {
        }

        public object ID { get { return id; } set { id = value; } }
        public string Caption { get { return caption; } set { caption = value; } }
    }
}
