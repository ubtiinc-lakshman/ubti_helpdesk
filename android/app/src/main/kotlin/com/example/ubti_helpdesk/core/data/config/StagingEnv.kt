package com.example.ubti_helpdesk.core.data.config

// ProdEnv.kt
object StageEnv : EnvConfig {
    override val baseUrl = "https://api.example.com"
    override val openAiKey = "prod-key"
}

interface EnvConfig {
    val baseUrl: String
    val openAiKey: String
}
