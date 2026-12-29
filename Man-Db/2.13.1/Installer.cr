class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                          \
                                 --docdir=/usr/share/doc/#{versionName}  \
                                 --sysconfdir=/etc                       \
                                 --disable-setuid                        \
                                 --enable-cache-owner=bin                \
                                 --with-browser=/usr/bin/lynx            \
                                 --with-vgrind=/usr/bin/vgrind           \
                                 --with-grap=/usr/bin/grap               \
                                 --with-systemdtmpfilesdir=              \
                                 --with-systemdsystemunitdir=",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
