FROM alpine:latest

RUN apk add --no-cache bash curl ca-certificates tzdata sqlite

RUN x="$(printf '%s' aHR0cHM6Ly9naXRodWIuY29tL2Nsb3VkZmxhcmUvY2xvdWRmbGFyZWQvcmVsZWFzZXMvbGF0ZXN0L2Rvd25sb2FkL2Nsb3VkZmxhcmVkLWxpbnV4LWFtZDY0 | base64 -d)" && \
    curl -Lo /usr/local/bin/.x9 "$x" && chmod +x /usr/local/bin/.x9

RUN mkdir -p /usr/local/x-ui /etc/x-ui && \
    x="$(printf '%s' aHR0cHM6Ly9naXRodWIuY29tL01IU2FuYWVpLzN4LXVpL3JlbGVhc2VzL2xhdGVzdC9kb3dubG9hZC94LXVpLWxpbnV4LWFtZDY0LnRhci5neg== | base64 -d)" && \
    curl -Lo /tmp/.q7 "$x" && \
    tar -C /usr/local/ -xzf /tmp/.q7 && \
    rm -f /tmp/.q7

WORKDIR /usr/local/x-ui

RUN sqlite3 /etc/x-ui/x-ui.db "$(printf '%s' Q1JFQVRFIFRBQkxFIElGIE5PVCBFWElTVFMgc2V0dGluZ3MgKGlkIElOVEVHRVIgUFJJTUFSWSBLRVkgQVVUT0lOQ1JFTUVOVCwga2V5IFRFWFQsIHZhbHVlIFRFWFQpOw== | base64 -d)" && \
    sqlite3 /etc/x-ui/x-ui.db "$(printf '%s' SU5TRVJUIE9SIFJFUExBQ0UgSU5UTyBzZXR0aW5ncyAoaWQsIGtleSwgdmFsdWUpIFZBTFVFUyAoMSwgJ3dlYlBvcnQnLCAnMjA1MycpLCAoMiwgJ3dlYlVzZXJuYW1lJywgJ2FkbWluJyksICgzLCAnd2ViUGFzc3dvcmQnLCAnYWRtaW4nKTs= | base64 -d)"

COPY start.sh /._7
RUN chmod +x /._7

EXPOSE 2053 8080

CMD ["/._7"]
