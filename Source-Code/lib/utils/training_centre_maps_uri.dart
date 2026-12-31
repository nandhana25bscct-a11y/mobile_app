import '../models/training_centre.dart';

Uri trainingCentreMapsUri(TrainingCentre centre) {
  return Uri.https(
    'www.google.com',
    '/maps/search/',
    {
      'api': '1',
      'query': centre.address,
    },
  );
}
