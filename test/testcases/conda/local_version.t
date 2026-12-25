feature conda

# a missing local version compares like local version 0, so
# 1.0+abc < 1.0 = 1.0+0 < 1.0+1.abc
repo system 0 empty
repo available 0 testtags <inline>
#>=Pkg: pkg 1.0 - noarch
#>=Flv: 0
#>=Prv: pkg = 1.0
#>=Pkg: pkg 1.0+abc - noarch
#>=Flv: 0
#>=Prv: pkg = 1.0+abc
system unset conda system

evrcmp 1.0+abc 1.0
evrcmp 1.0+0 1.0
evrcmp 1.0+1.abc 1.0
evrcmp 1.0+dev 1.0
evrcmp 1.0+post 1.0
evrcmp 1.0 1.0+1
result jobs <inline>
#>job noop provides 1.0 < 1.0+1
#>job noop provides 1.0+0 = 1.0
#>job noop provides 1.0+1.abc > 1.0
#>job noop provides 1.0+abc < 1.0
#>job noop provides 1.0+dev < 1.0
#>job noop provides 1.0+post > 1.0

nextjob
job install name pkg
result transaction,problems <inline>
#>install pkg-1.0-0.noarch@available

nextjob
job install provides pkg <CONDA> 1.0+0
result transaction,problems <inline>
#>install pkg-1.0-0.noarch@available
