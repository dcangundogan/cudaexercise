
#include "cuda_runtime.h"
#include "device_launch_parameters.h"

#include <stdio.h>



__global__ void test01()
{
    printf("Thread ID: %d Block ID: %d \n", threadIdx.x, blockIdx.x);
}

int main()
{
	test01 << <1, 4 >> > (); //num of blocks num of threads per block
   

    return 0;
}



