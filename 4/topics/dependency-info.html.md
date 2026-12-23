---
date_published: 2026-12-12
date_modified: 2026-12-12
canonical_url: https://ike.network/ike-user-guide/topics/dependency-info.html
---

# Maven Coordinates

## Apache Maven

```
<dependency>
  <groupId>network.ike.guides</groupId>
  <artifactId>topics</artifactId>
  <version>4</version>
  <type>pom</type>
</dependency>
```

## Apache Ivy

```
<dependency org="network.ike.guides" name="topics" rev="4">
  <artifact name="topics" type="pom" />
</dependency>
```

## Groovy Grape

```
@Grapes(
@Grab(group='network.ike.guides', module='topics', version='4')
)
```

## Gradle/Grails

```
implementation 'network.ike.guides:topics:4'
```

## Scala SBT

```
libraryDependencies += "network.ike.guides" % "topics" % "4"
```

## Leiningen

```
[network.ike.guides/topics "4"]
```
