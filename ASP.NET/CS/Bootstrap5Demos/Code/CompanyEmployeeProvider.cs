using System;
using System.Collections.Generic;
using System.Web;
using System.Web.SessionState;

namespace DevExpress.Web.Demos.Bootstrap {
    public class CompanyEmployee {
        public CompanyEmployee() {
        }
        public CompanyEmployee(int _id)
            : this(_id, "", "") {
        }
        public CompanyEmployee(int _id, string _fullName, string _roles) {
            ID = _id;
            FullName = _fullName;
            Roles = _roles;
        }

        public int ID { get; set; }
        public string FullName { get; set; }
        public string Roles { get; set; }

        internal void Assign(CompanyEmployee employeeData) {
            FullName = employeeData.FullName;
            Roles = employeeData.Roles;
        }
    }

    public class CompanyEmployeeRole {
        public CompanyEmployeeRole() { 
        }
        public CompanyEmployeeRole(int _id)
            : this(_id, "") {
        }
        public CompanyEmployeeRole(int _id, string _name) {
            ID = _id;
            Name = _name;
        }

        public int ID { get; set; }
        public string Name { get; set; }
    }

    public class CompanyEmployeeProvider {
        HttpSessionState Session {
            get { return HttpContext.Current.Session; }
        }

        const string EmployeesSessionName = "DXCompanyEmployeeProviderData";
        const string RolesSessionName = "DXCompanyEmployeeRoleProviderData";

        public List<CompanyEmployee> GetEmployees() {
            if(Session[EmployeesSessionName] == null)
                Session[EmployeesSessionName] = CreateEmployeesData();
            return (List<CompanyEmployee>)Session[EmployeesSessionName];
        }

        public List<CompanyEmployeeRole> GetEmployeeRoles() {
            if(Session[RolesSessionName] == null)
                Session[RolesSessionName] = CreateEmployeeRolesData();
            return (List<CompanyEmployeeRole>)Session[RolesSessionName];
        }

        List<CompanyEmployee> CreateEmployeesData() {
            List<CompanyEmployee> employees = new List<CompanyEmployee>();
            List<CompanyEmployeeRole> roles = GetEmployeeRoles();
            employees.Add(new CompanyEmployee(employees.Count + 1, "Andrew Fuller", string.Join(",", roles[0].Name, roles[3].Name)));
            employees.Add(new CompanyEmployee(employees.Count + 1, "Anne Dodsworth", roles[2].Name));
            employees.Add(new CompanyEmployee(employees.Count + 1, "Janet Leverling", string.Join(",", roles[4].Name, roles[8].Name, roles[9].Name)));
            employees.Add(new CompanyEmployee(employees.Count + 1, "Laura Callahan", roles[9].Name));
            employees.Add(new CompanyEmployee(employees.Count + 1, "Margaret Peacock", string.Join(",", roles[1].Name, roles[8].Name)));
            employees.Add(new CompanyEmployee(employees.Count + 1, "Michael Suyama", string.Join(",", roles[7].Name, roles[5].Name)));
            employees.Add(new CompanyEmployee(employees.Count + 1, "Nancy Davolio", string.Join(",", roles[3].Name, roles[4].Name)));
            employees.Add(new CompanyEmployee(employees.Count + 1, "Robert King", string.Join(",", roles[6].Name, roles[5].Name)));
            employees.Add(new CompanyEmployee(employees.Count + 1, "Steven Buchanan", roles[4].Name));
            return employees;
        }

        List<CompanyEmployeeRole> CreateEmployeeRolesData() {
            List<CompanyEmployeeRole> roles = new List<CompanyEmployeeRole>();
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Administrator"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Developer"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "HR Manager"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Marketing Manager"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Product Manager"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Sales Manager"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Support Engineer"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Team Leader"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Technical Evangelist"));
            roles.Add(new CompanyEmployeeRole(roles.Count + 1, "Technical Writer"));
            return roles;
        }

        public void UpdateEmployee(CompanyEmployee employee) {
            List<CompanyEmployee> list = GetEmployees();
            foreach(CompanyEmployee item in list) {
                if(int.Equals(item.ID, employee.ID)) {
                    item.Assign(employee);
                    return;
                }
            }
        }
    }
}
