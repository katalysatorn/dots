-- Fixes for gaming - sick of applying them every game start
hl.env("PROTON_ENABLE_WAYLAND", "1")
hl.env("PROTON_VKD3D_HEAP", "1")
hl.env("VKD3D_CONFIG", "descriptor_heap,enable_experimental_features")

hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GL_GSYNC_ALLOWED", "1")
