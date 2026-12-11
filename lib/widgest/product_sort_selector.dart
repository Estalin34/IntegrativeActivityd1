import 'package:material_ui/material_ui.dart';

import '../utils/product_sort.dart';

class ProductSortSelector extends StatelessWidget {
  final ProductSort order;
  final ValueChanged<ProductSort> onChanged;

  const ProductSortSelector({
    super.key,
    required this.order,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.sort),
        const SizedBox(width: 8),
        const Text('Ordenar:'),
        const SizedBox(width: 12),
        Expanded(
          child: DropdownButton<ProductSort>(
            value: order,
            isExpanded: true,
            items: const [
              DropdownMenuItem(
                value: ProductSort.original,
                child: Text('Orden original'),
              ),
              DropdownMenuItem(
                value: ProductSort.priceAscending,
                child: Text('Precio: menor a mayor'),
              ),
              DropdownMenuItem(
                value: ProductSort.priceDescending,
                child: Text('Precio: mayor a menor'),
              ),
              DropdownMenuItem(
                value: ProductSort.ratingDescending,
                child: Text('Mejor calificación'),
              ),
            ],
            onChanged: (value) {
              if (value != null) onChanged(value);
            },
          ),
        ),
      ],
    );
  }
}
