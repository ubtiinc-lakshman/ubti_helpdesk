package com.example.ubti_helpdesk.core.data.config.di

import com.example.ubti_helpdesk.core.data.config.EnvConfig
import com.example.ubti_helpdesk.core.data.config.StageEnv

@Module
@InstallIn(SingletonComponent::class)
object EnvModule {
    @Provides
    @Singleton
    fun provideEnvConfig(): EnvConfig {
        return StageEnv // Replace with ProdEnv as needed
    }
}
