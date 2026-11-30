using Microsoft.Win32;
using ReadCity.Repositories;
using System.IO;
using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;

namespace ReadCity
{
    /// <summary>
    /// Логика взаимодействия для ProductAddWindow.xaml
    /// </summary>
    public partial class ProductAddWindow : Window
    {
        private readonly int? _productId;
        private readonly ProductEditorRepository _productRepository = new();
        private string? _selectedPhotoPath;
        private string? _currentPictureName;

        public ProductAddWindow(int? productId)
        {
            InitializeComponent();
            _productId = productId;

            Title = _productId.HasValue ? "Редактирование товара" : "Добавление товара";
            LoadEditorData();

            if (_productId.HasValue)
            {
                ArticleBox.IsReadOnly = true;
                ArticleBox.Background = Brushes.LightGray;
            }
        }

        private void LoadEditorData()
        {
            var data = _productRepository.GetEditorData(_productId);
            CategoryBox.ItemsSource = data.Categories;
            ManufacturerBox.ItemsSource = data.Manufacturers;
            SupplierBox.ItemsSource = data.Suppliers;
            UnitBox.ItemsSource = data.Units;

            if (data.Product == null)
            {
                return;
            }

            ArticleBox.Text = data.Product.Article ?? string.Empty;
            NameBox.Text = data.Product.ProductName ?? string.Empty;
            DescriptionBox.Text = data.Product.Description ?? string.Empty;
            PriceBox.Text = data.Product.Price?.ToString() ?? string.Empty;
            QuantityBox.Text = data.Product.Stock?.ToString() ?? string.Empty;
            SaleBox.Text = data.Product.Discount?.ToString() ?? "0";
            CategoryBox.SelectedValue = data.Product.CategoryId;
            ManufacturerBox.SelectedValue = data.Product.ManufacturerId;
            SupplierBox.SelectedValue = data.Product.SupplierId;
            UnitBox.SelectedValue = data.Product.MeasurementUnitId;
            _currentPictureName = data.Product.PictureName;

            if (!string.IsNullOrWhiteSpace(_currentPictureName))
            {
                var imagePath = Path.Combine(CatalogWindow.rootPath, "Images", _currentPictureName);
                if (File.Exists(imagePath))
                {
                    PhotoPreview.Source = new BitmapImage(new Uri(imagePath));
                    _selectedPhotoPath = imagePath;
                }
            }
        }

        private void SelectPhotoBtn_Click(object sender, RoutedEventArgs e)
        {
            var dialog = new OpenFileDialog
            {
                Filter = "Image Files|*.jpg;*.jpeg;*.png;*.bmp"
            };

            if (dialog.ShowDialog() == true)
            {
                _selectedPhotoPath = dialog.FileName;
                PhotoPreview.Source = new BitmapImage(new Uri(_selectedPhotoPath));
            }
        }

        private void SaveBtn_Click(object sender, RoutedEventArgs e)
        {
            var article = ArticleBox.Text.Trim();
            if (string.IsNullOrWhiteSpace(article))
            {
                MessageBox.Show("Вы не ввели артикул! Поле не может быть пустым.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (string.IsNullOrWhiteSpace(NameBox.Text))
            {
                MessageBox.Show("Заполните наименование.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            if (!TryGetSelectedId(CategoryBox.SelectedValue, out var categoryId)
                || !TryGetSelectedId(ManufacturerBox.SelectedValue, out var manufacturerId)
                || !TryGetSelectedId(SupplierBox.SelectedValue, out var supplierId)
                || !TryGetSelectedId(UnitBox.SelectedValue, out var unitId))
            {
                MessageBox.Show("Выберите значения во всех выпадающих списках.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            if (!decimal.TryParse(PriceBox.Text, out var price) || price < 0)
            {
                MessageBox.Show("Цена должна быть положительным числом.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            if (!int.TryParse(QuantityBox.Text, out var quantity) || quantity < 0)
            {
                MessageBox.Show("Количество не может быть отрицательным.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            if (!int.TryParse(SaleBox.Text, out var discount) || discount < 0 || discount > 100)
            {
                MessageBox.Show("Скидка должна быть от 0 до 100.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            string? createdPhotoPath = null;
            try
            {
                var finalPictureName = GetPictureName(out createdPhotoPath);
                _productRepository.Save(new ProductSaveRequest(
                    _productId,
                    article,
                    NameBox.Text.Trim(),
                    DescriptionBox.Text,
                    price,
                    quantity,
                    discount,
                    categoryId,
                    manufacturerId,
                    supplierId,
                    unitId,
                    finalPictureName));

                MessageBox.Show(_productId.HasValue ? "Товар обновлен!" : "Товар добавлен!", "Успех", MessageBoxButton.OK, MessageBoxImage.Information);
                DialogResult = true;
            }
            catch (Exception ex)
            {
                if (createdPhotoPath != null && File.Exists(createdPhotoPath))
                {
                    File.Delete(createdPhotoPath);
                }

                var realError = ex.InnerException?.Message ?? ex.Message;
                MessageBox.Show($"Ошибка: {realError}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private string? GetPictureName(out string? createdPhotoPath)
        {
            createdPhotoPath = null;
            if (string.IsNullOrWhiteSpace(_selectedPhotoPath))
            {
                return _currentPictureName;
            }

            var currentPhotoPath = string.IsNullOrWhiteSpace(_currentPictureName)
                ? null
                : Path.Combine(CatalogWindow.rootPath, "Images", _currentPictureName);

            if (currentPhotoPath != null
                && string.Equals(
                    Path.GetFullPath(_selectedPhotoPath),
                    Path.GetFullPath(currentPhotoPath),
                    StringComparison.OrdinalIgnoreCase))
            {
                return _currentPictureName;
            }

            var pictureName = Guid.NewGuid() + ".jpg";
            createdPhotoPath = Path.Combine(CatalogWindow.rootPath, "Images", pictureName);

            var bitmap = new BitmapImage(new Uri(_selectedPhotoPath));
            var resized = new TransformedBitmap(
                bitmap,
                new ScaleTransform(300.0 / bitmap.PixelWidth, 200.0 / bitmap.PixelHeight));
            var encoder = new JpegBitmapEncoder();
            encoder.Frames.Add(BitmapFrame.Create(resized));
            using var file = new FileStream(createdPhotoPath, FileMode.Create);
            encoder.Save(file);

            return pictureName;
        }

        private static bool TryGetSelectedId(object? selectedValue, out int id)
        {
            return int.TryParse(selectedValue?.ToString(), out id);
        }

        private void CancelBtn_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
