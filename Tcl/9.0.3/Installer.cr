class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --mandir=/usr/share/man",
                     path: "#{inSourceBuildPath}/unix")
    end

    def build
        super

        runMakeCommand(path: "#{inSourceBuildPath}/unix")
    end

    def prepareInstallation
        super

        replaceFileText(path:       "#{inSourceBuildPath}/unix/tclConfig.sh",
                        text:       "#{inSourceBuildPath}/unix",
                        newText:    "/usr/lib")

        replaceFileText(path:       "#{inSourceBuildPath}/unix/tclConfig.sh",
                        text:       "#{inSourceBuildPath}",
                        newText:    "/usr/include")

        replaceFileText(path:       "#{inSourceBuildPath}/unix/pkgs/tdbc1.1.5/tdbcConfig.sh",
                        text:       "#{inSourceBuildPath}/unix/pkgs/tdbc1.1.5",
                        newText:    "/usr/lib/tdbc1.1.5")

        replaceFileText(path:       "#{inSourceBuildPath}/unix/pkgs/tdbc1.1.5/tdbcConfig.sh",
                        text:       "#{inSourceBuildPath}/pkgs/tdbc1.1.5/generic",
                        newText:    "/usr/include")

        replaceFileText(path:       "#{inSourceBuildPath}/unix/pkgs/tdbc1.1.5/tdbcConfig.sh",
                        text:       "#{inSourceBuildPath}/pkgs/tdbc1.1.5/library",
                        newText:    "/usr/lib/tcl8.6")

        replaceFileText(path:       "#{inSourceBuildPath}/unix/pkgs/tdbc1.1.5/tdbcConfig.sh",
                        text:       "#{inSourceBuildPath}/pkgs/tdbc1.1.5",
                        newText:    "/usr/include")

        replaceFileText(path:       "#{inSourceBuildPath}/unix/pkgs/itcl4.2.3/itclConfig.sh",
                        text:       "#{inSourceBuildPath}/unix/pkgs/itcl4.2.3",
                        newText:    "/usr/lib/itcl4.2.3")

        replaceFileText(path:       "#{inSourceBuildPath}/unix/pkgs/itcl4.2.3/itclConfig.sh",
                        text:       "#{inSourceBuildPath}/pkgs/itcl4.2.3/generic",
                        newText:    "/usr/include")

        replaceFileText(path:       "#{inSourceBuildPath}/unix/pkgs/itcl4.2.3/itclConfig.sh",
                        text:       "#{inSourceBuildPath}/pkgs/itcl4.2.3",
                        newText:    "/usr/include")

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       "#{inSourceBuildPath}/unix")

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install-private-headers",
                    path:       "#{inSourceBuildPath}/unix")

        moveFile(   path: "#{stagedPath}usr/share/man/man3/Thread.3",
                    newPath: "#{stagedPath}usr/share/man/man3/Tcl_Thread.3")

        createSymlink(   target: "tclsh8.6",
                    path:   "#{stagedPath}/usr/bin/tclsh",
                    type:   :symbolicLinkByOverwrite)
    end

end
