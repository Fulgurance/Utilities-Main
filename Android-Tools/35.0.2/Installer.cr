class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runCmakeCommand(arguments:      "-DCMAKE_INSTALL_PREFIX=/usr            \
                                        -DCMAKE_BUILD_TYPE=Release              \
                                        -DCMAKE_FIND_PACKAGE_PREFER_CONFIG=ON   \
                                        -Dprotobuf_MODULE_COMPATIBLE=ON         \
                                        -DANDROID_TOOLS_LIBUSB_ENABLE_UDEV=ON   \
                                        -DANDROID_TOOLS_USE_BUNDLED_LIBUSB=ON   \
                                        -B #{buildPath}                \
                                        -G Ninja",
                        path:           sourcePath)
    end

    def build
        super

        runCmakeCommand(arguments:      "--build #{buildPath}",
                        path:           sourcePath)
    end

    def prepareInstallation
        super

        runCmakeCommand(arguments:      "--install #{buildPath}",
                        path:           sourcePath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
