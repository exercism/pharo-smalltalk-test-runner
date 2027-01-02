FROM ghcr.io/ba-st/pharo-loader:v11.0.0 AS loader
ARG GROUP_NAMES=testRunner
ARG SHA_OR_BRANCH=main
RUN pharo metacello install github://exercism/pharo-smalltalk-test-runner:$SHA_OR_BRANCH/src BaselineOfExercismTestRunner --groups=$GROUP_NAMES
RUN pharo eval --save "NoChangesLog install. \
    PharoCommandLineHandler forcePreferencesOmission: true. \
    EpMonitor reset. "
FROM ghcr.io/ba-st/pharo:v11.0.0
# Pharo keeps class comments in the changes file, so the image needs a writable one
COPY --from=loader --chown=pharo:users /opt/pharo /opt/test-runner

COPY /bin /opt/test-runner/bin

WORKDIR /opt/test-runner

 ENTRYPOINT [ "/opt/test-runner/bin/run.sh" ]
