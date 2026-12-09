# Cookbook:: :: rb-alarm-engine
#
# Resource:: config
#

unified_mode true
actions :add, :remove
default_action :add

attribute :user, kind_of: String, default: 'redborder-alarm-engine'
attribute :group, kind_of: String, default: 'redborder-alarm-engine'

attribute :rb_alarm_engine_config_dir, kind_of: String, default: '/etc/redborder-alarm-engine'

attribute :redis_password, kind_of: String
attribute :redis_url, kind_of: String, default: 'redis.service:26379'
attribute :redis_sentinel_addrs, kind_of: Array, default: ['redis.service:26380']
attribute :redis_sentinel_master, kind_of: String, default: 'mymaster'
attribute :redis_sentinel_password, kind_of: String
# Token for the webui /api/v1/internal API. Derived from the webui secret when not given.
attribute :internal_api_token, kind_of: String
