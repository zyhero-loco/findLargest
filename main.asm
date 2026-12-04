.386
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

.data
array SDWORD 124,12,3551,62,-1234,152,-224,213,-21

.code
FindLargest PROC
	push ebp ;create new stack
	mov ebp,esp ;create new stack
	sub esp,TYPE DWORD*1 ;create local variable max, ebp2::[offset,count,ret,(ebp->ebp2),(esp->max)]
	
	push eax
	push ecx
	mov ecx,0 ;iterator
		;retrieve value from array
	push [ebp + TYPE DWORD*3] ;grab the pointer to the array
	pop eax ;put the pointer to the array in eax
	mov eax,[eax + TYPE DWORD*ecx] ;get the actual value
	mov [ebp - TYPE DWORD*1],eax ;initialize max as first element in array
	L1:
		inc ecx
			;retrieve value from array
		push [ebp + TYPE DWORD*3] ;grab the pointer to the array
		pop eax ;put the pointer to the array in eax
		mov eax,[eax + TYPE DWORD*ecx] ;get the actual value
			;compare values, possibly overrite
		cmp [ebp - TYPE DWORD*1],eax ;current vs new
		jg L2 ;skip if max is already greater
		mov DWORD PTR [ebp - TYPE DWORD*1],eax ;overrite if greater
		L2:

		cmp ecx,DWORD PTR [ebp + TYPE DWORD*2] ;end cond
		jb L1
	pop ecx
	pop eax

	mov eax,DWORD PTR [ebp - TYPE DWORD*1] ;return max in eax

	add esp,TYPE DWORD*1 ;delete local variables
	pop ebp ;return to old stack
	ret
FindLargest ENDP

main PROC
	mov eax,0
	
	mov ebp,esp
	push OFFSET array
	push LENGTHOF array
	call FindLargest
	sub esp,TYPE DWORD*1

	INVOKE ExitProcess, eax
main ENDP

END main        ;specify the program's entry point
