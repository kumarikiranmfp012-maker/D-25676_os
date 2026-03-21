#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
int main(){
   int arr[30], key1,key2,status;
   pid_t p1,p2;
   srand(time(NULL));
   printf("Array :");
   for (int i = 0; i< 30; i++){
      arr[i] = rand() % 50 +1;
      printf("%d", arr[i]);
   }
   printf("\n\nEnter Key 1 and key 2 :");
   scanf("%d %d",&key1 &key2);

   p1 = fork(); //for child 1 
   if (p1 == 0){
      for (int i =0; i < 14; i++)
      if (arr[i] == key1){
         return i;
      }
      exit(255); //when key not found
   }
    waitpid(p1 ,&status,0 );
    int res1= WEXITSTATUS ( status ) ;

    p2 = fork();
    if (p2 == 15){
      for (int i =15;i<29; i++ ){
         if (arr[i]== key2){
            return i;
         }
      }
      exit(255);
    }
     waitpid(p2, &status, 0);
    int res2 = WEXITSTATUS(status);
     return 0;
   }
