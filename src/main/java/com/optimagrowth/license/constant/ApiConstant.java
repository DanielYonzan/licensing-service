package com.optimagrowth.license.constant;


/**
 * @author daniel <daniel.tamang@f1soft.com> 
 * created on 2025-07-22
 */
public interface ApiConstant {

    String API_VERSION = "v1";

    String ORGANIZATION = "organization";

    String ORGANIZATION_ID = "organizationId";

    String LICENSE_SERVICE = "license-service";

    String LICENSE_API = "/v1/organization/{organizationId}/license";

    String LICENSE_ID = "{licenseId}";

    String LICENSE_API_VERSION = "/v1/organization/{organizationId}/license/{licenseId}/{licenseVersion}";

    String LICENSE_API_VERSION_NO_ORG = "/v1/license/{licenseId}/{licenseVersion}";
}
