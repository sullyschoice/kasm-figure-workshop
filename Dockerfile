# Kasm base image tag. Images built on 1.20+ bases do not run on Kasm 1.19 and older.
#   1.19.0-rolling-daily -> Kasm 1.19 and older (default)
#   develop              -> Kasm 1.20 (until a 1.20 rolling base tag is published)
ARG BASE_TAG=1.19.0-rolling-daily

# The desktop base already has Google Chrome and GIMP
FROM kasmweb/ubuntu-noble-desktop:${BASE_TAG}
USER root

ENV HOME=/home/kasm-default-profile
ENV STARTUPDIR=/dockerstartup
ENV INST_SCRIPTS=$STARTUPDIR/install
WORKDIR $HOME

######### Customize Container Here ###########

# The monthly image rebuild brings Blender LTS and Claude Code updates
ENV UV_TOOL_DIR=/opt/figure/tools \
    UV_TOOL_BIN_DIR=/opt/figure/bin \
    UV_PYTHON_INSTALL_DIR=/opt/figure/python \
    DISABLE_AUTOUPDATER=1 \
    PATH=/opt/figure/bin:/opt/npm-global/bin:$PATH

COPY ./src/figure/install/ $INST_SCRIPTS/figure/
RUN bash $INST_SCRIPTS/figure/install_tools.sh
COPY ./src/figure/blender/ /tmp/figure-build/
COPY --chmod=755 ./src/figure/scripts/blender.sh /opt/figure/scripts/
RUN bash $INST_SCRIPTS/figure/install_blender.sh && rm -rf $INST_SCRIPTS/figure/

# Same as Kasm's own Blender image: lets Blender draw and compute on an NVIDIA GPU
ENV NVIDIA_DRIVER_CAPABILITIES=graphics,compat32,utility,compute

COPY ./src/figure/project/ /opt/figure/project/
COPY ./src/figure/scripts/ /opt/figure/scripts/
RUN bash /opt/figure/scripts/desktop_shortcuts.sh && rm /opt/figure/scripts/desktop_shortcuts.sh && \
 chmod +x /opt/figure/scripts/*.sh && \
 mv /opt/figure/scripts/custom_startup.sh $STARTUPDIR/custom_startup.sh

######### End Customizations ###########

RUN chown 1000:0 $HOME
RUN $STARTUPDIR/set_user_permission.sh $HOME

ENV HOME=/home/kasm-user
WORKDIR $HOME
RUN mkdir -p $HOME && chown -R 1000:0 $HOME

USER 1000
