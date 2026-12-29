class Target < ISM::Software

    def build
        super

        runMakeCommand( arguments:  "PREFIX=/usr                \
                                SHAREDIR=/usr/share/hwdata  \
                                SHARED=yes",
                    path:       inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand(arguments:   "DESTDIR=#{stagedPath}  \
                                PREFIX=/usr                                                     \
                                SHAREDIR=/usr/share/hwdata                                      \
                                SHARED=yes install                                              \
                                install-lib",
                    path: inSourceBuildPath)
    end

end
