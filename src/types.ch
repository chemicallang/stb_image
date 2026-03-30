public namespace stb_image {

public struct ImageInfo {
    public var width : int
    public var height : int
    public var components : int

    @constructor
    func make(width : int, height : int, components : int) {
        return ImageInfo { width : width, height : height, components : components }
    }
}

public struct Image {
    public var pixels : *mut u8
    public var width : int
    public var height : int
    public var components : int

    @constructor
    func make(pixels : *mut u8, width : int, height : int, components : int) {
        return Image { pixels : pixels, width : width, height : height, components : components }
    }

    func byte_len(&self) : int {
        return width * height * components
    }

    @delete
    func delete(&mut self) {
        if(pixels != null) {
            ffi::stbi_image_free(pixels as *mut void)
            pixels = null
        }
    }
}

}
