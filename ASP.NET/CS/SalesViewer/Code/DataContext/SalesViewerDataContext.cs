using System;
using System.Linq;
using System.Data.Entity;
using System.Collections.Generic;
using System.Data.Entity.ModelConfiguration;
using System.Data.Entity.ModelConfiguration.Configuration;
using System.ComponentModel.DataAnnotations.Schema;
using DevExpress.Web.Demos;

namespace DataContext {
    public partial class SalesContext : ContextBase {
        public SalesContext()
            : base("SalesViewerConnectionString") {
            Configuration.AutoDetectChangesEnabled = false;
        }

        public virtual DbSet<Channel> Channels { get; set; }
        public virtual DbSet<City> Cities { get; set; }
        public virtual DbSet<Contact> Contacts { get; set; }
        public virtual DbSet<Customer> Customers { get; set; }
        public virtual DbSet<Plant> Plants { get; set; }
        public virtual DbSet<Product> Products { get; set; }
        public virtual DbSet<Region> Regions { get; set; }
        public virtual DbSet<Sale> Sales { get; set; }
        public virtual DbSet<Sector> Sectors { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder) {
            modelBuilder.Configurations.Add(new ChannelsMap());
            modelBuilder.Configurations.Add(new CitiesMap());
            modelBuilder.Configurations.Add(new ContactsMap());
            modelBuilder.Configurations.Add(new CustomersMap());
            modelBuilder.Configurations.Add(new PlantsMap());
            modelBuilder.Configurations.Add(new ProductsMap());
            modelBuilder.Configurations.Add(new RegionsMap());
            modelBuilder.Configurations.Add(new SectorsMap());
        }
    }

    public partial class Channel {
        public Channel() {
            Sales = new HashSet<Sale>();
        }

        public int Id { get; set; }
        public string Name { get; set; }
        public virtual ICollection<Sale> Sales { get; set; }
    }
    public partial class City {
        public City() {
            Contacts = new HashSet<Contact>();
            Customers = new HashSet<Customer>();
            Plants = new HashSet<Plant>();
        }

        public int Id { get; set; }
        public string Name { get; set; }
        public double Latitude { get; set; }
        public double Longitude { get; set; }
        public string Map { get; set; }
        public string Country { get; set; }
        public string State { get; set; }

        public virtual ICollection<Contact> Contacts { get; set; }
        public virtual ICollection<Customer> Customers { get; set; }
        public virtual ICollection<Plant> Plants { get; set; }
    }
    public partial class Contact {
        public Contact() {
            Products = new HashSet<Product>();
        }

        public int Id { get; set; }

        public string FullName { get; set; }
        public string Phone { get; set; }
        public string Email { get; set; }
        public string Address { get; set; }
        public string Zip { get; set; }
        public int? CityId { get; set; }
        public virtual City City { get; set; }
        public virtual ICollection<Product> Products { get; set; }
    }
    public partial class Customer {
        public Customer() {
            Sales = new HashSet<Sale>();
        }

        public int Id { get; set; }

        public string FullName { get; set; }
        public string Phone { get; set; }
        public string Fax { get; set; }
        public string Address { get; set; }
        public string Zip { get; set; }
        public int CityId { get; set; }
        public virtual City City { get; set; }
        public virtual ICollection<Sale> Sales { get; set; }
    }
    public partial class Plant {
        public Plant() {
            Products = new HashSet<Product>();
        }

        public int Id { get; set; }
        public string Name { get; set; }
        public string Address { get; set; }
        public string Zip { get; set; }
        public int CityId { get; set; }
        public virtual City City { get; set; }
        public virtual ICollection<Product> Products { get; set; }
    }
    public partial class Product {
        public Product() {
            Sales = new HashSet<Sale>();
        }

        public int Id { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public double BaseCost { get; set; }
        public double ListPrice { get; set; }
        public int UnitsInInventory { get; set; }
        public int PlantId { get; set; }
        public int ProjectManagerId { get; set; }
        public int SupportManagerId { get; set; }
        public int UnitsInManufacturing { get; set; }
        public virtual Contact ProjectManager { get; set; }
        public virtual Contact SupportManager { get; set; }
        public virtual Plant Plant { get; set; }
        public virtual ICollection<Sale> Sales { get; set; }
    }
    public partial class Region {
        public Region() {
            Sales = new HashSet<Sale>();
        }

        public int Id { get; set; }
        public string Name { get; set; }
        public virtual ICollection<Sale> Sales { get; set; }
    }
    public partial class Sale {
        public int Id { get; set; }
        public int Units { get; set; }
        public double CostPerUnit { get; set; }
        public double Discount { get; set; }
        public double TotalCost { get; set; }
        public DateTime SaleDate { get; set; }
        public int ProductId { get; set; }
        public int RegionId { get; set; }
        public int ChannelId { get; set; }
        public int SectorId { get; set; }
        public int CustomerId { get; set; }
        public virtual Channel Channel { get; set; }
        public virtual Customer Customer { get; set; }
        public virtual Product Product { get; set; }
        public virtual Region Region { get; set; }
        public virtual Sector Sector { get; set; }
    }
    public partial class Sector {
        public Sector() {
            Sales = new HashSet<Sale>();
        }

        public int Id { get; set; }
        public string Name { get; set; }
        public virtual ICollection<Sale> Sales { get; set; }
    }

