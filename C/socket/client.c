#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>

#define SOCKET_PATH "/sockets/demo.sock"
#define BUFFER_SIZE 256

int main(void) {
    int sock_fd;
    struct sockaddr_un addr;
    char buffer[BUFFER_SIZE];

    // 1. Create a Unix domain stream socket
    sock_fd = socket(AF_UNIX, SOCK_STREAM, 0);
    if (sock_fd == -1) {
        perror("socket");
        exit(EXIT_FAILURE);
    }

    // 2. Specify the target socket file path
    memset(&addr, 0, sizeof(struct sockaddr_un));
    addr.sun_family = AF_UNIX;
    strncpy(addr.sun_path, SOCKET_PATH, sizeof(addr.sun_path) - 1);

    // 3. Connect to the server
    if (connect(sock_fd, (struct sockaddr *)&addr, sizeof(struct sockaddr_un)) == -1) {
        perror("connect");
        close(sock_fd);
        exit(EXIT_FAILURE);
    }

    // 4. Send a message and read the response
    const char *msg = "Hello from client!";
    write(sock_fd, msg, strlen(msg));

    memset(buffer, 0, BUFFER_SIZE);
    ssize_t bytes_read = read(sock_fd, buffer, BUFFER_SIZE - 1);
    if (bytes_read > 0) {
        printf("Server replied: %s\n", buffer);
    }

    // 5. Close the socket
    close(sock_fd);

    return 0;
}
