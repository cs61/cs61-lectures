	.file	"f38.cc"
	.text
	.globl	_Z1fi
	.type	_Z1fi, @function
_Z1fi:
	endbr64
	movl	$1, %eax
	testl	%edi, %edi
	jle	.L4
.L3:
	imull	%edi, %eax
	subl	$1, %edi
	jne	.L3
	ret
.L4:
	ret
	.size	_Z1fi, .-_Z1fi
	.ident	"GCC: (GNU) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
