node default {
  package { 'apache2':
    ensure => installed,
  }
  service { 'apache2':
    ensure => running,
    enable => true,
    require => Package['apache2'],
  }
  file { '/var/www/html/index.html':
    content => "<h1>Puppet Masterless Lab - SUCCESS</h1><p>Applied at $(date)</p>",
    require => Package['apache2'],
    notify => Service['apache2'],
  }
}
