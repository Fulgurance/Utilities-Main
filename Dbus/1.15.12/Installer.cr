class Target < ISM::Software

    module Default
        Feature = "X11"
        Enabled = "-Dx11_autolaunch=enabled"
        Disabled = "-Dx11_autolaunch=disabled"
    end

    def prepare
        @buildDirectory = true
        super
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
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
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})

        if option(name: "Openrc")
            prepareOpenrcServiceInstallation(   path:   "#{workPath}/Dbus-Init.d",
                                                name:   "dbus")
        end

        createSymlink(   target: "/var/lib/dbus/machine-id",
                    path:   "#{stagedPath}etc/machine-id",
                    type:   :symbolicLink)
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def install
        super

        runDbusUuidgenCommand(arguments: "--ensure")
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

    def deploy
        super


        if autoDeployServices
            if option(name: "Openrc")
                runRcUpdateCommand(arguments: "add dbus default")
            end
        end
    rescue ismFailure
        ISM::Error.propagate(ismFailure)
    end

end
