class Target < ISM::Software

    def build
        super

        makeSource( arguments:  "PREFIX=/usr                \
                                SHAREDIR=/usr/share/hwdata  \
                                SHARED=yes",
                    path:       buildDirectoryPath)
    end

    def prepareInstallation
        super

        makeSource(arguments:   "DESTDIR=#{builtSoftwareDirectoryPath}#{rootPath}  \
                                PREFIX=/usr                                                     \
                                SHAREDIR=/usr/share/hwdata                                      \
                                SHARED=yes install                                              \
                                install-lib",
                    path: buildDirectoryPath)
    end

end
