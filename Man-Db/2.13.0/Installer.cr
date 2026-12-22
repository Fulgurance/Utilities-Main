class Target < ISM::Software

    def configure
        super

        runConfigureCommand(arguments:  "--prefix=/usr                          \
                                    --docdir=/usr/share/doc/#{versionName}  \
                                    --sysconfdir=/etc                       \
                                    --disable-setuid                        \
                                    --enable-cache-owner=bin                \
                                    --with-browser=/usr/bin/lynx            \
                                    --with-vgrind=/usr/bin/vgrind           \
                                    --with-grap=/usr/bin/grap               \
                                    --with-systemdtmpfilesdir=              \
                                    --with-systemdsystemunitdir=",
                        path:       buildPath)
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
