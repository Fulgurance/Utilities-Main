class Target < ISM::Software

    def configure
        super

        configureSource(arguments:  "--prefix=/usr      \
                                    --sysconfdir=/etc   \
                                    --with-xz           \
                                    --with-zstd         \
                                    --disable-manpages  \
                                    --with-zlib",
                        path:       buildDirectoryPath)
    end

    def build
        super

        makeSource(path: buildDirectoryPath)
    end

    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}/#{rootPath} install",
                    path:       buildDirectoryPath)

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/sbin")
        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin")

        makeLink(   target: "../bin/kmod",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/sbin/depmod",
                    type:   :symbolicLinkByOverwrite)

        makeLink(   target: "../bin/kmod",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/sbin/insmod",
                    type:   :symbolicLinkByOverwrite)

        makeLink(   target: "../bin/kmod",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/sbin/modinfo",
                    type:   :symbolicLinkByOverwrite)

        makeLink(   target: "../bin/kmod",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/sbin/modprobe",
                    type:   :symbolicLinkByOverwrite)

        makeLink(   target: "../bin/kmod",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/sbin/rmmod",
                    type:   :symbolicLinkByOverwrite)

        makeLink(   target: "kmod",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin/lsmod",
                    type:   :symbolicLinkByOverwrite)
    end

end
