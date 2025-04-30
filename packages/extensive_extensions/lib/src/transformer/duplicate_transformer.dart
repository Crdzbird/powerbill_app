import 'dart:async';

class _MapToStreamSink<S, T> implements EventSink<S> {
  _MapToStreamSink(this._outputSink, this._value);
  final T _value;
  final EventSink<T> _outputSink;

  @override
  void add(S data) => _outputSink.add(_value);

  @override
  void addError(Object e, [StackTrace? st]) => _outputSink.addError(e, st);

  @override
  void close() => _outputSink.close();
}

class MapToStreamTransformer<S, T> extends StreamTransformerBase<S, T> {
  MapToStreamTransformer(this.value);

  final T value;

  @override
  Stream<T> bind(Stream<S> stream) => Stream.eventTransformed(
    stream,
    (sink) => _MapToStreamSink<S, T>(sink, value),
  );
}

extension MapToExtension<S> on Stream<S> {
  Stream<T> mapTo<T>(T value) => MapToStreamTransformer<S, T>(value).bind(this);
  Stream<R> mapToFunction<R>(R Function(S) func) => map((data) => func(data));
}
