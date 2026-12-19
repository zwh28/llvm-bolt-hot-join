
/tmp/tmpkjpjxk4c/cmarkD:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .plt.sec:

Disassembly of section .text:

000000000060349a <houdini_unescape_ent>:
  60349a:	f3 0f 1e fa          	endbr64
  60349e:	41 57                	push   %r15
  6034a0:	45 31 c9             	xor    %r9d,%r9d
  6034a3:	41 56                	push   %r14
  6034a5:	41 89 d6             	mov    %edx,%r14d
  6034a8:	41 55                	push   %r13
  6034aa:	41 54                	push   %r12
  6034ac:	55                   	push   %rbp
  6034ad:	53                   	push   %rbx
  6034ae:	48 83 ec 28          	sub    $0x28,%rsp
  6034b2:	48 89 7c 24 18       	mov    %rdi,0x18(%rsp)
  6034b7:	41 83 fe 02          	cmp    $0x2,%r14d
  6034bb:	0f 8e 1e 01 00 00    	jle    6035df <houdini_unescape_ent+0x145>
  6034c1:	b9 20 00 00 00       	mov    $0x20,%ecx
  6034c6:	49 89 f2             	mov    %rsi,%r10
  6034c9:	b8 02 00 00 00       	mov    $0x2,%eax
  6034ce:	41 39 ce             	cmp    %ecx,%r14d
  6034d1:	49 0f 4e ce          	cmovle %r14,%rcx
  6034d5:	80 3e 23             	cmpb   $0x23,(%rsi)
  6034d8:	75 12                	jne    6034ec <houdini_unescape_ent+0x52>
  6034da:	e9 12 01 00 00       	jmp    6035f1 <houdini_unescape_ent+0x157>
  6034df:	48 83 c0 01          	add    $0x1,%rax
  6034e3:	48 39 c8             	cmp    %rcx,%rax
  6034e6:	0f 84 b1 01 00 00    	je     60369d <houdini_unescape_ent+0x203>
  6034ec:	41 0f b6 14 02       	movzbl (%r10,%rax,1),%edx
  6034f1:	80 fa 20             	cmp    $0x20,%dl
  6034f4:	0f 84 a3 01 00 00    	je     60369d <houdini_unescape_ent+0x203>
  6034fa:	80 fa 3b             	cmp    $0x3b,%dl
  6034fd:	75 e0                	jne    6034df <houdini_unescape_ent+0x45>
  6034ff:	4c 63 f8             	movslq %eax,%r15
  603502:	41 bd 7e 2a 34 00    	mov    $0x342a7e,%r13d
  603508:	31 ed                	xor    %ebp,%ebp
  60350a:	b9 26 04 00 00       	mov    $0x426,%ecx
  60350f:	41 bc 4c 08 00 00    	mov    $0x84c,%r12d
  603515:	eb 33                	jmp    60354a <houdini_unescape_ent+0xb0>
  603517:	39 e9                	cmp    %ebp,%ecx
  603519:	0f 8e 86 01 00 00    	jle    6036a5 <houdini_unescape_ent+0x20b>
  60351f:	89 c8                	mov    %ecx,%eax
  603521:	44 8d 61 ff          	lea    -0x1(%rcx),%r12d
  603525:	29 e8                	sub    %ebp,%eax
  603527:	89 c2                	mov    %eax,%edx
  603529:	c1 ea 1f             	shr    $0x1f,%edx
  60352c:	01 c2                	add    %eax,%edx
  60352e:	89 c8                	mov    %ecx,%eax
  603530:	d1 fa                	sar    $1,%edx
  603532:	29 d0                	sub    %edx,%eax
  603534:	39 c1                	cmp    %eax,%ecx
  603536:	41 0f 44 c4          	cmove  %r12d,%eax
  60353a:	89 c1                	mov    %eax,%ecx
  60353c:	48 63 c1             	movslq %ecx,%rax
  60353f:	48 8d 3d 7a 32 c0 ff 	lea    -0x3fcd86(%rip),%rdi        # 2067c0 <cmark_entities>
  603546:	44 8b 2c 87          	mov    (%rdi,%rax,4),%r13d
  60354a:	45 89 e8             	mov    %r13d,%r8d
  60354d:	44 89 eb             	mov    %r13d,%ebx
  603550:	48 8d 05 69 e3 bf ff 	lea    -0x401c97(%rip),%rax        # 2018c0 <cmark_entity_text>
  603557:	4c 89 d7             	mov    %r10,%rdi
  60355a:	41 c1 e8 0f          	shr    $0xf,%r8d
  60355e:	81 e3 ff 7f 00 00    	and    $0x7fff,%ebx
  603564:	89 4c 24 14          	mov    %ecx,0x14(%rsp)
  603568:	45 89 c6             	mov    %r8d,%r14d
  60356b:	48 01 c3             	add    %rax,%rbx
  60356e:	4c 89 54 24 08       	mov    %r10,0x8(%rsp)
  603573:	41 83 e6 1f          	and    $0x1f,%r14d
  603577:	48 89 de             	mov    %rbx,%rsi
  60357a:	45 39 f7             	cmp    %r14d,%r15d
  60357d:	49 63 d6             	movslq %r14d,%rdx
  603580:	49 0f 4e d7          	cmovle %r15,%rdx
  603584:	e8 b7 43 c2 ff       	call   227940 <strncmp@plt>
  603589:	4c 8b 54 24 08       	mov    0x8(%rsp),%r10
  60358e:	8b 4c 24 14          	mov    0x14(%rsp),%ecx
  603592:	85 c0                	test   %eax,%eax
  603594:	74 26                	je     6035bc <houdini_unescape_ent+0x122>
  603596:	85 c0                	test   %eax,%eax
  603598:	0f 8e 79 ff ff ff    	jle    603517 <houdini_unescape_ent+0x7d>
  60359e:	44 39 e1             	cmp    %r12d,%ecx
  6035a1:	0f 8d f6 00 00 00    	jge    60369d <houdini_unescape_ent+0x203>
  6035a7:	44 89 e0             	mov    %r12d,%eax
  6035aa:	8d 69 01             	lea    0x1(%rcx),%ebp
  6035ad:	29 c8                	sub    %ecx,%eax
  6035af:	d1 f8                	sar    $1,%eax
  6035b1:	01 c8                	add    %ecx,%eax
  6035b3:	39 c1                	cmp    %eax,%ecx
  6035b5:	0f 44 c5             	cmove  %ebp,%eax
  6035b8:	89 c1                	mov    %eax,%ecx
  6035ba:	eb 80                	jmp    60353c <houdini_unescape_ent+0xa2>
  6035bc:	44 89 f8             	mov    %r15d,%eax
  6035bf:	44 29 f0             	sub    %r14d,%eax
  6035c2:	75 d2                	jne    603596 <houdini_unescape_ent+0xfc>
  6035c4:	45 89 f0             	mov    %r14d,%r8d
  6035c7:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
  6035cc:	44 89 ea             	mov    %r13d,%edx
  6035cf:	c1 ea 14             	shr    $0x14,%edx
  6035d2:	4a 8d 34 03          	lea    (%rbx,%r8,1),%rsi
  6035d6:	e8 ef fa ff ff       	call   6030ca <cmark_strbuf_put>
  6035db:	45 8d 4f 01          	lea    0x1(%r15),%r9d
  6035df:	48 83 c4 28          	add    $0x28,%rsp
  6035e3:	44 89 c8             	mov    %r9d,%eax
  6035e6:	5b                   	pop    %rbx
  6035e7:	5d                   	pop    %rbp
  6035e8:	41 5c                	pop    %r12
  6035ea:	41 5d                	pop    %r13
  6035ec:	41 5e                	pop    %r14
  6035ee:	41 5f                	pop    %r15
  6035f0:	c3                   	ret
  6035f1:	0f b6 46 01          	movzbl 0x1(%rsi),%eax
  6035f5:	8d 50 d0             	lea    -0x30(%rax),%edx
  6035f8:	80 fa 09             	cmp    $0x9,%dl
  6035fb:	0f 87 ad 00 00 00    	ja     6036ae <houdini_unescape_ent+0x214>
  603601:	48 8d 56 01          	lea    0x1(%rsi),%rdx
  603605:	31 db                	xor    %ebx,%ebx
  603607:	41 bf 01 00 00 00    	mov    $0x1,%r15d
  60360d:	0f b6 02             	movzbl (%rdx),%eax
  603610:	8d 70 d0             	lea    -0x30(%rax),%esi
  603613:	40 80 fe 09          	cmp    $0x9,%sil
  603617:	76 62                	jbe    60367b <houdini_unescape_ent+0x1e1>
  603619:	41 8d 47 ff          	lea    -0x1(%r15),%eax
  60361d:	be 07 00 00 00       	mov    $0x7,%esi
  603622:	85 c0                	test   %eax,%eax
  603624:	0f 9f c2             	setg   %dl
  603627:	39 f0                	cmp    %esi,%eax
  603629:	0f 9e c0             	setle  %al
  60362c:	84 c2                	test   %al,%dl
  60362e:	74 6d                	je     60369d <houdini_unescape_ent+0x203>
  603630:	45 39 f7             	cmp    %r14d,%r15d
  603633:	7d 68                	jge    60369d <houdini_unescape_ent+0x203>
  603635:	49 63 c7             	movslq %r15d,%rax
  603638:	45 31 c9             	xor    %r9d,%r9d
  60363b:	41 80 3c 02 3b       	cmpb   $0x3b,(%r10,%rax,1)
  603640:	75 9d                	jne    6035df <houdini_unescape_ent+0x145>
  603642:	85 db                	test   %ebx,%ebx
  603644:	0f 94 c0             	sete   %al
  603647:	81 fb 00 00 11 00    	cmp    $0x110000,%ebx
  60364d:	0f 94 c2             	sete   %dl
  603650:	08 d0                	or     %dl,%al
  603652:	75 0d                	jne    603661 <houdini_unescape_ent+0x1c7>
  603654:	8d 83 00 28 ff ff    	lea    -0xd800(%rbx),%eax
  60365a:	3d ff 07 00 00       	cmp    $0x7ff,%eax
  60365f:	77 05                	ja     603666 <houdini_unescape_ent+0x1cc>
  603661:	bb fd ff 00 00       	mov    $0xfffd,%ebx
  603666:	48 8b 74 24 18       	mov    0x18(%rsp),%rsi
  60366b:	89 df                	mov    %ebx,%edi
  60366d:	e8 ee 1d c2 ff       	call   225460 <cmark_utf8proc_encode_char>
  603672:	45 8d 4f 01          	lea    0x1(%r15),%r9d
  603676:	e9 64 ff ff ff       	jmp    6035df <houdini_unescape_ent+0x145>
  60367b:	8d 34 9b             	lea    (%rbx,%rbx,4),%esi
  60367e:	8d 5c 70 d0          	lea    -0x30(%rax,%rsi,2),%ebx
  603682:	b8 00 00 11 00       	mov    $0x110000,%eax
  603687:	39 c3                	cmp    %eax,%ebx
  603689:	0f 4f d8             	cmovg  %eax,%ebx
  60368c:	41 83 c7 01          	add    $0x1,%r15d
  603690:	48 83 c2 01          	add    $0x1,%rdx
  603694:	45 39 fe             	cmp    %r15d,%r14d
  603697:	0f 85 70 ff ff ff    	jne    60360d <houdini_unescape_ent+0x173>
  60369d:	45 31 c9             	xor    %r9d,%r9d
  6036a0:	e9 3a ff ff ff       	jmp    6035df <houdini_unescape_ent+0x145>
  6036a5:	85 c0                	test   %eax,%eax
  6036a7:	7e f4                	jle    60369d <houdini_unescape_ent+0x203>
  6036a9:	e9 f0 fe ff ff       	jmp    60359e <houdini_unescape_ent+0x104>
  6036ae:	83 e0 df             	and    $0xffffffdf,%eax
  6036b1:	3c 58                	cmp    $0x58,%al
  6036b3:	0f 85 26 ff ff ff    	jne    6035df <houdini_unescape_ent+0x145>
  6036b9:	48 8d 6e 02          	lea    0x2(%rsi),%rbp
  6036bd:	31 db                	xor    %ebx,%ebx
  6036bf:	41 bf 02 00 00 00    	mov    $0x2,%r15d
  6036c5:	41 bd a5 ff ff ff    	mov    $0xffffffa5,%r13d
  6036cb:	0f b6 75 00          	movzbl 0x0(%rbp),%esi
  6036cf:	48 8d 3d 9a d7 bf ff 	lea    -0x402866(%rip),%rdi        # 200e70 <.LC0>
  6036d6:	4c 89 54 24 08       	mov    %r10,0x8(%rsp)
  6036db:	41 89 f4             	mov    %esi,%r12d
  6036de:	e8 6d 42 c2 ff       	call   227950 <strchr@plt>
  6036e3:	4c 8b 54 24 08       	mov    0x8(%rsp),%r10
  6036e8:	48 85 c0             	test   %rax,%rax
  6036eb:	74 4a                	je     603737 <houdini_unescape_ent+0x29d>
  6036ed:	44 89 e2             	mov    %r12d,%edx
  6036f0:	c1 e3 04             	shl    $0x4,%ebx
  6036f3:	83 ca 20             	or     $0x20,%edx
  6036f6:	89 d0                	mov    %edx,%eax
  6036f8:	41 f6 e5             	mul    %r13b
  6036fb:	66 c1 e8 08          	shr    $0x8,%ax
  6036ff:	89 c7                	mov    %eax,%edi
  603701:	89 d0                	mov    %edx,%eax
  603703:	29 f8                	sub    %edi,%eax
  603705:	d0 e8                	shr    $1,%al
  603707:	89 c6                	mov    %eax,%esi
  603709:	8d 04 3e             	lea    (%rsi,%rdi,1),%eax
  60370c:	be 27 00 00 00       	mov    $0x27,%esi
  603711:	c0 e8 05             	shr    $0x5,%al
  603714:	0f af c6             	imul   %esi,%eax
  603717:	29 c2                	sub    %eax,%edx
  603719:	b8 00 00 11 00       	mov    $0x110000,%eax
  60371e:	0f b6 d2             	movzbl %dl,%edx
  603721:	8d 5c 13 f7          	lea    -0x9(%rbx,%rdx,1),%ebx
  603725:	39 c3                	cmp    %eax,%ebx
  603727:	0f 4f d8             	cmovg  %eax,%ebx
  60372a:	41 83 c7 01          	add    $0x1,%r15d
  60372e:	48 83 c5 01          	add    $0x1,%rbp
  603732:	45 39 fe             	cmp    %r15d,%r14d
  603735:	75 94                	jne    6036cb <houdini_unescape_ent+0x231>
  603737:	41 8d 47 fe          	lea    -0x2(%r15),%eax
  60373b:	be 06 00 00 00       	mov    $0x6,%esi
  603740:	e9 dd fe ff ff       	jmp    603622 <houdini_unescape_ent+0x188>
