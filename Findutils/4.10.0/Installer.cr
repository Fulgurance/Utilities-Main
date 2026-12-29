class Target < ISM::Software
    
    def configure
        super

        if option(name: "Pass1")
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                      \
                                     --localstatedir=/var/lib/locate     \
                                     --host=#{targetTriplet} \
                                     --build=#{getLocalToolOutput(name: "ConfigGuess")}",
                         path: inSourceBuildPath)
        else
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr  \
                                     --localstatedir=/var/lib/locate",
                         path: inSourceBuildPath)
        end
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
