class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                              \
                                    --reconfigure                                       \
                                    #{@buildDirectoryNames["MainBuild"]}                \
                                    --prefix=/usr                                       \
                                    --buildtype=release                                 \
                                    -Dprebuilt_server=scrcpy-server.apk                 \
                                    -Dusb=#{option(name: "Libusb") ? "true" : "false"}",
                            path: sourcePath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})

        deleteFile(path: "#{stagedPath}/usr/share/applications/scrcpy-console.desktop")
        deleteFile(path: "#{stagedPath}/usr/share/applications/scrcpy.desktop")
    end

end
