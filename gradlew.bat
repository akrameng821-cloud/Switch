@rem
@rem Copyright 2015 the original author or authors.
@rem
@rem Licensed under the Apache License, Version 2.0 (the "License");
@rem you may not use this file except in compliance with the License.
@rem You may obtain a copy of the License at
@rem
@rem      https://www.apache.org/licenses/LICENSE-2.0
@rem
@rem Unless required by applicable law or agreed to in writing, software
@rem distributed under the License is distributed on an "AS IS" BASIS,
@rem WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
@rem See the License for the specific language governing permissions and
@rem limitations under the License.
@rem

@if "%DEBUG%" == "" @echo off
@rem Find `app_home`
setlocal

@rem This script runs on Windows; it's a wrapper that calls the Java wrapper.
@rem Since we are uploading manually, we need the basic structure.

set APP_HOME=%CD%
set JAVA_HOME=%JAVA_HOME%

if exist "%APP_HOME%\gradle\wrapper\gradle-wrapper.jar" (
    set CLASSPATH=%APP_HOME%\gradle\wrapper\gradle-wrapper.jar
) else if exist "%USERPROFILE%\.gradle\wrapper\dists\gradle-wrapper.jar" (
    set CLASSPATH=%USERPROFILE%\.gradle\wrapper\dists\gradle-wrapper.jar
) else (
    echo Error: Could not find gradle-wrapper.jar
    exit /B 1
)

set JAVA_EXE=java.exe

if defined JAVA_HOME (
    set JAVA_EXE=%JAVA_HOME%\bin\java.exe
)

"%JAVA_EXE%" -classpath "%CLASSPATH%" org.gradle.wrapper.GradleWrapperMain %*
