class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --mandir=/usr/share/man",
                     path: "#{buildPath}/unix")
    end

    def build
        super

        runMakeCommand(path: "#{buildPath}/unix")
    end

    def prepareInstallation
        super

        replaceFileText(path:       "#{buildPath}unix/tclConfig.sh",
                        text:       "#{buildPath}unix",
                        newText:    "/usr/lib")

        replaceFileText(path:       "#{buildPath}unix/tclConfig.sh",
                        text:       "#{buildPath}",
                        newText:    "/usr/include")

        replaceFileText(path:       "#{buildPath}unix/pkgs/tdbc1.1.5/tdbcConfig.sh",
                        text:       "#{buildPath}unix/pkgs/tdbc1.1.5",
                        newText:    "/usr/lib/tdbc1.1.5")

        replaceFileText(path:       "#{buildPath}unix/pkgs/tdbc1.1.5/tdbcConfig.sh",
                        text:       "#{buildPath}pkgs/tdbc1.1.5/generic",
                        newText:    "/usr/include")

        replaceFileText(path:       "#{buildPath}unix/pkgs/tdbc1.1.5/tdbcConfig.sh",
                        text:       "#{buildPath}pkgs/tdbc1.1.5/library",
                        newText:    "/usr/lib/tcl8.6")

        replaceFileText(path:       "#{buildPath}unix/pkgs/tdbc1.1.5/tdbcConfig.sh",
                        text:       "#{buildPath}pkgs/tdbc1.1.5",
                        newText:    "/usr/include")

        replaceFileText(path:       "#{buildPath}unix/pkgs/itcl4.2.3/itclConfig.sh",
                        text:       "#{buildPath}unix/pkgs/itcl4.2.3",
                        newText:    "/usr/lib/itcl4.2.3")

        replaceFileText(path:       "#{buildPath}unix/pkgs/itcl4.2.3/itclConfig.sh",
                        text:       "#{buildPath}pkgs/itcl4.2.3/generic",
                        newText:    "/usr/include")

        replaceFileText(path:       "#{buildPath}unix/pkgs/itcl4.2.3/itclConfig.sh",
                        text:       "#{buildPath}pkgs/itcl4.2.3",
                        newText:    "/usr/include")

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       "#{buildPath}/unix")

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install-private-headers",
                    path:       "#{buildPath}unix")

        moveFile(   path: "#{stagedPath}usr/share/man/man3/Thread.3",
                    newPath: "#{stagedPath}usr/share/man/man3/Tcl_Thread.3")

        createSymlink(   target: "tclsh8.6",
                    path:   "#{stagedPath}/usr/bin/tclsh",
                    type:   :symbolicLinkByOverwrite)
    end

end
