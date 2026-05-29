$chroot_mode = "unshare";
$enable_network = 1;
$build_environment = {
    'PYTEST_ADDOPTS' => '-p no:cacheprovider',
};