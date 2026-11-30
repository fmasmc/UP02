using ReadCity.Repositories;
using System.Windows;
using ReadCity.ModelsNew;

namespace ReadCity
{
    /// <summary>
    /// Логика взаимодействия для OrderAddWindow.xaml
    /// </summary>
    public partial class OrderAddWindow : Window
    {
        private readonly int? _orderId;
        private readonly User? _currentUser;
        private readonly OrderEditorRepository _orderRepository = new();

        public OrderAddWindow(int? orderId, User? currentUser)
        {
            InitializeComponent();
            _orderId = orderId;
            _currentUser = currentUser;

            Title = _orderId.HasValue ? "Редактирование заказа" : "Добавление заказа";
            LoadEditorData();
        }

        private void LoadEditorData()
        {
            var data = _orderRepository.GetEditorData(_orderId);
            StatusBox.ItemsSource = data.Statuses;
            PickupBox.ItemsSource = data.PickupPoints;
            ProductBox.ItemsSource = data.Products;

            if (data.Order == null)
            {
                QuantityBox.Text = "1";
                return;
            }

            StatusBox.SelectedValue = data.Order.StatusId;
            PickupBox.SelectedValue = data.Order.PickupPointId;
            ProductBox.SelectedValue = data.Order.ProductId;
            QuantityBox.Text = data.Order.Quantity.ToString();

            if (data.Order.OrderDate.HasValue)
            {
                OrderDatePicker.SelectedDate = data.Order.OrderDate.Value.ToDateTime(TimeOnly.MinValue);
            }

            if (data.Order.DeliveryDate.HasValue)
            {
                DeliveryDatePicker.SelectedDate = data.Order.DeliveryDate.Value.ToDateTime(TimeOnly.MinValue);
            }
        }

        private void SaveBtn_Click(object sender, RoutedEventArgs e)
        {
            if (!TryGetSelectedId(StatusBox.SelectedValue, out var statusId)
                || !TryGetSelectedId(PickupBox.SelectedValue, out var pickupPointId))
            {
                MessageBox.Show("Заполните статус и пункт выдачи.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            if (OrderDatePicker.SelectedDate == null || DeliveryDatePicker.SelectedDate == null)
            {
                MessageBox.Show("Выберите даты заказа и выдачи.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            if (!TryGetSelectedId(ProductBox.SelectedValue, out var productId)
                || !int.TryParse(QuantityBox.Text, out var quantity)
                || quantity <= 0)
            {
                MessageBox.Show("Выберите товар и укажите корректное количество (больше 0).", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }

            try
            {
                _orderRepository.Save(
                    _orderId,
                    _currentUser?.IdUser,
                    statusId,
                    pickupPointId,
                    productId,
                    quantity,
                    DateOnly.FromDateTime(OrderDatePicker.SelectedDate.Value),
                    DateOnly.FromDateTime(DeliveryDatePicker.SelectedDate.Value));

                MessageBox.Show(_orderId.HasValue ? "Заказ обновлен!" : "Заказ добавлен!", "Успех", MessageBoxButton.OK, MessageBoxImage.Information);
                DialogResult = true;
            }
            catch (Exception ex)
            {
                var realError = ex.InnerException?.Message ?? ex.Message;
                MessageBox.Show($"Ошибка БД: {realError}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private static bool TryGetSelectedId(object? selectedValue, out int id)
        {
            return int.TryParse(selectedValue?.ToString(), out id);
        }

        private void CancelBtn_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
        }
    }
}
