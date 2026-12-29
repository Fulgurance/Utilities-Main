class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --sysconfdir=/etc   \
                                 --with-xz           \
                                 --with-zstd         \
                                 --disable-manpages  \
                                 --with-zlib",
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

        createDirectory(path: "#{stagedPath}/usr/sbin")
        createDirectory(path: "#{stagedPath}/usr/bin")

        createSymlink(   target: "../bin/kmod",
                    path:   "#{stagedPath}/usr/sbin/depmod",
                    type:   :symbolicLinkByOverwrite)

        createSymlink(   target: "../bin/kmod",
                    path:   "#{stagedPath}/usr/sbin/insmod",
                    type:   :symbolicLinkByOverwrite)

        createSymlink(   target: "../bin/kmod",
                    path:   "#{stagedPath}/usr/sbin/modinfo",
                    type:   :symbolicLinkByOverwrite)

        createSymlink(   target: "../bin/kmod",
                    path:   "#{stagedPath}/usr/sbin/modprobe",
                    type:   :symbolicLinkByOverwrite)

        createSymlink(   target: "../bin/kmod",
                    path:   "#{stagedPath}/usr/sbin/rmmod",
                    type:   :symbolicLinkByOverwrite)

        createSymlink(   target: "kmod",
                    path:   "#{stagedPath}/usr/bin/lsmod",
                    type:   :symbolicLinkByOverwrite)
    end

end
