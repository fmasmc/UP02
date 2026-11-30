using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace ReadCity.ModelsNew;

public partial class Up02Context : DbContext
{
    public Up02Context()
    {
    }

    public Up02Context(DbContextOptions<Up02Context> options)
        : base(options)
    {
    }

    public virtual DbSet<Citye> Cityes { get; set; }

    public virtual DbSet<Manufacturer> Manufacturers { get; set; }

    public virtual DbSet<MeasurementUnit> MeasurementUnits { get; set; }

    public virtual DbSet<Order> Orders { get; set; }

    public virtual DbSet<OrderStatus> OrderStatuses { get; set; }

    public virtual DbSet<OrdersPointAdress> OrdersPointAdresses { get; set; }

    public virtual DbSet<Product> Products { get; set; }

    public virtual DbSet<ProductCategory> ProductCategories { get; set; }

    public virtual DbSet<ProductsInOrder> ProductsInOrders { get; set; }

    public virtual DbSet<Street> Streets { get; set; }

    public virtual DbSet<Supplier> Suppliers { get; set; }

    public virtual DbSet<User> Users { get; set; }

    public virtual DbSet<UserRole> UserRoles { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseNpgsql("Host=46.146.233.10;Port=5432;Database=up_02;Username=up02_user;Password=up02_password");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Citye>(entity =>
        {
            entity.HasKey(e => e.IdCity).HasName("cityes_pk");

            entity.ToTable("cityes");

            entity.Property(e => e.IdCity).HasColumnName("id_city");
            entity.Property(e => e.Name).HasColumnName("name");
        });

        modelBuilder.Entity<Manufacturer>(entity =>
        {
            entity.HasKey(e => e.IdManufacturer).HasName("manufacturers_pk");

            entity.ToTable("manufacturers");

            entity.Property(e => e.IdManufacturer).HasColumnName("id_manufacturer");
            entity.Property(e => e.Name).HasColumnName("name");
        });

        modelBuilder.Entity<MeasurementUnit>(entity =>
        {
            entity.HasKey(e => e.IdUnit).HasName("measurement_units_pk");

            entity.ToTable("measurement_units");

            entity.Property(e => e.IdUnit).HasColumnName("id_unit");
            entity.Property(e => e.Name).HasColumnName("name");
        });

        modelBuilder.Entity<Order>(entity =>
        {
            entity.HasKey(e => e.IdOrder).HasName("orders_pk");

            entity.ToTable("orders");

            entity.Property(e => e.IdOrder).HasColumnName("id_order");
            entity.Property(e => e.IdOrderPointAdress).HasColumnName("id_order_point_adress");
            entity.Property(e => e.IdStatus).HasColumnName("id_status");
            entity.Property(e => e.IdUser).HasColumnName("id_user");
            entity.Property(e => e.OrderDate).HasColumnName("order_date");
            entity.Property(e => e.OrderDeliveryDate).HasColumnName("order_delivery_date");
            entity.Property(e => e.RetrievalCode).HasColumnName("retrieval_code");

            entity.HasOne(d => d.IdOrderPointAdressNavigation).WithMany(p => p.Orders)
                .HasForeignKey(d => d.IdOrderPointAdress)
                .HasConstraintName("orders_orders_point_adresses_id_point_fk");

            entity.HasOne(d => d.IdStatusNavigation).WithMany(p => p.Orders)
                .HasForeignKey(d => d.IdStatus)
                .HasConstraintName("orders_order_statuses_id_status_fk");

            entity.HasOne(d => d.IdUserNavigation).WithMany(p => p.Orders)
                .HasForeignKey(d => d.IdUser)
                .HasConstraintName("orders_users_id_user_fk");
        });

        modelBuilder.Entity<OrderStatus>(entity =>
        {
            entity.HasKey(e => e.IdStatus).HasName("order_statuses_pk");

            entity.ToTable("order_statuses");

            entity.Property(e => e.IdStatus).HasColumnName("id_status");
            entity.Property(e => e.Status).HasColumnName("status");
        });

        modelBuilder.Entity<OrdersPointAdress>(entity =>
        {
            entity.HasKey(e => e.IdPoint).HasName("orders_point_adresses_pk");

            entity.ToTable("orders_point_adresses");

            entity.Property(e => e.IdPoint).HasColumnName("id_point");
            entity.Property(e => e.HomeNumber).HasColumnName("home_number");
            entity.Property(e => e.IdStreet).HasColumnName("id_street");
            entity.Property(e => e.PostIndex).HasColumnName("post_index");

            entity.HasOne(d => d.IdStreetNavigation).WithMany(p => p.OrdersPointAdresses)
                .HasForeignKey(d => d.IdStreet)
                .HasConstraintName("orders_point_adresses_streets_id_street_fk");
        });

        modelBuilder.Entity<Product>(entity =>
        {
            entity.HasKey(e => e.IdProduct).HasName("products_pk");

            entity.ToTable("products");

            entity.Property(e => e.IdProduct).HasColumnName("id_product");
            entity.Property(e => e.Article).HasColumnName("article");
            entity.Property(e => e.Description).HasColumnName("description");
            entity.Property(e => e.Discount).HasColumnName("discount");
            entity.Property(e => e.IdCategory).HasColumnName("id_category");
            entity.Property(e => e.IdManufacturer).HasColumnName("id_manufacturer");
            entity.Property(e => e.IdMeasurementUnit).HasColumnName("id_measurement_unit");
            entity.Property(e => e.PictureName).HasColumnName("picture_name");
            entity.Property(e => e.Price)
                .HasColumnType("money")
                .HasColumnName("price");
            entity.Property(e => e.ProductName).HasColumnName("product_name");
            entity.Property(e => e.Stock).HasColumnName("stock");

            entity.HasOne(d => d.IdCategoryNavigation).WithMany(p => p.Products)
                .HasForeignKey(d => d.IdCategory)
                .HasConstraintName("products_product_categories_id_category_fk");

            entity.HasOne(d => d.IdManufacturerNavigation).WithMany(p => p.Products)
                .HasForeignKey(d => d.IdManufacturer)
                .HasConstraintName("products_manufacturers_id_manufacturer_fk");

            entity.HasOne(d => d.IdMeasurementUnitNavigation).WithMany(p => p.Products)
                .HasForeignKey(d => d.IdMeasurementUnit)
                .HasConstraintName("products_measurement_units_id_unit_fk");
        });

        modelBuilder.Entity<ProductCategory>(entity =>
        {
            entity.HasKey(e => e.IdCategory).HasName("product_categories_pk");

            entity.ToTable("product_categories");

            entity.Property(e => e.IdCategory).HasColumnName("id_category");
            entity.Property(e => e.CategoryName).HasColumnName("category_name");
        });

        modelBuilder.Entity<ProductsInOrder>(entity =>
        {
            entity.HasKey(e => new { e.IdProduct, e.IdOrder }).HasName("products_in_orders_pk");

            entity.ToTable("products_in_orders");

            entity.Property(e => e.IdProduct).HasColumnName("id_product");
            entity.Property(e => e.IdOrder).HasColumnName("id_order");
            entity.Property(e => e.Count).HasColumnName("count");

            entity.HasOne(d => d.IdOrderNavigation).WithMany(p => p.ProductsInOrders)
                .HasForeignKey(d => d.IdOrder)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("products_in_orders_orders_id_order_fk");

            entity.HasOne(d => d.IdProductNavigation).WithMany(p => p.ProductsInOrders)
                .HasForeignKey(d => d.IdProduct)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("products_in_orders_products_id_product_fk");
        });

        modelBuilder.Entity<Street>(entity =>
        {
            entity.HasKey(e => e.IdStreet).HasName("streets_pk");

            entity.ToTable("streets");

            entity.Property(e => e.IdStreet).HasColumnName("id_street");
            entity.Property(e => e.IdCity).HasColumnName("id_city");
            entity.Property(e => e.StreetName).HasColumnName("street_name");

            entity.HasOne(d => d.IdCityNavigation).WithMany(p => p.Streets)
                .HasForeignKey(d => d.IdCity)
                .HasConstraintName("streets_cityes_id_city_fk");
        });

        modelBuilder.Entity<Supplier>(entity =>
        {
            entity.HasKey(e => e.IdSupplier).HasName("suppliers_pk");

            entity.ToTable("suppliers");

            entity.Property(e => e.IdSupplier).HasColumnName("id_supplier");
            entity.Property(e => e.Name).HasColumnName("name");

            entity.HasMany(d => d.IdProducts).WithMany(p => p.IdSuppliers)
                .UsingEntity<Dictionary<string, object>>(
                    "SuppliersInProduct",
                    r => r.HasOne<Product>().WithMany()
                        .HasForeignKey("IdProduct")
                        .OnDelete(DeleteBehavior.ClientSetNull)
                        .HasConstraintName("suppliers_in_product_products_id_product_fk"),
                    l => l.HasOne<Supplier>().WithMany()
                        .HasForeignKey("IdSupplier")
                        .OnDelete(DeleteBehavior.ClientSetNull)
                        .HasConstraintName("suppliers_in_product_suppliers_id_supplier_fk"),
                    j =>
                    {
                        j.HasKey("IdSupplier", "IdProduct").HasName("suppliers_in_product_pk");
                        j.ToTable("suppliers_in_product");
                        j.IndexerProperty<int>("IdSupplier").HasColumnName("id_supplier");
                        j.IndexerProperty<int>("IdProduct").HasColumnName("id_product");
                    });
        });

        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.IdUser).HasName("users_pk");

            entity.ToTable("users");

            entity.Property(e => e.IdUser).HasColumnName("id_user");
            entity.Property(e => e.IdUserRole).HasColumnName("id_user_role");
            entity.Property(e => e.Login).HasColumnName("login");
            entity.Property(e => e.Password).HasColumnName("password");
            entity.Property(e => e.UserName).HasColumnName("user_name");
            entity.Property(e => e.UserPatronymic).HasColumnName("user_patronymic");
            entity.Property(e => e.UserSurname).HasColumnName("user_surname");

            entity.HasOne(d => d.IdUserRoleNavigation).WithMany(p => p.Users)
                .HasForeignKey(d => d.IdUserRole)
                .HasConstraintName("users_user_roles_id_role_fk");
        });

        modelBuilder.Entity<UserRole>(entity =>
        {
            entity.HasKey(e => e.IdRole).HasName("user_roles_pk");

            entity.ToTable("user_roles");

            entity.Property(e => e.IdRole).HasColumnName("id_role");
            entity.Property(e => e.RoleName).HasColumnName("role_name");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