    public partial class ChannelsMap : EntityTypeConfiguration<Channel> {
        public ChannelsMap() {
            this.HasKey(t => t.Id);
            this.Property(t => t.Id).IsIdentity();
            this.Property(t => t.Name).IsRequired().HasMaxLength(4000);

            this.HasMany(e => e.Sales)
                .WithRequired(e => e.Channel)
                .HasForeignKey(e => e.ChannelId)
                .WillCascadeOnDelete(true);
        }
    }
    public partial class CitiesMap : EntityTypeConfiguration<City> {
        public CitiesMap() {
            this.HasKey(t => t.Id);
            this.Property(t => t.Id).IsIdentity();
            this.Property(t => t.Name).IsRequired().HasMaxLength(4000);
            this.Property(t => t.Map).IsRequired().HasMaxLength(4000);
            this.Property(t => t.Country).IsRequired().HasMaxLength(4000);
            this.Property(t => t.State).IsRequired().HasMaxLength(4000);

            this.HasMany(e => e.Contacts)
                .WithOptional(e => e.City)
                .HasForeignKey(e => e.CityId)
                .WillCascadeOnDelete(false);

            this.HasMany(e => e.Customers)
                .WithRequired(e => e.City)
                .HasForeignKey(e => e.CityId)
                .WillCascadeOnDelete(true);

            this.HasMany(e => e.Plants)
                .WithRequired(e => e.City)
                .HasForeignKey(e => e.CityId)
                .WillCascadeOnDelete(true);
        }
    }
    public partial class ContactsMap : EntityTypeConfiguration<Contact> {
        public ContactsMap() {
            this.HasKey(t => t.Id);
            this.Property(t => t.Id).IsIdentity();
            this.Property(t => t.FullName).IsRequired().HasMaxLength(4000);
            this.Property(t => t.Phone).HasMaxLength(4000);
            this.Property(t => t.Email).HasMaxLength(4000);
            this.Property(t => t.Address).HasMaxLength(4000);
            this.Property(t => t.Zip).HasMaxLength(4000);

            this.HasMany(e => e.Products)
                .WithRequired(e => e.ProjectManager)
                .HasForeignKey(e => e.ProjectManagerId)
                .WillCascadeOnDelete(false);

            this.HasMany(e => e.Products)
                .WithRequired(e => e.SupportManager)
                .HasForeignKey(e => e.SupportManagerId)
                .WillCascadeOnDelete(false);
        }
    }
    public partial class CustomersMap : EntityTypeConfiguration<Customer> {
        public CustomersMap() {
            this.HasKey(t => t.Id);
            this.Property(t => t.Id).IsIdentity();
            this.Property(t => t.FullName).IsRequired().HasMaxLength(4000);
            this.Property(t => t.Phone).HasMaxLength(4000);
            this.Property(t => t.Fax).HasMaxLength(4000);
            this.Property(t => t.Address).HasMaxLength(4000);
            this.Property(t => t.Zip).HasMaxLength(4000);

            this.HasMany(e => e.Sales)
                .WithRequired(e => e.Customer)
                .HasForeignKey(e => e.CustomerId)
                .WillCascadeOnDelete(true);
        }
    }
    public partial class PlantsMap : EntityTypeConfiguration<Plant> {
        public PlantsMap() {
            this.HasKey(t => t.Id);
            this.Property(t => t.Id).IsIdentity();
            this.Property(t => t.Name).IsRequired().HasMaxLength(4000);
            this.Property(t => t.Address).IsRequired().HasMaxLength(4000);
            this.Property(t => t.Zip).IsRequired().HasMaxLength(4000);

            this.HasMany(e => e.Products)
                .WithRequired(e => e.Plant)
                .HasForeignKey(e => e.PlantId)
                .WillCascadeOnDelete(true);
        }
    }
    public partial class ProductsMap : EntityTypeConfiguration<Product> {
        public ProductsMap() {
            this.HasKey(t => t.Id);
            this.Property(t => t.Id).IsIdentity();
            this.Property(t => t.Name).IsRequired().HasMaxLength(4000);
            this.Property(t => t.Description).IsRequired().HasMaxLength(4000);

            this.HasMany(e => e.Sales)
                .WithRequired(e => e.Product)
                .HasForeignKey(e => e.ProductId)
                .WillCascadeOnDelete(false);
        }
    }
    public partial class RegionsMap : EntityTypeConfiguration<Region> {
        public RegionsMap() {
            this.HasKey(t => t.Id);
            this.Property(t => t.Id).IsIdentity();
            this.Property(t => t.Name).IsRequired().HasMaxLength(4000);
            
            this.HasMany(e => e.Sales)
                .WithRequired(e => e.Region)
                .HasForeignKey(e => e.RegionId)
                .WillCascadeOnDelete(true);
        }
    }
    public partial class SalesMap : EntityTypeConfiguration<Sale> {
        public SalesMap() {
            this.HasKey(t => t.Id);
            this.Property(t => t.Id).IsIdentity();
        }
    }
    public partial class SectorsMap : EntityTypeConfiguration<Sector> {
        public SectorsMap() {
            this.HasKey(t => t.Id);

            this.Property(t => t.Id).IsIdentity();
            this.Property(t => t.Name).IsRequired().HasMaxLength(4000);

            this.HasMany(e => e.Sales)
                .WithRequired(e => e.Sector)
                .HasForeignKey(e => e.SectorId)
                .WillCascadeOnDelete(true);
        }
    }

    public static class SalesContextExtensions {
    
        public static PrimitivePropertyConfiguration IsIdentity(this PrimitivePropertyConfiguration instance) {
            return instance.HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);
        }
    }
}
