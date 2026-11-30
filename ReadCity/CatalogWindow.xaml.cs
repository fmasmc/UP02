using Microsoft.EntityFrameworkCore;
using ReadCity.Repositories;
using System;
using System.Collections.Generic;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.IO;
using ReadCity.ModelsNew;

namespace ReadCity
{
    /// <summary>
    /// Логика взаимодействия для CatalogWindow.xaml
    /// </summary>
    public partial class CatalogWindow : Window
    {
        private User? _currentUser;
        private readonly ProductRepository _productRepository = new();
        private List<ProductCard> _allProducts = new List<ProductCard>();
        public CatalogWindow(User? currentUser)
        {
            InitializeComponent();
            _currentUser = currentUser;
            if (currentUser != null)
            {
                FioText.Text = string.Join(" ", new[]
                {
                    currentUser.UserSurname,
                    currentUser.UserName,
                    currentUser.UserPatronymic
                }.Where(part => !string.IsNullOrWhiteSpace(part)));

                if (currentUser.IdUserRole == 1 || currentUser.IdUserRole == 2)
                {
                    FilterPanel.Visibility = Visibility.Visible;
                    OrdersBtn.Visibility = Visibility.Visible;
                }

                if (currentUser.IdUserRole == 1)
                {
                    AddProductBtn.Visibility = Visibility.Visible;
                }
            }
            else
            {
                FioText.Text = "Гость";
            }
            LoadProducts();

        }
        public static string rootPath = AppDomain.CurrentDomain.BaseDirectory;

        private void LoadProducts()
        {
            var productsFromDb = _productRepository.GetAll();
            _allProducts.Clear();

            foreach (var product in productsFromDb)
            {
                var price = product.Price ?? 0m;
                var discount = product.Discount ?? 0;
                var quantity = product.Stock ?? 0;
                var defaultImgPath = Path.Combine(rootPath, "Images", "picture.png");
                var imgPath = string.IsNullOrWhiteSpace(product.PictureName)
                    ? defaultImgPath
                    : Path.Combine(rootPath, "Images", product.PictureName);

                var card = new ProductCard
                {
                    IsAdmin = _currentUser?.IdUserRole == 1,
                    Id = product.IdProduct,
                    Name = product.ProductName ?? string.Empty,
                    Description = product.Description ?? string.Empty,
                    Quantity = quantity,
                    Sale = discount,
                    PriceValue = price,
                    CategoryName = product.IdCategoryNavigation?.CategoryName ?? string.Empty,
                    ManufacturerName = product.IdManufacturerNavigation?.Name ?? string.Empty,
                    SupplierName = string.Join(", ", product.IdSuppliers
                        .Select(supplier => supplier.Name)
                        .Where(name => !string.IsNullOrWhiteSpace(name))),
                    UnitName = product.IdMeasurementUnitNavigation?.Name ?? string.Empty,
                    PhotoPath = File.Exists(imgPath) ? imgPath : defaultImgPath,
                    OldPriceText = discount > 0 ? price.ToString("N2") + " руб." : string.Empty,
                    NewPriceText = (discount > 0
                        ? price - price * discount / 100m
                        : price).ToString("N2") + " руб.",
                    CardColor = quantity == 0 ? "#D3D3D3" : discount > 25 ? "#23E1EF" : "#FFFFFF"
                };

                _allProducts.Add(card);
            }

            // Вызываем фильтрацию, которая заполнит ProductsList
            ApplyFilters();
        }

        private void OrdersBtn_Click(object sender, RoutedEventArgs e)
        {
            OrdersWindow ordersWindow = new OrdersWindow(_currentUser); // Создадим это окно позже
            ordersWindow.Owner = this;
            ordersWindow.ShowDialog();
        }

