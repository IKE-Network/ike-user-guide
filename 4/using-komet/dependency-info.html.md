---
date_published: 2026-12-12
date_modified: 2026-12-12
canonical_url: https://ike.network/ike-user-guide/using-komet/dependency-info.html
---

# Maven Coordinates

## Apache Maven

```
<dependency>
  <groupId>network.ike.guides</groupId>
  <artifactId>using-komet</artifactId>
  <version>4</version>
  <type>pom</type>
</dependency>
```

## Apache Ivy

```
<dependency org="network.ike.guides" name="using-komet" rev="4">
  <artifact name="using-komet" type="pom" />
</dependency>
```

## Groovy Grape

```
@Grapes(
@Grab(group='network.ike.guides', module='using-komet', version='4')
)
```

## Gradle/Grails

```
implementation 'network.ike.guides:using-komet:4'
```

## Scala SBT

```
libraryDependencies += "network.ike.guides" % "using-komet" % "4"
```

## Leiningen

```
[network.ike.guides/using-komet "4"]
```
