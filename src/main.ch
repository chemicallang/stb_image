using std::Result;

public namespace stb_image {

public func failure_reason() : std::string_view {
    return std::string_view(ffi::stbi_failure_reason())
}

public func set_flip_vertically_on_load(enabled : bool) {
    ffi::stbi_set_flip_vertically_on_load(if(enabled) 1 else 0)
}

public func info_from_memory(buffer : *u8, len : int) : Result<ImageInfo, std::string_view> {
    var width = 0
    var height = 0
    var components = 0
    if(ffi::stbi_info_from_memory(buffer, len, &mut width, &mut height, &mut components) == 0) {
        return Result.Err(failure_reason())
    }
    return Result.Ok(ImageInfo.make(width, height, components))
}

public func load_from_memory(buffer : *u8, len : int, desired_channels : Channels = Channels.DEFAULT) : Result<Image, std::string_view> {
    var width = 0
    var height = 0
    var components = 0
    var pixels = ffi::stbi_load_from_memory(buffer, len, &mut width, &mut height, &mut components, desired_channels as int)
    if(pixels == null) {
        return Result.Err(failure_reason())
    }
    var final_components = if(desired_channels == Channels.DEFAULT) components else desired_channels as int
    return Result.Ok(Image.make(pixels, width, height, final_components))
}

}
