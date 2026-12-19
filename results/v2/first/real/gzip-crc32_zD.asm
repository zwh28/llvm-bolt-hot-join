
/tmp/tmpkjpjxk4c/gzipD:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .plt.sec:

Disassembly of section .text:

0000000000600500 <crc32_z>:
  600500:	f3 0f 1e fa          	endbr64
  600504:	48 85 f6             	test   %rsi,%rsi
  600507:	74 55                	je     60055e <crc32_z+0x5e>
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
  600520:	0f 86 73 01 00 00    	jbe    600699 <crc32_z+0x199>
  600526:	f7 c6 07 00 00 00    	test   $0x7,%esi
  60052c:	0f 85 90 02 00 00    	jne    6007c2 <crc32_z+0x2c2>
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
  600559:	e9 ca 00 00 00       	jmp    600628 <crc32_z+0x128>
  60055e:	31 c0                	xor    %eax,%eax
  600560:	c3                   	ret
  600561:	0f b6 d0             	movzbl %al,%edx
  600564:	41 bc 01 00 00 00    	mov    $0x1,%r12d
  60056a:	8b 3c 95 80 11 20 00 	mov    0x201180(,%rdx,4),%edi
  600571:	41 0f b6 d5          	movzbl %r13b,%edx
  600575:	8b 2c 95 80 11 20 00 	mov    0x201180(,%rdx,4),%ebp
  60057c:	41 0f b6 d7          	movzbl %r15b,%edx
  600580:	8b 1c 95 80 11 20 00 	mov    0x201180(,%rdx,4),%ebx
  600587:	0f b6 14 24          	movzbl (%rsp),%edx
  60058b:	44 8b 1c 95 80 11 20 	mov    0x201180(,%rdx,4),%r11d
  600592:	00 
  600593:	0f b6 54 24 08       	movzbl 0x8(%rsp),%edx
  600598:	44 8b 14 95 80 11 20 	mov    0x201180(,%rdx,4),%r10d
  60059f:	00 
  6005a0:	42 8d 0c e5 00 00 00 	lea    0x0(,%r12,8),%ecx
  6005a7:	00 
  6005a8:	49 89 c6             	mov    %rax,%r14
  6005ab:	49 63 d4             	movslq %r12d,%rdx
  6005ae:	41 ff c4             	inc    %r12d
  6005b1:	49 d3 ee             	shr    %cl,%r14
  6005b4:	48 c1 e2 08          	shl    $0x8,%rdx
  6005b8:	45 0f b6 f6          	movzbl %r14b,%r14d
  6005bc:	49 01 d6             	add    %rdx,%r14
  6005bf:	42 33 3c b5 80 11 20 	xor    0x201180(,%r14,4),%edi
  6005c6:	00 
  6005c7:	4d 89 ee             	mov    %r13,%r14
  6005ca:	49 d3 ee             	shr    %cl,%r14
  6005cd:	45 0f b6 f6          	movzbl %r14b,%r14d
  6005d1:	49 01 d6             	add    %rdx,%r14
  6005d4:	42 33 2c b5 80 11 20 	xor    0x201180(,%r14,4),%ebp
  6005db:	00 
  6005dc:	4d 89 fe             	mov    %r15,%r14
  6005df:	49 d3 ee             	shr    %cl,%r14
  6005e2:	45 0f b6 f6          	movzbl %r14b,%r14d
  6005e6:	49 01 d6             	add    %rdx,%r14
  6005e9:	42 33 1c b5 80 11 20 	xor    0x201180(,%r14,4),%ebx
  6005f0:	00 
  6005f1:	4c 8b 34 24          	mov    (%rsp),%r14
  6005f5:	49 d3 ee             	shr    %cl,%r14
  6005f8:	45 0f b6 f6          	movzbl %r14b,%r14d
  6005fc:	49 01 d6             	add    %rdx,%r14
  6005ff:	46 33 1c b5 80 11 20 	xor    0x201180(,%r14,4),%r11d
  600606:	00 
  600607:	4c 8b 74 24 08       	mov    0x8(%rsp),%r14
  60060c:	49 d3 ee             	shr    %cl,%r14
  60060f:	41 0f b6 ce          	movzbl %r14b,%ecx
  600613:	48 01 ca             	add    %rcx,%rdx
  600616:	44 33 14 95 80 11 20 	xor    0x201180(,%rdx,4),%r10d
  60061d:	00 
  60061e:	41 83 fc 08          	cmp    $0x8,%r12d
  600622:	0f 85 78 ff ff ff    	jne    6005a0 <crc32_z+0xa0>
  600628:	49 8b 01             	mov    (%r9),%rax
  60062b:	89 ff                	mov    %edi,%edi
  60062d:	49 33 69 08          	xor    0x8(%r9),%rbp
  600631:	49 83 c1 28          	add    $0x28,%r9
  600635:	49 33 59 e8          	xor    -0x18(%r9),%rbx
  600639:	4d 33 59 f0          	xor    -0x10(%r9),%r11
  60063d:	49 89 ed             	mov    %rbp,%r13
  600640:	4d 33 51 f8          	xor    -0x8(%r9),%r10
  600644:	48 31 f8             	xor    %rdi,%rax
  600647:	48 ff 4c 24 18       	decq   0x18(%rsp)
  60064c:	49 89 df             	mov    %rbx,%r15
  60064f:	4c 89 1c 24          	mov    %r11,(%rsp)
  600653:	4c 89 54 24 08       	mov    %r10,0x8(%rsp)
  600658:	0f 85 03 ff ff ff    	jne    600561 <crc32_z+0x61>
  60065e:	48 6b 54 24 10 28    	imul   $0x28,0x10(%rsp),%rdx
  600664:	48 89 c7             	mov    %rax,%rdi
  600667:	48 01 d6             	add    %rdx,%rsi
  60066a:	e8 69 fe ff ff       	call   6004d8 <crc_word>
  60066f:	89 c7                	mov    %eax,%edi
  600671:	48 31 ef             	xor    %rbp,%rdi
  600674:	e8 5f fe ff ff       	call   6004d8 <crc_word>
  600679:	89 c7                	mov    %eax,%edi
  60067b:	48 31 df             	xor    %rbx,%rdi
  60067e:	e8 55 fe ff ff       	call   6004d8 <crc_word>
  600683:	89 c7                	mov    %eax,%edi
  600685:	4c 31 df             	xor    %r11,%rdi
  600688:	e8 4b fe ff ff       	call   6004d8 <crc_word>
  60068d:	89 c7                	mov    %eax,%edi
  60068f:	4c 31 d7             	xor    %r10,%rdi
  600692:	e8 41 fe ff ff       	call   6004d8 <crc_word>
  600697:	89 c7                	mov    %eax,%edi
  600699:	48 89 f2             	mov    %rsi,%rdx
  60069c:	4e 8d 0c 06          	lea    (%rsi,%r8,1),%r9
  6006a0:	e9 bd 00 00 00       	jmp    600762 <crc32_z+0x262>
  6006a5:	48 89 f9             	mov    %rdi,%rcx
  6006a8:	40 32 3a             	xor    (%rdx),%dil
  6006ab:	48 83 c2 08          	add    $0x8,%rdx
  6006af:	40 0f b6 ff          	movzbl %dil,%edi
  6006b3:	48 c1 e9 08          	shr    $0x8,%rcx
  6006b7:	8b 04 bd 80 31 20 00 	mov    0x203180(,%rdi,4),%eax
  6006be:	48 31 c1             	xor    %rax,%rcx
  6006c1:	48 89 c8             	mov    %rcx,%rax
  6006c4:	32 4a f9             	xor    -0x7(%rdx),%cl
  6006c7:	0f b6 c9             	movzbl %cl,%ecx
  6006ca:	48 c1 e8 08          	shr    $0x8,%rax
  6006ce:	8b 0c 8d 80 31 20 00 	mov    0x203180(,%rcx,4),%ecx
  6006d5:	48 31 c8             	xor    %rcx,%rax
  6006d8:	48 89 c1             	mov    %rax,%rcx
  6006db:	32 42 fa             	xor    -0x6(%rdx),%al
  6006de:	0f b6 c0             	movzbl %al,%eax
  6006e1:	48 c1 e9 08          	shr    $0x8,%rcx
  6006e5:	8b 04 85 80 31 20 00 	mov    0x203180(,%rax,4),%eax
  6006ec:	48 31 c1             	xor    %rax,%rcx
  6006ef:	48 89 c8             	mov    %rcx,%rax
  6006f2:	32 4a fb             	xor    -0x5(%rdx),%cl
  6006f5:	0f b6 c9             	movzbl %cl,%ecx
  6006f8:	48 c1 e8 08          	shr    $0x8,%rax
  6006fc:	8b 0c 8d 80 31 20 00 	mov    0x203180(,%rcx,4),%ecx
  600703:	48 31 c8             	xor    %rcx,%rax
  600706:	48 89 c1             	mov    %rax,%rcx
  600709:	32 42 fc             	xor    -0x4(%rdx),%al
  60070c:	0f b6 c0             	movzbl %al,%eax
  60070f:	48 c1 e9 08          	shr    $0x8,%rcx
  600713:	8b 04 85 80 31 20 00 	mov    0x203180(,%rax,4),%eax
  60071a:	48 31 c1             	xor    %rax,%rcx
  60071d:	48 89 c8             	mov    %rcx,%rax
  600720:	32 4a fd             	xor    -0x3(%rdx),%cl
  600723:	0f b6 c9             	movzbl %cl,%ecx
  600726:	48 c1 e8 08          	shr    $0x8,%rax
  60072a:	8b 0c 8d 80 31 20 00 	mov    0x203180(,%rcx,4),%ecx
  600731:	48 31 c8             	xor    %rcx,%rax
  600734:	48 89 c1             	mov    %rax,%rcx
  600737:	32 42 fe             	xor    -0x2(%rdx),%al
  60073a:	0f b6 c0             	movzbl %al,%eax
  60073d:	48 c1 e9 08          	shr    $0x8,%rcx
  600741:	8b 04 85 80 31 20 00 	mov    0x203180(,%rax,4),%eax
  600748:	48 31 c1             	xor    %rax,%rcx
  60074b:	48 89 cf             	mov    %rcx,%rdi
  60074e:	32 4a ff             	xor    -0x1(%rdx),%cl
  600751:	0f b6 c9             	movzbl %cl,%ecx
  600754:	48 c1 ef 08          	shr    $0x8,%rdi
  600758:	8b 0c 8d 80 31 20 00 	mov    0x203180(,%rcx,4),%ecx
  60075f:	48 31 cf             	xor    %rcx,%rdi
  600762:	4c 89 c8             	mov    %r9,%rax
  600765:	48 29 d0             	sub    %rdx,%rax
  600768:	48 83 f8 07          	cmp    $0x7,%rax
  60076c:	0f 87 33 ff ff ff    	ja     6006a5 <crc32_z+0x1a5>
  600772:	4c 89 c0             	mov    %r8,%rax
  600775:	31 d2                	xor    %edx,%edx
  600777:	48 c1 e8 03          	shr    $0x3,%rax
  60077b:	48 6b c0 f8          	imul   $0xfffffffffffffff8,%rax,%rax
  60077f:	49 01 c0             	add    %rax,%r8
  600782:	48 29 c6             	sub    %rax,%rsi
  600785:	4c 39 c2             	cmp    %r8,%rdx
  600788:	75 1a                	jne    6007a4 <crc32_z+0x2a4>
  60078a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  60078f:	48 83 c4 20          	add    $0x20,%rsp
  600793:	48 31 c7             	xor    %rax,%rdi
  600796:	5b                   	pop    %rbx
  600797:	5d                   	pop    %rbp
  600798:	48 89 f8             	mov    %rdi,%rax
  60079b:	41 5c                	pop    %r12
  60079d:	41 5d                	pop    %r13
  60079f:	41 5e                	pop    %r14
  6007a1:	41 5f                	pop    %r15
  6007a3:	c3                   	ret
  6007a4:	48 89 f8             	mov    %rdi,%rax
  6007a7:	40 32 3c 16          	xor    (%rsi,%rdx,1),%dil
  6007ab:	48 ff c2             	inc    %rdx
  6007ae:	40 0f b6 ff          	movzbl %dil,%edi
  6007b2:	48 c1 e8 08          	shr    $0x8,%rax
  6007b6:	8b 3c bd 80 31 20 00 	mov    0x203180(,%rdi,4),%edi
  6007bd:	48 31 c7             	xor    %rax,%rdi
  6007c0:	eb c3                	jmp    600785 <crc32_z+0x285>
  6007c2:	48 ff c6             	inc    %rsi
  6007c5:	48 89 f8             	mov    %rdi,%rax
  6007c8:	40 32 7e ff          	xor    -0x1(%rsi),%dil
  6007cc:	48 c1 e8 08          	shr    $0x8,%rax
  6007d0:	40 0f b6 ff          	movzbl %dil,%edi
  6007d4:	8b 3c bd 80 31 20 00 	mov    0x203180(,%rdi,4),%edi
  6007db:	48 31 c7             	xor    %rax,%rdi
  6007de:	49 ff c8             	dec    %r8
  6007e1:	0f 85 3f fd ff ff    	jne    600526 <crc32_z+0x26>
  6007e7:	e9 46 fd ff ff       	jmp    600532 <crc32_z+0x32>
