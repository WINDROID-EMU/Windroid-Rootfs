PKG_VER="10.1-esync-xinput-dinput"
PKG_CATEGORY="Wine"
PKG_DOWNLOADABLE=1

if [ "$ARCH" = "aarch64" ]; then
    export PATH="$INIT_DIR/cache/mingw/bin:$PATH"
    WINE_ARCHS="aarch64,arm64ec,i386"
    WINE_MINGW="$INIT_DIR/cache/mingw/bin/clang"
    PKG_PRETTY_NAME="Wine ($PKG_VER) [ARM64 - FEXCore]"
else
    WINE_ARCHS="i386,x86_64"
    WINE_MINGW="gcc"
    PKG_PRETTY_NAME="Wine ($PKG_VER) [x86_64 - Box64]"
fi

if [ -n "${LOCAL_WINE_SRC:-}" ]; then
    GIT_URL="$LOCAL_WINE_SRC"
elif [ -d "$INIT_DIR/../Windroid-wine" ]; then
    GIT_URL="$INIT_DIR/../Windroid-wine"
else
    GIT_URL="https://github.com/WINDROID-EMU/Windroid-wine.git"
fi
GIT_COMMIT="c8cf1270727df17318c78e5c25d24c61e3187b61"
HOST_BUILD_CONFIGURE_ARGS="--enable-win64 --without-x"
HOST_BUILD_FOLDER="$INIT_DIR/workdir/$package/wine-tools"
HOST_BUILD_MAKE="make -j $(nproc) __tooldeps__ nls/all"
OVERRIDE_PREFIX="$(realpath $PREFIX/../wine)"
CONFIGURE_ARGS="--enable-archs=$WINE_ARCHS \
				--host=$TOOLCHAIN_TRIPLE \
				--with-wine-tools=$INIT_DIR/workdir/$package/wine-tools \
				--prefix=$OVERRIDE_PREFIX \
				--without-oss \
				--disable-winemenubuilder \
				--disable-win16 \
				--disable-tests \
				--with-x \
				--x-libraries=$PREFIX/lib \
				--x-includes=$PREFIX/include \
				--with-pulse \
				--with-gstreamer \
				--with-opengl \
				--with-gnutls \
				--with-mingw=$WINE_MINGW \
				--with-xinput \
				--with-xinput2 \
				--enable-nls \
				--without-xshm \
				--without-xxf86vm \
				--without-osmesa \
				--without-usb \
				--without-sdl \
				--without-cups \
				--without-netapi \
				--without-pcap \
				--without-gphoto \
				--without-v4l2 \
				--without-pcsclite \
				--without-wayland \
				--without-opencl \
				--without-dbus \
				--without-sane \
				--without-udev \
				--without-capi"

DEPENDENCIES="libX11 libXext libXcomposite libXrender libXcursor libXrandr libXxf86vm libXinerama libXfixes libXi Vulkan-Headers Vulkan-Loader libglvnd pulseaudio freetype libgnutls gstreamer gst-plugins-base gst-plugins-ugly gst-plugins-good gst-plugins-bad cabextract"
