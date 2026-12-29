#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ldap.h>

int main(void) {
    LDAP *ld = NULL;
    int rc;
    int protocol_version = LDAP_VERSION3;

    // Connection and credential details (using public test server values)
    const char *ldap_uri = "ldap://ldap.forumsys.com:389";
    const char *user_dn  = "uid=einstein,dc=example,dc=com";
    const char *password = "password";

    // 1. Initialize the LDAP session
    rc = ldap_initialize(&ld, ldap_uri);
    if (rc != LDAP_SUCCESS) {
        fprintf(stderr, "ldap_initialize failed: %s\n", ldap_err2string(rc));
        return EXIT_FAILURE;
    }

    // 2. Enforce LDAPv3 (OpenLDAP defaults to v2 otherwise)
    rc = ldap_set_option(ld, LDAP_OPT_PROTOCOL_VERSION, &protocol_version);
    if (rc != LDAP_OPT_SUCCESS) {
        fprintf(stderr, "Failed to set LDAPv3: %s\n", ldap_err2string(rc));
        ldap_unbind_ext_s(ld, NULL, NULL);
        return EXIT_FAILURE;
    }

    // 3. Prepare credentials structure
    struct berval cred;
    cred.bv_val = (char *)password;
    cred.bv_len = strlen(password);

    // 4. Perform synchronous simple bind
    rc = ldap_sasl_bind_s(ld, user_dn, LDAP_SASL_SIMPLE, &cred, NULL, NULL, NULL);
    if (rc != LDAP_SUCCESS) {
        fprintf(stderr, "Authentication failed: %s\n", ldap_err2string(rc));
        ldap_unbind_ext_s(ld, NULL, NULL);
        return EXIT_FAILURE;
    }

    printf("Authentication successful for %s!\n", user_dn);

    // 5. Clean up and close connection
    ldap_unbind_ext_s(ld, NULL, NULL);
    return EXIT_SUCCESS;
}

