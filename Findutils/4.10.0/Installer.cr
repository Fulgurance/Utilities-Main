class Target < ISM::Software
    
    def configure
        super

        if option("Pass1")
            configureSource(arguments:  "--prefix=/usr                      \
                                        --localstatedir=/var/lib/locate     \
                                        --host=#{chrootSystemTarget} \
                                        --build=$(build-aux/config.guess)",
                            path:       buildDirectoryPath)
        else
            configureSource(arguments:  "--prefix=/usr  \
                                        --localstatedir=/var/lib/locate",
                            path:       buildDirectoryPath)
        end
    end
    
    def build
        super

        makeSource(path: buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}#{rootPath} install",
                    path:       buildDirectoryPath)
    end

end
