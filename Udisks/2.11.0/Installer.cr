class Target < ISM::Software

    def configure
        super

        runConfigureCommand(arguments:  "--prefix=/usr          \
                                    --sysconfdir=/etc       \
                                    --localstatedir=/var    \
                                    --disable-gtk-doc-html  \
                                    --enable-introspection=#{option(name: "Gobject-Introspection") ? "yes" : "no"}    \
                                    --disable-static",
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
