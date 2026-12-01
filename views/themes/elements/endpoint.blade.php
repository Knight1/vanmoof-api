{{--
    Per-endpoint base URL for the "elements" theme.

    Scribe has a single base_url (scribe.php) and drops metadata keys it does not know,
    so an endpoint on another host sets its URL under metadata.custom in .scribe/endpoints/*.yaml:

        metadata:
          title: Get Part State
          custom:
            baseUrl: https://bikeapi.production.vanmoof.cloud

    This file swaps $baseUrl for that one endpoint and then renders Scribe's own endpoint view,
    so the URL bar and all example requests use the right host, and Scribe theme updates still apply.
    dev.sh and the deploy workflow copy this folder to resources/views/vendor/scribe/.
--}}
@php
    $baseUrl = ($endpoint->metadata->custom['baseUrl'] ?? null) ?: $baseUrl;
    echo $__env->file(
        base_path('vendor/knuckleswtf/scribe/resources/views/themes/elements/endpoint.blade.php'),
        array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1])
    )->render();
@endphp
