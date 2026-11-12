	.file	"f35.cc"
	.text
	.globl	_Z1fj
	.type	_Z1fj, @function
_Z1fj:
	endbr64
	testl	%edi, %edi
	je	.L7
	leal	-1(%rdi), %eax
	cmpl	$3, %eax
	jbe	.L8
	movl	%edi, %edx
	movl	$4, %esi
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	movdqa	.LC0(%rip), %xmm1
	movd	%esi, %xmm2
	shrl	$2, %edx
	pshufd	$0, %xmm2, %xmm2
.L4:
	addl	$1, %eax
	paddd	%xmm1, %xmm0
	paddd	%xmm2, %xmm1
	cmpl	%edx, %eax
	jne	.L4
	movdqa	%xmm0, %xmm1
	psrldq	$8, %xmm1
	paddd	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrldq	$4, %xmm1
	paddd	%xmm1, %xmm0
	movd	%xmm0, %eax
	testb	$3, %dil
	je	.L1
	movl	%edi, %edx
	andl	$-4, %edx
.L3:
	leal	1(%rdx), %ecx
	addl	%edx, %eax
	cmpl	%ecx, %edi
	je	.L1
	addl	%ecx, %eax
	leal	2(%rdx), %ecx
	cmpl	%ecx, %edi
	je	.L1
	addl	%ecx, %eax
	addl	$3, %edx
	leal	(%rax,%rdx), %ecx
	cmpl	%edx, %edi
	cmovne	%ecx, %eax
	ret
.L7:
	xorl	%eax, %eax
.L1:
	ret
.L8:
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	.L3
	.size	_Z1fj, .-_Z1fj
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	0
	.long	1
	.long	2
	.long	3
	.ident	"GCC: (GNU) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
