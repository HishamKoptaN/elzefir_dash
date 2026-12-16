import 'package:material_ui/material_ui.dart';

import '../../domain/service_entity.dart';

class ServiceFormControllers {
  ServiceFormControllers(ServiceEntity? service, int nextOrder)
    : name = TextEditingController(text: service?.name),
      title = TextEditingController(text: service?.title),
      description = TextEditingController(text: service?.description),
      price = TextEditingController(text: '${service?.price ?? 0}'),
      priceUnit = TextEditingController(text: service?.priceUnit),
      type = TextEditingController(text: service?.type),
      image = TextEditingController(text: service?.image),
      order = TextEditingController(text: '${service?.order ?? nextOrder}');

  final TextEditingController name;
  final TextEditingController title;
  final TextEditingController description;
  final TextEditingController price;
  final TextEditingController priceUnit;
  final TextEditingController type;
  final TextEditingController image;
  final TextEditingController order;

  void dispose() {
    name.dispose();
    title.dispose();
    description.dispose();
    price.dispose();
    priceUnit.dispose();
    type.dispose();
    image.dispose();
    order.dispose();
  }
}
