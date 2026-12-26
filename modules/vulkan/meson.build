vulkan_loader_dep = dependency('vulkan')
if vulkan_loader_dep.found()
	
	vulkan_headers = include_directories('source/')
	vulkan_sources = files(

		# Fixed sources.
		'source/vulkan/core.d',
		'source/vulkan/defines.d',
		'source/vulkan/eh.d',
		'source/vulkan/loader.d',
		'source/vulkan/patches.d',
		'source/vulkan/win32.d',
	)
	vulkan_lib = static_library(
		'nuvk_vulkan',
		vulkan_sources,
		include_directories: vulkan_headers,
		dependencies: [vulkan_loader_dep, numem_dep.as_shared(), nulib_dep.as_shared()],
		d_module_versions: [d_vk_version],
		pic: true,
		install: true,
	)

	# Installation.
	pkgc.generate(
		name: 'nuvk_vulkan',
		libraries: [vulkan_lib],
		subdirs: 'd/vulkan',
		version: meson.project_version(),
		description: 'NuVK Vulkan Glue'
	)
	install_subdir('source/vulkan/', install_dir: 'include/d/vulkan/')
	vulkan_dep = declare_dependency(
		include_directories: vulkan_headers,
		d_module_versions: [d_vk_version],
		link_with: vulkan_lib
	)

endif