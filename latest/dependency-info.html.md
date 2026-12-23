---
date_published: 2026-12-12
date_modified: 2026-12-12
canonical_url: https://ike.network/ike-user-guide/dependency-info.html
---

# Maven Coordinates

## Apache Maven

```
<dependency>
  <groupId>network.ike.guides</groupId>
  <artifactId>ike-user-guide</artifactId>
  <version>4</version>
  <type>pom</type>
</dependency>
```

## Apache Ivy

```
<dependency org="network.ike.guides" name="ike-user-guide" rev="4">
  <artifact name="ike-user-guide" type="pom" />
</dependency>
```

## Groovy Grape

```
@Grapes(
@Grab(group='network.ike.guides', module='ike-user-guide', version='4')
)
```

## Gradle/Grails

```
implementation 'network.ike.guides:ike-user-guide:4'
```

## Scala SBT

```
libraryDependencies += "network.ike.guides" % "ike-user-guide" % "4"
```

## Leiningen

```
[network.ike.guides/ike-user-guide "4"]
```
