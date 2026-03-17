## Solution Architecture

### Conceptual Architecture

Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.

![](embed:landscape)

### Logical Architecture

Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.

### Physical Architecture

Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.

### System Context Diagrams

#### System A Context

![](embed:SystemA_Context)

#### System B Context

![](embed:SystemB_Context)

#### System C Context

![](embed:SystemC_Context)

### Container Diagrams

#### System A Containers

![](embed:SystemA_Containers)

#### System B Containers

![](embed:SystemB_Containers)

#### System C Containers

![](embed:SystemC_Containers)

### Sequence and Flow Diagrams

You can embed an image in the docs like this:
```
![Sequence Diagram](images/sequence.png)
```

![Sequence Diagram](images/sequence.png)

Or alternatively, you can use a Mermaid script and enabled the Structurizr mermaid rendering plugin.

```json
    ...
    views {
        properties {
            "mermaid.url" "http://localhost:3000"
            "mermaid.format" "svg"
        }
    }

    !plugin com.structurizr.dsl.plugin.documentation.Mermaid 
    ...
```

#### Sample sequence diagram of a code flow of Structurizr Mermaid rendering logic:

```mermaid
%% filename: my-diagram-name
sequenceDiagram
    participant Parser as StructurizrDslParser
    participant PContext as PluginDslContext
    participant Encoder as MermaidEncoder
    participant Doc as Documentation Section

    Note over Parser: Parsing workspace.dsl
    Parser->>Parser: Encounter "!plugin ...Mermaid"
    Parser->>PContext: new PluginDslContext(...)
    Note over Parser: End of plugin block triggers execution
    Parser->>PContext: end()
    create participant Plugin
    PContext->>Plugin: new Mermaid()
    PContext->>Plugin: run(pluginContext)
    Plugin->>Plugin: Get Workspace & Documentables
    loop For each Documentable Element
        loop For each Documentation Section
            Plugin->>Doc: getContent()
            Note over Plugin: Match Regex "```mermaid ... ```"
            loop For each Mermaid Block found
                Plugin->>Plugin: Extract script content
                Plugin->>Encoder: encode(script, compress=true)
                Note right of Encoder: JSON Wrapping
                Encoder->>Encoder: Wrap in JSON { "code": "...", "mermaid": {...} }
                Note right of Encoder: Compression (pako)
                Encoder->>Encoder: Deflate (Zip) string
                Encoder->>Encoder: Base64 Encode bytes
                Encoder-->>Plugin: Return "pako:<base64_string>"
                Plugin->>Plugin: Get "mermaid.url" property (e.g., https://mermaid.ink)
                Plugin->>Plugin: Format Markdown: ![](url/format/encodedString)
                Plugin->>Doc: setContent(replacedMarkdown)
            end
        end
    end
    Note over Parser: Parsing continues...
```

### Data Architecture

Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nemo enim ipsam voluptatem quia voluptas sit aspernatur.
