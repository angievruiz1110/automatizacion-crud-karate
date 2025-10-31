plugins {
    id("java")
}

group = "org.example"
version = "1.0-SNAPSHOT"

repositories {
    mavenCentral()
}

dependencies {
    // JUnit 5
    testImplementation(platform("org.junit:junit-bom:5.9.1"))
    testImplementation("org.junit.jupiter:junit-jupiter")
    testImplementation("ch.qos.logback:logback-classic:1.4.11")
    // Karate
    testImplementation("com.intuit.karate:karate-junit5:1.4.1")
}

sourceSets {
    test {
        java.srcDirs("src/test/java")
        resources.srcDirs("src/test/resources")
    }
}



tasks.test {
    useJUnitPlatform()
}
tasks.processTestResources {
    duplicatesStrategy = DuplicatesStrategy.EXCLUDE
}