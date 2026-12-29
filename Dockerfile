# named portage image#
FROM gentoo/portage:latest AS portage
FROM gentoo/stage3:latest

COPY --from=portage /var/db/repos/gentoo /var/db/repos/gentoo

# configure portage
RUN echo -e '\n\
# custom\n\
MAKEOPTS="-j10"\n\
FEATURES="${FEATURES} getbinpkg binpkg-request-signature"\n\
EMERGE_DEFAULT_OPTS="${EMERGE_DEFAULT_OPTS} --jobs=10 --load-average=8"' >> /etc/portage/make.conf

# set up binpkg signing keys, then install crossdev, distcc and clang
RUN getuto && \
    emerge --quiet app-editors/vim \
                   sys-devel/crossdev \
                   sys-devel/distcc \
                   llvm-core/clang:23 && \
    rm -rf /var/cache/distfiles/* /var/cache/binpkgs/*
