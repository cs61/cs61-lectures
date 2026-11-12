	.file	"f36.cc"
	.text
	.globl	_Z1fj
	.type	_Z1fj, @function
_Z1fj:
	endbr64
	testl	%edi, %edi
	je	.L4
	xorl	%eax, %eax
	xorl	%edx, %edx
.L3:
	addl	%eax, %edx
	addl	$1, %eax
	cmpl	%eax, %edi
	jne	.L3
	movl	%edx, %eax
	ret
.L4:
	xorl	%edx, %edx
	movl	%edx, %eax
	ret
	.size	_Z1fj, .-_Z1fj
	.ident	"GCC: (GNU) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
