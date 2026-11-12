	.file	"f34.cc"
	.text
	.globl	_Z1fj
	.type	_Z1fj, @function
_Z1fj:
	endbr64
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	movl	%edi, %r12d
	testl	%edi, %edi
	je	.L4
	movl	$0, %ebx
	movl	$0, %ebp
.L3:
	movl	%ebx, %edi
	call	_Z1gj@PLT
	addl	%eax, %ebp
	addl	$1, %ebx
	cmpl	%ebx, %r12d
	jne	.L3
.L1:
	movl	%ebp, %eax
	popq	%rbx
	popq	%rbp
	popq	%r12
	ret
.L4:
	movl	%edi, %ebp
	jmp	.L1
	.size	_Z1fj, .-_Z1fj
	.ident	"GCC: (GNU) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
