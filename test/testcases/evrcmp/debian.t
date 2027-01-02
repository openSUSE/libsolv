# dpkg counts a missing number as 0, so a trailing 0 after a
# non-digit part does not change the version
repo system 0 empty
system i686 deb system

evrcmp 1.0a 1.0a0
evrcmp 1.0a0 1.0a
evrcmp 1. 1.0
evrcmp 1.0~ 1.0~00
evrcmp 1.0+ 1.0+0
evrcmp 1.0-1a 1.0-1a0
evrcmp 1.0a 1.0a1
evrcmp 1.0a1 1.0a
evrcmp 1 1.0
evrcmp 1.0 1
result jobs <inline>
#>job noop provides 1.0a = 1.0a0
#>job noop provides 1.0a0 = 1.0a
#>job noop provides 1. = 1.0
#>job noop provides 1.0~ = 1.0~00
#>job noop provides 1.0+ = 1.0+0
#>job noop provides 1.0-1a = 1.0-1a0
#>job noop provides 1.0a < 1.0a1
#>job noop provides 1.0a1 > 1.0a
#>job noop provides 1 < 1.0
#>job noop provides 1.0 > 1
