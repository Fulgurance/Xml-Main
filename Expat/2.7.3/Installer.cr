class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                          \
                                 --disable-static                        \
                                 --docdir=/usr/share/doc/expat-2.5.0",
                     path: buildPath)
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
