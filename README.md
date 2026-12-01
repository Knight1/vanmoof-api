# vanmoof-api

## API Endpoints

- ```https://my.vanmoof.com/api/v8``` *-> Old API Endpoint but still usable*
- ```https://api.vanmoof-api.com```
- ```https://tenjin.vanmoof.com/api/v1```
- ```https://m2m.vanmoof.com```
- ```https://bikecomm.vanmoof.com```  
*The Following APIs are used for SA5 and later bikes*
- ```https://notification.production.vanmoof.cloud``` 
- ```https://vehicleregistry.production.vanmoof.cloud```
- ```https://bikeapi.production.vanmoof.cloud```
- ```https://fima.production.vanmoof.cloud/v1```
- ```https://firmwaremanagement.production.vanmoof.cloud/v3```
- ```https://subscription.production.vanmoof.cloud```
- ```https://biketracking.production.vanmoof.cloud```
- ```https://biketracking.production.vanmoof.cloud/v2```
- ```https://ahu1bmlh6eiku-ats.iot.eu-central-1.amazonaws.com``` *-> AWS IoT Core*
*The following APIs are only used by partners (see [Partners](#partners))*
- ```https://bikelogger.vanmoof.com/log``` / ```https://bikelogger.vanmoof.com/api``` *-> bike log upload*
- ```https://bikehealth.production.vanmoof.cloud``` *-> bike error history, health articles*
- ```https://api-bike-passport.vanmoof.com/api/v1``` *-> bike passport v1*
- ```https://bikepassport.production.vanmoof.cloud/v2``` *-> bike passport v2*
- ```https://partners.auth.vanmoof.com``` *-> Auth0 tenant for partner login*

### deprecated 

```v8/getBikeDataHash```, ```v8/getCustomerDataHash```, ```v8/getDevices```, ```v8/registrationToken```, ```biketracking v1/rider/bikes```.

## Staging API
```
curl --location --request POST 'https://api-staging.vanmoof-api.com/v8/createCustomer' \
--header 'Api-Key: fcb38d47-f14b-30cf-843b-26283f6a5819' \
--data ''
```

```
{
    "error": "Your Api-Key is invalid for this operation. Please contact VanMoof.",
    "message": "API key expired"
}
```

### Shodan / censys

Search for: "Vanmoof API"

### crt.sh

[https://crt.sh/?q=vanmoof.cloud]()  
[https://crt.sh/?q=vanmoof-api.com]()  
[https://crt.sh/?q=vanmoof.com]()

### blue.team

[blue.team](https://blue.team) uses the same self-signed Certificate for all Customers  

```
censys Search: "services.tls.certificates.leaf_data.fingerprint: 32fb747d5588a32ac8e2ba2c8e92af2009a38ffa3aafa59bdb39e8e4b8c2ddd1 or services.tls.certificates.chain.fingerprint: 32fb747d5588a32ac8e2ba2c8e92af2009a38ffa3aafa59bdb39e8e4b8c2ddd1"
```
