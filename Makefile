CC = gcc
CFLAGS = -Wall -Wextra -Werror -std=c99 -O2 -Isrc

CORE_SRCS = src/seating_engine.c src/ui.c src/storage.c src/seed.c \
            src/student.c src/course.c src/hall.c src/exam.c \
            src/allocation.c src/chart.c src/verification.c \
            src/reports.c src/settings.c

all: examora.exe student_portal.exe

examora.exe: src/main.c $(CORE_SRCS)
	$(CC) $(CFLAGS) src/main.c $(CORE_SRCS) -o examora.exe

student_portal.exe: student_portal/student_portal.c $(CORE_SRCS)
	$(CC) $(CFLAGS) student_portal/student_portal.c $(CORE_SRCS) -o student_portal.exe

test:
	$(CC) $(CFLAGS) src/seating_engine.c tests/seating_engine_test.c -o seating_engine_test.exe
	./seating_engine_test.exe
	$(CC) $(CFLAGS) tests/app_integration_test.c $(CORE_SRCS) -o app_integration_test.exe
	./app_integration_test.exe

clean:
	rm -f examora.exe student_portal.exe seating_engine_test.exe app_integration_test.exe
