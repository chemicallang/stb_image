public namespace stb_image {

protected struct ffi {
    @extern
    func stbi_load_from_memory(buffer : *u8, len : int, x : *mut int, y : *mut int, channels_in_file : *mut int, desired_channels : int) : *mut u8;

    @extern
    func stbi_info_from_memory(buffer : *u8, len : int, x : *mut int, y : *mut int, comp : *mut int) : int;

    @extern
    func stbi_failure_reason() : *char;

    @extern
    func stbi_image_free(ptr : *mut void) : void;

    @extern
    func stbi_set_flip_vertically_on_load(flag_true_if_should_flip : int) : void;
}

}
