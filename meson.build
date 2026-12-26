project('nuvk', 'd', version: '1.0.0', 
	meson_version: '>=1.4.0'
)

# Add bitfields support.
add_project_arguments('-preview=bitfields', language: 'd')

pkgc = import('pkgconfig')

# Dependencies.
nurt_dep = dependency('nurt', required: true, fallback: ['nurt', 'nurt_dep'])
numem_dep = dependency('numem', required: true, fallback: ['numem', 'numem_dep'])
nulib_dep = dependency('nulib', required: true, fallback: ['nulib', 'nulib_dep'])

subdir('modules/vulkan')