class Target < ISM::Software

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}etc/xml")
        createDirectory(path: "#{stagedPath}usr/share/xml/docbook/xsl-stylesheets-nons-1.79.2")
        createDirectory(path: "#{stagedPath}usr/share/doc/docbook-xsl-nons-1.79.2")

        directories = [ "VERSION", "assembly", "common", "eclipse", "epub", "epub3", "extensions",
                        "fo", "highlighting", "html", "htmlhelp", "images", "javahelp", "lib",
                        "manpages", "params", "profiling", "roundtrip", "slides", "template", "tests",
                        "tools", "webhelp", "website", "xhtml", "xhtml-1_1", "xhtml5"]

        directories.each do |directory|
            copyDirectory(path: "#{inSourceBuildPath}#{directory}",targetPath: "#{stagedPath}usr/share/xml/docbook/xsl-stylesheets-nons-1.79.2")
        end

        moveFile(   path: "#{inSourceBuildPath}/README",
                    newPath: "#{stagedPath}usr/share/doc/docbook-xsl-nons-1.79.2/README.txt")

        moveFile(   path: "#{inSourceBuildPath}/RELEASE-NOTES*",
                    newPath: "#{stagedPath}usr/share/doc/docbook-xsl-nons-1.79.2")

        moveFile(   path: "#{inSourceBuildPath}/NEWS*",
                    newPath: "#{stagedPath}usr/share/doc/docbook-xsl-nons-1.79.2")

        createSymlink(   target: "VERSION",
                    path: "#{stagedPath}usr/share/xml/docbook/xsl-stylesheets-nons-1.79.2/VERSION.xsl",type: :symbolicLink)
    end

end
