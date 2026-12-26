project('nuvk', 'd', version: '1.0.0', 
	meson_version: '>=1.4.0'
)

# List of valid version identifiers.
VK_VERSIONS = {
	'1.0': 'VK_VERSION_1_0',
	'1.1': 'VK_VERSION_1_1',
	'1.2': 'VK_VERSION_1_2',
	'1.3': 'VK_VERSION_1_3',
	'1.4': 'VK_VERSION_1_4',
}

# Detect the Vulkan Version requested.
vk_version = get_option('vulkan_version')
if vk_version == 'latest'
	vk_version = VK_VERSIONS.keys()[-1]
endif

d_vk_version = VK_VERSIONS[vk_version]


# Add bitfields support.
add_project_arguments('-preview=bitfields', language: 'd')
pkgc = import('pkgconfig')

# Dependencies.
nurt_dep = dependency('nurt', required: true, fallback: ['nurt', 'nurt_dep'])
numem_dep = dependency('numem', required: true, fallback: ['numem', 'numem_dep'])
nulib_dep = dependency('nulib', required: true, fallback: ['nulib', 'nulib_dep'])

subdir('modules/vulkan')