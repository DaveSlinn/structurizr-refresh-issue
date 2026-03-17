## Scope

Lorem ipsum dolor sit amet, consectetur adipiscing elit.

### Project Scope

```mermaid
%% filename: architecture_beta
architecture-beta
    group api(cloud)[API]

    service db(database)[Database] in api
    service disk1(disk)[Storage] in api
    service disk2(disk)[Storage] in api
    service server(server)[Server] in api

    db:L -- R:server
    disk1:T -- B:server
    disk2:T -- B:db
```

#### In Scope
- Lorem ipsum dolor sit amet
- Consectetur adipiscing elit
- Sed do eiusmod tempor incididunt

#### Out of Scope
- Ut enim ad minim veniam
- Quis nostrud exercitation ullamco