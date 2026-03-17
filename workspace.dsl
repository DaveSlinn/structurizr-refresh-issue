workspace "Example Workspace" "A sample workspace to demonstrate a Structurizr issue" {

    !identifiers hierarchical
    !docs "docs"
    !adrs "adrs"

    model {

        user = person "User" "A user of the system"

        systemA = softwareSystem "System A" "The primary internal system" {
            tags "Internal System"
            webapp = container "Web Application" "Delivers the web frontend" {
            }
            api = container "API" "Provides functionality via a JSON API" {
            }
            db = container "Database" "Stores application data" {
                tags "Database"
            }
        }

        systemB = softwareSystem "System B" "An external third-party system" {
            tags "External System"
            extApi = container "External API" "Public API for integration" {
            }
            extDb = container "External Database" "Stores external data" {
                tags "Database"
            }
        }

        systemC = softwareSystem "System C" "Another internal system" {
            tags "Internal System"
            service = container "Background Service" "Processes async requests" {
            }
            store = container "Data Store" "Persists processed data" {
                tags "Database"
            }
        }

        # Relationships
        user -> systemA.webapp "Visits"
        systemA.webapp -> systemA.api "Makes API calls to"
        systemA.api -> systemA.db "Reads from and writes to"
        systemA.api -> systemB "Sends requests to"
        systemB.extApi -> systemB.extDb "Reads from and writes to"
        systemB -> systemC "Pushes updates to"
        systemC.service -> systemC.store "Reads from and writes to"
        systemA.api -> systemC.service "Queries"
    }

    views {
        properties {
            "mermaid.url" "http://localhost:3000"
            "mermaid.format" "svg"
        }

        systemLandscape landscape "Systems Landscape" {
            include *
        }

        systemContext systemA "SystemA_Context" {
            include *
        }

        container systemA "SystemA_Containers" {
            include *
        }

        systemContext systemB "SystemB_Context" {
            include *
        }

        container systemB "SystemB_Containers" {
            include *
        }

        systemContext systemC "SystemC_Context" {
            include *
        }

        container systemC "SystemC_Containers" {
            include *
        }

        styles {
            element "External System" {
                background #1e8a0f
                color #ffffff
                stroke #1e8a0f
            }
            element "Internal System" {
                background #0773af
                color #ffffff
                stroke #0773af
            }
            element "Element" {
                color #0773af
                stroke #0773af
                shape roundedbox
            }
            element "Database" {
                shape cylinder
            }
            relationship "Relationship" {
                thickness 2
            }
        }
    }

    configuration {
    }

    !plugin com.structurizr.dsl.plugin.documentation.Mermaid

}