typedef struct Student
{
    int id;
    const char grade;
} Student;

static int total = 0;
extern float average;

volatile int flag;
inline int square(int x)
{
    return x * x;
}