        private void ApplyFilters()
        {
            if (_allProducts == null) return;

            // Начинаем с полного списка
            IEnumerable<ProductCard> result = _allProducts;

            // 1. ПОИСК (по всем текстовым полям)
            if (SearchBox != null && !string.IsNullOrWhiteSpace(SearchBox.Text))
            {
                string query = SearchBox.Text.Trim().ToLower();
                result = result.Where(p =>
                    (p.Name != null && p.Name.ToLower().Contains(query)) ||
                    (p.Description != null && p.Description.ToLower().Contains(query)) ||
                    (p.CategoryName != null && p.CategoryName.ToLower().Contains(query)) ||
                    (p.ManufacturerName != null && p.ManufacturerName.ToLower().Contains(query)) ||
                    (p.SupplierName != null && p.SupplierName.ToLower().Contains(query)) ||
                    (p.UnitName != null && p.UnitName.ToLower().Contains(query))
                );
            }

            // 2. ФИЛЬТР ПО СКИДКЕ
            if (DiscountBox != null && DiscountBox.SelectedIndex > 0)
            {
                if (DiscountBox.SelectedIndex == 1) // 0 - 12,99
                    result = result.Where(p => p.Sale >= 0 && p.Sale <= 12.99);
                else if (DiscountBox.SelectedIndex == 2) // 13 - 16,99
                    result = result.Where(p => p.Sale >= 13 && p.Sale <= 16.99);
                else if (DiscountBox.SelectedIndex == 3) // 17+
                    result = result.Where(p => p.Sale >= 17);
            }

            // 3. СОРТИРОВКА
            if (SortBox != null)
            {
                switch (SortBox.SelectedIndex)
                {
                    case 1: result = result.OrderBy(p => p.PriceValue); break; // Цена возр.
                    case 2: result = result.OrderByDescending(p => p.PriceValue); break; // Цена убыв.
                    case 3: result = result.OrderBy(p => p.Quantity); break; // Кол-во возр.
                    case 4: result = result.OrderByDescending(p => p.Quantity); break; // Кол-во убыв.
                }
            }

            if (ProductsList != null)
            {
                ProductsList.ItemsSource = result.ToList();
            }
        }

        private void DeleteProduct_Click(object sender, RoutedEventArgs e)
        {
            if (_currentUser?.IdUserRole != 1)
            {
                MessageBox.Show("Удалять товары может только администратор.", "Доступ запрещен", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (!(sender is Button btn) || btn.Tag == null) return;
            int productId = (int)btn.Tag;

            var confirm = MessageBox.Show("Вы уверены, что хотите удалить этот товар?", "Подтверждение", MessageBoxButton.YesNo, MessageBoxImage.Question);
            if (confirm != MessageBoxResult.Yes) return;

            var deletion = _productRepository.Delete(productId);
            if (deletion.Status == ProductDeletionStatus.NotFound) return;

            if (deletion.Status == ProductDeletionStatus.InOrder)
            {
                MessageBox.Show("Этот товар присутствует в заказах. Удалить его нельзя.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            if (!string.IsNullOrWhiteSpace(deletion.PictureName) && deletion.PictureName != "picture.png")
            {
                var imgPath = Path.Combine(rootPath, "Images", deletion.PictureName);
                if (File.Exists(imgPath))
                {
                    try
                    {
                        File.Delete(imgPath);
                    }
                    catch (IOException)
                    {
                    }
                }
            }

            MessageBox.Show("Товар удален.", "Успех", MessageBoxButton.OK, MessageBoxImage.Information);

            LoadProducts();

        }
    

        private void Logout_Click(object sender, RoutedEventArgs e)
        {
            var loginWindow = new MainWindow();
            loginWindow.Show();
            Close();
        }

        private void AddProductBtn_Click(object sender, RoutedEventArgs e)
        {
            ProductAddWindow window = new ProductAddWindow(null); // null = добавление
            window.Owner = this;
            if (window.ShowDialog() == true) LoadProducts();
        }
        private void ProductsList_MouseDoubleClick(object sender, System.Windows.Input.MouseButtonEventArgs e)
        {
            if (_currentUser?.IdUserRole != 1) return;
            if (ProductsList.SelectedItem is ProductCard card)
            {
                ProductAddWindow window = new ProductAddWindow(card.Id); // ID = редактирование
                window.Owner = this;
                if (window.ShowDialog() == true) LoadProducts();
            }
        }
        public class ProductCard
        {
            public int Id { get; set; } 
            public string Name { get; set; }
            public string Description { get; set; }
            public int Quantity { get; set; }
            public int Sale { get; set; }
            public decimal PriceValue { get; set; } 
            public string CategoryName { get; set; }
            public string ManufacturerName { get; set; }
            public string SupplierName { get; set; }
            public string UnitName { get; set; }
            public string PhotoPath { get; set; }
            public string OldPriceText { get; set; }
            public string NewPriceText { get; set; }
            public string CardColor { get; set; }
            public bool IsAdmin { get; set; }
        }

        private void SearchBox_TextChanged(object sender, TextChangedEventArgs e)
        {
            ApplyFilters();
        }

        private void SortBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            ApplyFilters();
        }

        private void DiscountBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            ApplyFilters();
        }
    }
}

