class Target < ISM::Software
    
    def build
        super

        runMakeCommand(arguments:   "PREFIX=/usr        \
                                BUILD_STATIC_LIB=0  \
                                MANDIR=/usr/share/man",
                    path:       inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "PREFIX=/usr            \
                                BUILD_STATIC_LIB=0      \
                                MANDIR=/usr/share/man   \
                                DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
