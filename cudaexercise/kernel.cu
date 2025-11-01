
#include "cuda_runtime.h"
#include "device_launch_parameters.h"

#include <stdio.h>
#include <stdlib.h>
using namespace std;

#define SIZE 1024




__global__ void test01()
{
	int warpIDValue = threadIdx.x / 32;
    printf("Thread ID: %d Block ID: %d Warp ID: %d\n", threadIdx.x, blockIdx.x,warpIDValue);
	//printf("Thread y grid:%d \n",threadIdx.y);
}
__global__ void vectoraddition(int* A,int* B,int* C,int n)
{
	int idx = threadIdx.x;
	C[idx] = A[idx] + B[idx];

	
	
}

int main()
{
	int size = SIZE * sizeof(int);
	int *A, *B, *C;
	int *d_A, *d_B, *d_C;
	A = (int*)malloc(size);
	B = (int*)malloc(size);
	C = (int*)malloc(size);
	cudaMalloc((void**)&d_A, size);
	cudaMalloc((void**)&d_B, size);
	cudaMalloc((void**)&d_C, size);
	

	for (int i =0;i<SIZE;i++){
		A[i] = i;
		B[i] = i * 24;
	}

	cudaMemcpy(d_A, A, size,cudaMemcpyHostToDevice);
	cudaMemcpy(d_B, B, size, cudaMemcpyHostToDevice);
	

	//test01 << <2,128 >> > (); //num of blocks num of threads per block
	vectoraddition << <1, 1024  >> > (d_A,d_B,d_C,SIZE);

	cudaMemcpy(C, d_C, size, cudaMemcpyDeviceToHost);
	printf("Execution \n");

	for (int i = 0; i < SIZE; i++) {
		printf("C: %d\n", C[i]);

	}
	free(A);
	free(B);
	free(C);
	cudaFree(d_A);
	cudaFree(d_B);
	cudaFree(d_C);
   

    return 0;
}



