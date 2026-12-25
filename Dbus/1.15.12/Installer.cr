class Target < ISM::Software

    module Default
        Feature = "X11"
        Enabled = "-Dx11_autolaunch=enabled"
        Disabled = "-Dx11_autolaunch=disabled"
    end

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        platformOptions = Default::Disabled

        if option(name: Default::Feature)
            platformOptions = Default::Enabled
        end

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                                  \
                                    --reconfigure                                           \
                                    #{@buildDirectoryNames["MainBuild"]}                    \
                                    --prefix=/usr                                           \
                                    #{platformOptions}                                      \
                                    --localstatedir=/var                                    \
                                    -Dxml_docs=disabled                                     \
                                    -Ddoxygen_docs=disabled                                 \
                                    -Dducktype_docs=disabled                                \
                                    -Ddbus_user=messagebus                                  \
                                    -Dembedded_tests=false                                  \
                                    -Dinstalled_tests=false                                 \
                                    -Dsystem_pid_file=/run/dbus/dbus.pid                    \
                                    -Dsystem_socket=/run/dbus/system_bus_socket",
                        path:       sourcePath)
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

        createSymlink(   target: "/var/lib/dbus/machine-id",
                    path:   "#{stagedPath}etc/machine-id",
                    type:   :symbolicLink)
    end

end
