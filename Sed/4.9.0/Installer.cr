class Target < ISM::Software
    
    def configure
        super

        if option(name: "Pass1")
            runConfigureCommand(arguments:  "--prefix=/usr  \
                                        --host=#{chrootSystemTarget}",
                            path:       buildPath)
        else
            runConfigureCommand(arguments:  "--prefix=/usr",
                            path:       buildPath)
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
