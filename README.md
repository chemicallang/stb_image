# stb_image

Chemical bindings for `stb_image.h`.

## Usage

```chmod
import "chemicallang/stb_image"
```

## Example

```chemical
using namespace stb_image;
using std::Result;

public func main() : int {
    var png : [67]u8 = [137u8, 80u8, 78u8, 71u8, 13u8, 10u8, 26u8, 10u8, 0u8, 0u8, 0u8, 13u8, 73u8, 72u8, 68u8, 82u8, 0u8, 0u8, 0u8, 1u8, 0u8, 0u8, 0u8, 1u8, 8u8, 6u8, 0u8, 0u8, 0u8, 31u8, 21u8, 196u8, 137u8, 0u8, 0u8, 0u8, 10u8, 73u8, 68u8, 65u8, 84u8, 120u8, 156u8, 99u8, 248u8, 15u8, 4u8, 0u8, 9u8, 251u8, 3u8, 253u8, 160u8, 132u8, 95u8, 177u8, 0u8, 0u8, 0u8, 0u8, 73u8, 69u8, 78u8, 68u8, 174u8, 66u8, 96u8, 130u8];
    var Ok(image) = load_from_memory(&png[0], png.size() as int, Channels.RGBA) else {
        printf("load failed\n");
        return 1;
    }

    printf("%d x %d\n", image.width, image.height);
    return 0;
}
```
