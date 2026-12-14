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
  <version>3</version>
  <type>pom</type>
</dependency>
```

## Apache Ivy

```
<dependency org="network.ike.guides" name="ike-user-guide" rev="3">
  <artifact name="ike-user-guide" type="pom" />
</dependency>
```

## Groovy Grape

```
@Grapes(
@Grab(group='network.ike.guides', module='ike-user-guide', version='3')
)
```

## Gradle/Grails

```
implementation 'network.ike.guides:ike-user-guide:3'
```

## Scala SBT

```
libraryDependencies += "network.ike.guides" % "ike-user-guide" % "3"
```

## Leiningen

```
[network.ike.guides/ike-user-guide "3"]
```
