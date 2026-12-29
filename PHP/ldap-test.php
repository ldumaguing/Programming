<?php
// Use ldaps:// on port 636, or ldap:// on port 389 with ldap_start_tls()
$ldapUri  = 'ldap://ldap.forumsys.com';
$bindDn   = 'cn=read-only-admin,dc=example,dc=com';
$bindPass = 'password';
$baseDn   = 'dc=example,dc=com';

// 1. Initialize connection (returns an LDAP\Connection instance in PHP 8.1+)
$ldap = ldap_connect($ldapUri);
if (!$ldap) {
    exit('Could not parse LDAP URI.');
}

// 2. Set required LDAPv3 protocol options
ldap_set_option($ldap, LDAP_OPT_PROTOCOL_VERSION, 3);
ldap_set_option($ldap, LDAP_OPT_REFERRALS, 0);
ldap_set_option($ldap, LDAP_OPT_NETWORK_TIMEOUT, 10);

// Uncomment if using unencrypted ldap:// on port 389 to upgrade to TLS:
// if (!ldap_start_tls($ldap)) { exit('Failed to start TLS: ' . ldap_error($ldap)); }

// 3. Authenticate (bind) to the server
if (!@ldap_bind($ldap, $bindDn, $bindPass)) {
    exit('LDAP bind failed: ' . ldap_error($ldap));
}

// 4. Safely escape user input before building the search filter
$username = 'einstein';
$safeUser = ldap_escape($username, '', LDAP_ESCAPE_FILTER);
$filter   = "(uid={$safeUser})"; // Use (sAMAccountName={$safeUser}) for Active Directory
$attrs    = ['cn', 'mail', 'uid'];

// 5. Execute search and fetch results
$search  = ldap_search($ldap, $baseDn, $filter, $attrs);
$entries = ldap_get_entries($ldap, $search);

if ($entries['count'] > 0) {
    echo 'DN: ' . $entries[0]['dn'] . PHP_EOL;
    echo 'Name: ' . ($entries[0]['cn'][0] ?? 'N/A') . PHP_EOL;
    echo 'Email: ' . ($entries[0]['mail'][0] ?? 'N/A') . PHP_EOL;
} else {
    echo 'No matching user found.' . PHP_EOL;
}

// 6. Close connection
ldap_unbind($ldap);
?>

