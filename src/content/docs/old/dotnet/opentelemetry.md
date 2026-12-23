---
title: opentelemetry
---

```sh
dotnet add package OpenTelemetry.Extensions.Hosting

dotnet add package --prerelease OpenTelemetry.Instrumentation.AspNetCore
dotnet add package --prerelease OpenTelemetry.Instrumentation.EntityFrameworkCore
dotnet add package --prerelease OpenTelemetry.Instrumentation.GrpcNetClient
dotnet add package --prerelease OpenTelemetry.Instrumentation.Http
dotnet add package --prerelease OpenTelemetry.Instrumentation.StackExchangeRedis

dotnet add package OpenTelemetry.Exporter.OpenTelemetryProtocol
dotnet add package OpenTelemetry.Exporter.Console

//.WithTracing(b => b
//    .AddAspNetCoreInstrumentation()
//    .AddEntityFrameworkCoreInstrumentation()
//    .AddGrpcClientInstrumentation()
//    .AddHttpClientInstrumentation()
//    .AddOtlpExporter(opt =>
//    { opt.Endpoint = new Uri(configuration["OtlpExporter:Endpoint"]); }));
//    .AddConsoleExporter()


Grafana
docker run -d -p 3000:3000 --name grafana grafana/grafana
http://localhost:3000 admin|admin
grafana: 3000


Prometheus
docker run -d -p 9090:9090 --name prometheus prom/prometheus

otel-collector
  image: otel/opentelemetry-collector:0.85.0
jaeger
  image: jaegertracing/all-in-one
prometheus
  image: prom/prometheus
grafana
  image: grafana/grafana

helm repo add open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts
```
