	.build_version macos, 27, 2	sdk_version 27, 2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ## -- Begin function main
	.p2align	4
_main:                                  ## @main
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$288, %rsp                      ## imm = 0x120
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	%rax, -8(%rbp)
	movl	$0, -212(%rbp)
	movl	%edi, -216(%rbp)
	movq	%rsi, -224(%rbp)
	leaq	L_.str(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.1(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.2(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.2(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.2(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.2(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.3(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.4(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.5(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.5(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.5(%rip), %rdi
	movb	$0, %al
	callq	_printf
	leaq	L_.str.6(%rip), %rdi
	movb	$0, %al
	callq	_printf
LBB0_1:                                 ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB0_4 Depth 2
	movq	$0, -232(%rbp)
	movq	$0, -240(%rbp)
	leaq	-96(%rbp), %rdi
	xorl	%esi, %esi
	movl	$88, %edx
	callq	_memset
	movl	$0, -260(%rbp)
	leaq	L_.str.7(%rip), %rdi
	movb	$0, %al
	callq	_printf
	movq	___stdinp@GOTPCREL(%rip), %rax
	movq	(%rax), %rdx
	leaq	-232(%rbp), %rdi
	leaq	-240(%rbp), %rsi
	callq	_getline
	movq	%rax, -248(%rbp)
	cmpq	$-1, -248(%rbp)
	jne	LBB0_3
## %bb.2:
	movq	-232(%rbp), %rdi
	callq	_free
	jmp	LBB0_18
LBB0_3:                                 ##   in Loop: Header=BB0_1 Depth=1
	movq	-232(%rbp), %rax
	movq	%rax, -272(%rbp)
	leaq	-232(%rbp), %rdi
	leaq	L_.str.8(%rip), %rsi
	callq	_strsep
	movq	%rax, -256(%rbp)
LBB0_4:                                 ##   Parent Loop BB0_1 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	cmpq	$0, -256(%rbp)
	je	LBB0_11
## %bb.5:                               ##   in Loop: Header=BB0_4 Depth=2
	movq	-256(%rbp), %rax
	movsbl	(%rax), %eax
	cmpl	$0, %eax
	je	LBB0_8
## %bb.6:                               ##   in Loop: Header=BB0_4 Depth=2
	cmpl	$10, -260(%rbp)
	jge	LBB0_8
## %bb.7:                               ##   in Loop: Header=BB0_4 Depth=2
	movq	-256(%rbp), %rcx
	movslq	-260(%rbp), %rax
	movq	%rcx, -96(%rbp,%rax,8)
	movl	-260(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -260(%rbp)
LBB0_8:                                 ##   in Loop: Header=BB0_4 Depth=2
	movq	-256(%rbp), %rax
	movsbl	(%rax), %eax
	cmpl	$0, %eax
	jne	LBB0_10
## %bb.9:                               ##   in Loop: Header=BB0_4 Depth=2
	movslq	-260(%rbp), %rax
	movq	$0, -96(%rbp,%rax,8)
LBB0_10:                                ##   in Loop: Header=BB0_4 Depth=2
	leaq	-232(%rbp), %rdi
	leaq	L_.str.8(%rip), %rsi
	callq	_strsep
	movq	%rax, -256(%rbp)
	jmp	LBB0_4
LBB0_11:                                ##   in Loop: Header=BB0_1 Depth=1
	cmpq	$0, -96(%rbp)
	jne	LBB0_13
## %bb.12:                              ##   in Loop: Header=BB0_1 Depth=1
	movq	-272(%rbp), %rdi
	callq	_free
	jmp	LBB0_1
LBB0_13:                                ##   in Loop: Header=BB0_1 Depth=1
	leaq	-96(%rbp), %rdi
	callq	_command
	movl	%eax, -276(%rbp)
	cmpl	$2, -276(%rbp)
	jne	LBB0_15
## %bb.14:                              ##   in Loop: Header=BB0_1 Depth=1
	movq	-88(%rbp), %rdi
	callq	_chdir
LBB0_15:                                ##   in Loop: Header=BB0_1 Depth=1
	movq	-272(%rbp), %rdi
	callq	_free
	cmpl	$1, -276(%rbp)
	jne	LBB0_17
## %bb.16:
	jmp	LBB0_18
LBB0_17:                                ##   in Loop: Header=BB0_1 Depth=1
	jmp	LBB0_1
LBB0_18:
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	-8(%rbp), %rcx
	cmpq	%rcx, %rax
	jne	LBB0_20
## %bb.19:
	xorl	%eax, %eax
	addq	$288, %rsp                      ## imm = 0x120
	popq	%rbp
	retq
LBB0_20:
	callq	___stack_chk_fail
	.cfi_endproc
                                        ## -- End function
	.section	__TEXT,__cstring,cstring_literals
L_.str:                                 ## @.str
	.asciz	"\n\n\n"

L_.str.1:                               ## @.str.1
	.asciz	"      #############         ############         #            #\n"

L_.str.2:                               ## @.str.2
	.asciz	"            #              #                     #            #\n"

L_.str.3:                               ## @.str.3
	.asciz	"            #               ############         ##############\n"

L_.str.4:                               ## @.str.4
	.asciz	"            #                           #        #            #\n"

L_.str.5:                               ## @.str.5
	.asciz	"     #      #                           #        #            #\n"

L_.str.6:                               ## @.str.6
	.asciz	"      #####                 ############         #            #\n\n\n"

L_.str.7:                               ## @.str.7
	.asciz	"jsh ~ %% "

L_.str.8:                               ## @.str.8
	.asciz	" \n"

.subsections_via_symbols
