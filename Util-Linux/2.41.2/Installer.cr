class Target < ISM::Software

    def prepare
        super

        if option(name: "Pass1")
            createDirectory(path: "#{buildPath}/var/lib/hwclock")
        end
    end

    def configure
        super

        if option(name: "Pass1")
            runConfigureCommand(arguments:      "ADJTIME_PATH=/var/lib/hwclock/adjtime      \
                                            --libdir=/usr/lib                           \
                                            --docdir=/usr/share/doc/#{versionName}      \
                                            --disable-makeinstall-chown                 \
                                            --disable-chfn-chsh                         \
                                            --disable-login                             \
                                            --disable-nologin                           \
                                            --disable-su                                \
                                            --disable-setpriv                           \
                                            --disable-runuser                           \
                                            --disable-pylibmount                        \
                                            --disable-static                            \
                                            --disable-liblastlog2                       \
                                            --without-python                            \
                                            --runstatedir=/run",
                            path:           buildPath)
        else
            runConfigureCommand(arguments:      "ADJTIME_PATH=/var/lib/hwclock/adjtime      \
                                            --bindir=/usr/bin                           \
                                            --libdir=/usr/lib                           \
                                            --docdir=/usr/share/doc/#{versionName}      \
                                            --runstatedir=/run                          \
                                            --sbindir=/usr/sbin                         \
                                            --disable-makeinstall-chown                 \
                                            --disable-chfn-chsh                         \
                                            --disable-login                             \
                                            --disable-nologin                           \
                                            --disable-su                                \
                                            --enable-setpriv                            \
                                            --disable-runuser                           \
                                            --disable-pylibmount                        \
                                            --disable-liblastlog2                       \
                                            --disable-static                            \
                                            --without-python                            \
                                            --without-systemd                           \
                                            --without-systemdsystemunitdir",
                            path:           buildPath)
        end
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
