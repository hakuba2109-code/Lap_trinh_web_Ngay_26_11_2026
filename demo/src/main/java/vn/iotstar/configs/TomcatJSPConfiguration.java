package vn.iotstar.configs;

import org.springframework.boot.web.servlet.server.ServletWebServerFactory;
import org.springframework.boot.web.embedded.tomcat.TomcatServletWebServerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.webresources.StandardRoot;
import org.apache.catalina.webresources.DirResourceSet;
import java.io.File;

@Configuration
public class TomcatJSPConfiguration {

    @Bean
    public ServletWebServerFactory servletWebServerFactory() {
        return new TomcatServletWebServerFactory() {
            @Override
            protected void prepareContext(Host host, ServletContextInitializer[] initializers) {
                super.prepareContext(host, initializers);
                String docBase = createTempDir("tomcat", "docbase");
                File docBaseRoot = new File(docBase);
                docBaseRoot.mkdirs();
                StandardRoot resources = new StandardRoot(host);
                resources.addPreResources(
                    new DirResourceSet(resources, "/WEB-INF/classes", docBaseRoot.getAbsolutePath(), "/"));
                resources.addPreResources(
                    new DirResourceSet(resources, "/WEB-INF/lib/", 
                        new File(System.getProperty("java.io.tmpdir")).getAbsolutePath(), "/"));
                ((Context) host.findChild("")).setResources(resources);
            }
        };
    }
}