
/tmp/tmpkjpjxk4c/gzipB:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .plt.sec:

Disassembly of section .text:

0000000000600500 <crc32_z>:
  600500:	f3 0f 1e fa          	endbr64
  600504:	48 85 f6             	test   %rsi,%rsi
  600507:	74 52                	je     60055b <crc32_z+0x5b>
  600509:	41 57                	push   %r15
  60050b:	49 89 d0             	mov    %rdx,%r8
  60050e:	f7 d7                	not    %edi
  600510:	41 56                	push   %r14
  600512:	41 55                	push   %r13
  600514:	41 54                	push   %r12
  600516:	55                   	push   %rbp
  600517:	53                   	push   %rbx
  600518:	48 83 ec 20          	sub    $0x20,%rsp
  60051c:	48 83 fa 2e          	cmp    $0x2e,%rdx
  600520:	0f 86 75 01 00 00    	jbe    60069b <crc32_z+0x19b>
  600526:	f7 c6 07 00 00 00    	test   $0x7,%esi
  60052c:	0f 85 92 02 00 00    	jne    6007c4 <crc32_z+0x2c4>
  600532:	bb 28 00 00 00       	mov    $0x28,%ebx
  600537:	4c 89 c0             	mov    %r8,%rax
  60053a:	31 d2                	xor    %edx,%edx
  60053c:	49 89 f1             	mov    %rsi,%r9
  60053f:	48 f7 f3             	div    %rbx
  600542:	45 31 d2             	xor    %r10d,%r10d
  600545:	45 31 db             	xor    %r11d,%r11d
  600548:	31 db                	xor    %ebx,%ebx
  60054a:	31 ed                	xor    %ebp,%ebp
  60054c:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
  600551:	49 89 d0             	mov    %rdx,%r8
  600554:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
  600559:	eb 03                	jmp    60055e <crc32_z+0x5e>
  60055b:	31 c0                	xor    %eax,%eax
  60055d:	c3                   	ret
  60055e:	49 8b 01             	mov    (%r9),%rax
  600561:	89 ff                	mov    %edi,%edi
  600563:	49 33 69 08          	xor    0x8(%r9),%rbp
  600567:	49 83 c1 28          	add    $0x28,%r9
  60056b:	49 33 59 e8          	xor    -0x18(%r9),%rbx
  60056f:	4d 33 59 f0          	xor    -0x10(%r9),%r11
  600573:	49 89 ed             	mov    %rbp,%r13
  600576:	4d 33 51 f8          	xor    -0x8(%r9),%r10
  60057a:	48 31 f8             	xor    %rdi,%rax
  60057d:	48 ff 4c 24 18       	decq   0x18(%rsp)
  600582:	49 89 df             	mov    %rbx,%r15
  600585:	4c 89 1c 24          	mov    %r11,(%rsp)
  600589:	4c 89 54 24 08       	mov    %r10,0x8(%rsp)
  60058e:	0f 84 cc 00 00 00    	je     600660 <crc32_z+0x160>
  600594:	0f b6 d0             	movzbl %al,%edx
  600597:	41 bc 01 00 00 00    	mov    $0x1,%r12d
  60059d:	8b 3c 95 80 11 20 00 	mov    0x201180(,%rdx,4),%edi
  6005a4:	41 0f b6 d5          	movzbl %r13b,%edx
  6005a8:	8b 2c 95 80 11 20 00 	mov    0x201180(,%rdx,4),%ebp
  6005af:	41 0f b6 d7          	movzbl %r15b,%edx
  6005b3:	8b 1c 95 80 11 20 00 	mov    0x201180(,%rdx,4),%ebx
  6005ba:	0f b6 14 24          	movzbl (%rsp),%edx
  6005be:	44 8b 1c 95 80 11 20 	mov    0x201180(,%rdx,4),%r11d
  6005c5:	00 
  6005c6:	0f b6 54 24 08       	movzbl 0x8(%rsp),%edx
  6005cb:	44 8b 14 95 80 11 20 	mov    0x201180(,%rdx,4),%r10d
  6005d2:	00 
  6005d3:	42 8d 0c e5 00 00 00 	lea    0x0(,%r12,8),%ecx
  6005da:	00 
  6005db:	49 89 c6             	mov    %rax,%r14
  6005de:	49 63 d4             	movslq %r12d,%rdx
  6005e1:	41 ff c4             	inc    %r12d
  6005e4:	49 d3 ee             	shr    %cl,%r14
  6005e7:	48 c1 e2 08          	shl    $0x8,%rdx
  6005eb:	45 0f b6 f6          	movzbl %r14b,%r14d
  6005ef:	49 01 d6             	add    %rdx,%r14
  6005f2:	42 33 3c b5 80 11 20 	xor    0x201180(,%r14,4),%edi
  6005f9:	00 
  6005fa:	4d 89 ee             	mov    %r13,%r14
  6005fd:	49 d3 ee             	shr    %cl,%r14
  600600:	45 0f b6 f6          	movzbl %r14b,%r14d
  600604:	49 01 d6             	add    %rdx,%r14
  600607:	42 33 2c b5 80 11 20 	xor    0x201180(,%r14,4),%ebp
  60060e:	00 
  60060f:	4d 89 fe             	mov    %r15,%r14
  600612:	49 d3 ee             	shr    %cl,%r14
  600615:	45 0f b6 f6          	movzbl %r14b,%r14d
  600619:	49 01 d6             	add    %rdx,%r14
  60061c:	42 33 1c b5 80 11 20 	xor    0x201180(,%r14,4),%ebx
  600623:	00 
  600624:	4c 8b 34 24          	mov    (%rsp),%r14
  600628:	49 d3 ee             	shr    %cl,%r14
  60062b:	45 0f b6 f6          	movzbl %r14b,%r14d
  60062f:	49 01 d6             	add    %rdx,%r14
  600632:	46 33 1c b5 80 11 20 	xor    0x201180(,%r14,4),%r11d
  600639:	00 
  60063a:	4c 8b 74 24 08       	mov    0x8(%rsp),%r14
  60063f:	49 d3 ee             	shr    %cl,%r14
  600642:	41 0f b6 ce          	movzbl %r14b,%ecx
  600646:	48 01 ca             	add    %rcx,%rdx
  600649:	44 33 14 95 80 11 20 	xor    0x201180(,%rdx,4),%r10d
  600650:	00 
  600651:	41 83 fc 08          	cmp    $0x8,%r12d
  600655:	0f 85 78 ff ff ff    	jne    6005d3 <crc32_z+0xd3>
  60065b:	e9 fe fe ff ff       	jmp    60055e <crc32_z+0x5e>
  600660:	48 6b 54 24 10 28    	imul   $0x28,0x10(%rsp),%rdx
  600666:	48 89 c7             	mov    %rax,%rdi
  600669:	48 01 d6             	add    %rdx,%rsi
  60066c:	e8 67 fe ff ff       	call   6004d8 <crc_word>
  600671:	89 c7                	mov    %eax,%edi
  600673:	48 31 ef             	xor    %rbp,%rdi
  600676:	e8 5d fe ff ff       	call   6004d8 <crc_word>
  60067b:	89 c7                	mov    %eax,%edi
  60067d:	48 31 df             	xor    %rbx,%rdi
  600680:	e8 53 fe ff ff       	call   6004d8 <crc_word>
  600685:	89 c7                	mov    %eax,%edi
  600687:	4c 31 df             	xor    %r11,%rdi
  60068a:	e8 49 fe ff ff       	call   6004d8 <crc_word>
  60068f:	89 c7                	mov    %eax,%edi
  600691:	4c 31 d7             	xor    %r10,%rdi
  600694:	e8 3f fe ff ff       	call   6004d8 <crc_word>
  600699:	89 c7                	mov    %eax,%edi
  60069b:	48 89 f2             	mov    %rsi,%rdx
  60069e:	4e 8d 0c 06          	lea    (%rsi,%r8,1),%r9
  6006a2:	e9 bd 00 00 00       	jmp    600764 <crc32_z+0x264>
  6006a7:	48 89 f9             	mov    %rdi,%rcx
  6006aa:	40 32 3a             	xor    (%rdx),%dil
  6006ad:	48 83 c2 08          	add    $0x8,%rdx
  6006b1:	40 0f b6 ff          	movzbl %dil,%edi
  6006b5:	48 c1 e9 08          	shr    $0x8,%rcx
  6006b9:	8b 04 bd 80 31 20 00 	mov    0x203180(,%rdi,4),%eax
  6006c0:	48 31 c1             	xor    %rax,%rcx
  6006c3:	48 89 c8             	mov    %rcx,%rax
  6006c6:	32 4a f9             	xor    -0x7(%rdx),%cl
  6006c9:	0f b6 c9             	movzbl %cl,%ecx
  6006cc:	48 c1 e8 08          	shr    $0x8,%rax
  6006d0:	8b 0c 8d 80 31 20 00 	mov    0x203180(,%rcx,4),%ecx
  6006d7:	48 31 c8             	xor    %rcx,%rax
  6006da:	48 89 c1             	mov    %rax,%rcx
  6006dd:	32 42 fa             	xor    -0x6(%rdx),%al
  6006e0:	0f b6 c0             	movzbl %al,%eax
  6006e3:	48 c1 e9 08          	shr    $0x8,%rcx
  6006e7:	8b 04 85 80 31 20 00 	mov    0x203180(,%rax,4),%eax
  6006ee:	48 31 c1             	xor    %rax,%rcx
  6006f1:	48 89 c8             	mov    %rcx,%rax
  6006f4:	32 4a fb             	xor    -0x5(%rdx),%cl
  6006f7:	0f b6 c9             	movzbl %cl,%ecx
  6006fa:	48 c1 e8 08          	shr    $0x8,%rax
  6006fe:	8b 0c 8d 80 31 20 00 	mov    0x203180(,%rcx,4),%ecx
  600705:	48 31 c8             	xor    %rcx,%rax
  600708:	48 89 c1             	mov    %rax,%rcx
  60070b:	32 42 fc             	xor    -0x4(%rdx),%al
  60070e:	0f b6 c0             	movzbl %al,%eax
  600711:	48 c1 e9 08          	shr    $0x8,%rcx
  600715:	8b 04 85 80 31 20 00 	mov    0x203180(,%rax,4),%eax
  60071c:	48 31 c1             	xor    %rax,%rcx
  60071f:	48 89 c8             	mov    %rcx,%rax
  600722:	32 4a fd             	xor    -0x3(%rdx),%cl
  600725:	0f b6 c9             	movzbl %cl,%ecx
  600728:	48 c1 e8 08          	shr    $0x8,%rax
  60072c:	8b 0c 8d 80 31 20 00 	mov    0x203180(,%rcx,4),%ecx
  600733:	48 31 c8             	xor    %rcx,%rax
  600736:	48 89 c1             	mov    %rax,%rcx
  600739:	32 42 fe             	xor    -0x2(%rdx),%al
  60073c:	0f b6 c0             	movzbl %al,%eax
  60073f:	48 c1 e9 08          	shr    $0x8,%rcx
  600743:	8b 04 85 80 31 20 00 	mov    0x203180(,%rax,4),%eax
  60074a:	48 31 c1             	xor    %rax,%rcx
  60074d:	48 89 cf             	mov    %rcx,%rdi
  600750:	32 4a ff             	xor    -0x1(%rdx),%cl
  600753:	0f b6 c9             	movzbl %cl,%ecx
  600756:	48 c1 ef 08          	shr    $0x8,%rdi
  60075a:	8b 0c 8d 80 31 20 00 	mov    0x203180(,%rcx,4),%ecx
  600761:	48 31 cf             	xor    %rcx,%rdi
  600764:	4c 89 c8             	mov    %r9,%rax
  600767:	48 29 d0             	sub    %rdx,%rax
  60076a:	48 83 f8 07          	cmp    $0x7,%rax
  60076e:	0f 87 33 ff ff ff    	ja     6006a7 <crc32_z+0x1a7>
  600774:	4c 89 c0             	mov    %r8,%rax
  600777:	31 d2                	xor    %edx,%edx
  600779:	48 c1 e8 03          	shr    $0x3,%rax
  60077d:	48 6b c0 f8          	imul   $0xfffffffffffffff8,%rax,%rax
  600781:	49 01 c0             	add    %rax,%r8
  600784:	48 29 c6             	sub    %rax,%rsi
  600787:	4c 39 c2             	cmp    %r8,%rdx
  60078a:	75 1a                	jne    6007a6 <crc32_z+0x2a6>
  60078c:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  600791:	48 83 c4 20          	add    $0x20,%rsp
  600795:	48 31 c7             	xor    %rax,%rdi
  600798:	5b                   	pop    %rbx
  600799:	5d                   	pop    %rbp
  60079a:	48 89 f8             	mov    %rdi,%rax
  60079d:	41 5c                	pop    %r12
  60079f:	41 5d                	pop    %r13
  6007a1:	41 5e                	pop    %r14
  6007a3:	41 5f                	pop    %r15
  6007a5:	c3                   	ret
  6007a6:	48 89 f8             	mov    %rdi,%rax
  6007a9:	40 32 3c 16          	xor    (%rsi,%rdx,1),%dil
  6007ad:	48 ff c2             	inc    %rdx
  6007b0:	40 0f b6 ff          	movzbl %dil,%edi
  6007b4:	48 c1 e8 08          	shr    $0x8,%rax
  6007b8:	8b 3c bd 80 31 20 00 	mov    0x203180(,%rdi,4),%edi
  6007bf:	48 31 c7             	xor    %rax,%rdi
  6007c2:	eb c3                	jmp    600787 <crc32_z+0x287>
  6007c4:	48 ff c6             	inc    %rsi
  6007c7:	48 89 f8             	mov    %rdi,%rax
  6007ca:	40 32 7e ff          	xor    -0x1(%rsi),%dil
  6007ce:	48 c1 e8 08          	shr    $0x8,%rax
  6007d2:	40 0f b6 ff          	movzbl %dil,%edi
  6007d6:	8b 3c bd 80 31 20 00 	mov    0x203180(,%rdi,4),%edi
  6007dd:	48 31 c7             	xor    %rax,%rdi
  6007e0:	49 ff c8             	dec    %r8
  6007e3:	0f 85 3d fd ff ff    	jne    600526 <crc32_z+0x26>
  6007e9:	e9 44 fd ff ff       	jmp    600532 <crc32_z+0x32>
