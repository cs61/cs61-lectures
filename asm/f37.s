	.file	"f37.cc"
	.text
	.globl	_Z1fi
	.type	_Z1fi, @function
_Z1fi:
	endbr64
	movl	$0, %eax
	testl	%edi, %edi
	jle	.L5
	pushq	%rbx
	movl	%edi, %ebx
	leal	-1(%rdi), %edi
	call	_Z1fi
	imull	%ebx, %eax
	popq	%rbx
	ret
.L5:
	ret
	.size	_Z1fi, .-_Z1fi
	.ident	"GCC: (GNU) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
