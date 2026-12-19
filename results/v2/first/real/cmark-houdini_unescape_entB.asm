
/tmp/tmpkjpjxk4c/cmarkB:     file format elf64-x86-64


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
  6034bb:	0f 8e 1f 01 00 00    	jle    6035e0 <houdini_unescape_ent+0x146>
  6034c1:	b9 20 00 00 00       	mov    $0x20,%ecx
  6034c6:	49 89 f2             	mov    %rsi,%r10
  6034c9:	b8 02 00 00 00       	mov    $0x2,%eax
  6034ce:	41 39 ce             	cmp    %ecx,%r14d
  6034d1:	49 0f 4e ce          	cmovle %r14,%rcx
  6034d5:	80 3e 23             	cmpb   $0x23,(%rsi)
  6034d8:	0f 84 14 01 00 00    	je     6035f2 <houdini_unescape_ent+0x158>
  6034de:	41 0f b6 14 02       	movzbl (%r10,%rax,1),%edx
  6034e3:	80 fa 20             	cmp    $0x20,%dl
  6034e6:	0f 84 b2 01 00 00    	je     60369e <houdini_unescape_ent+0x204>
  6034ec:	80 fa 3b             	cmp    $0x3b,%dl
  6034ef:	74 0f                	je     603500 <houdini_unescape_ent+0x66>
  6034f1:	48 83 c0 01          	add    $0x1,%rax
  6034f5:	48 39 c8             	cmp    %rcx,%rax
  6034f8:	0f 84 a0 01 00 00    	je     60369e <houdini_unescape_ent+0x204>
  6034fe:	eb de                	jmp    6034de <houdini_unescape_ent+0x44>
  603500:	4c 63 f8             	movslq %eax,%r15
  603503:	41 bd 7e 2a 34 00    	mov    $0x342a7e,%r13d
  603509:	31 ed                	xor    %ebp,%ebp
  60350b:	b9 26 04 00 00       	mov    $0x426,%ecx
  603510:	41 bc 4c 08 00 00    	mov    $0x84c,%r12d
  603516:	eb 33                	jmp    60354b <houdini_unescape_ent+0xb1>
  603518:	39 e9                	cmp    %ebp,%ecx
  60351a:	0f 8e 86 01 00 00    	jle    6036a6 <houdini_unescape_ent+0x20c>
  603520:	89 c8                	mov    %ecx,%eax
  603522:	44 8d 61 ff          	lea    -0x1(%rcx),%r12d
  603526:	29 e8                	sub    %ebp,%eax
  603528:	89 c2                	mov    %eax,%edx
  60352a:	c1 ea 1f             	shr    $0x1f,%edx
  60352d:	01 c2                	add    %eax,%edx
  60352f:	89 c8                	mov    %ecx,%eax
  603531:	d1 fa                	sar    $1,%edx
  603533:	29 d0                	sub    %edx,%eax
  603535:	39 c1                	cmp    %eax,%ecx
  603537:	41 0f 44 c4          	cmove  %r12d,%eax
  60353b:	89 c1                	mov    %eax,%ecx
  60353d:	48 63 c1             	movslq %ecx,%rax
  603540:	48 8d 3d 79 32 c0 ff 	lea    -0x3fcd87(%rip),%rdi        # 2067c0 <cmark_entities>
  603547:	44 8b 2c 87          	mov    (%rdi,%rax,4),%r13d
  60354b:	45 89 e8             	mov    %r13d,%r8d
  60354e:	44 89 eb             	mov    %r13d,%ebx
  603551:	48 8d 05 68 e3 bf ff 	lea    -0x401c98(%rip),%rax        # 2018c0 <cmark_entity_text>
  603558:	4c 89 d7             	mov    %r10,%rdi
  60355b:	41 c1 e8 0f          	shr    $0xf,%r8d
  60355f:	81 e3 ff 7f 00 00    	and    $0x7fff,%ebx
  603565:	89 4c 24 14          	mov    %ecx,0x14(%rsp)
  603569:	45 89 c6             	mov    %r8d,%r14d
  60356c:	48 01 c3             	add    %rax,%rbx
  60356f:	4c 89 54 24 08       	mov    %r10,0x8(%rsp)
  603574:	41 83 e6 1f          	and    $0x1f,%r14d
  603578:	48 89 de             	mov    %rbx,%rsi
  60357b:	45 39 f7             	cmp    %r14d,%r15d
  60357e:	49 63 d6             	movslq %r14d,%rdx
  603581:	49 0f 4e d7          	cmovle %r15,%rdx
  603585:	e8 b6 43 c2 ff       	call   227940 <strncmp@plt>
  60358a:	4c 8b 54 24 08       	mov    0x8(%rsp),%r10
  60358f:	8b 4c 24 14          	mov    0x14(%rsp),%ecx
  603593:	85 c0                	test   %eax,%eax
  603595:	74 26                	je     6035bd <houdini_unescape_ent+0x123>
  603597:	85 c0                	test   %eax,%eax
  603599:	0f 8e 79 ff ff ff    	jle    603518 <houdini_unescape_ent+0x7e>
  60359f:	44 39 e1             	cmp    %r12d,%ecx
  6035a2:	0f 8d f6 00 00 00    	jge    60369e <houdini_unescape_ent+0x204>
  6035a8:	44 89 e0             	mov    %r12d,%eax
  6035ab:	8d 69 01             	lea    0x1(%rcx),%ebp
  6035ae:	29 c8                	sub    %ecx,%eax
  6035b0:	d1 f8                	sar    $1,%eax
  6035b2:	01 c8                	add    %ecx,%eax
  6035b4:	39 c1                	cmp    %eax,%ecx
  6035b6:	0f 44 c5             	cmove  %ebp,%eax
  6035b9:	89 c1                	mov    %eax,%ecx
  6035bb:	eb 80                	jmp    60353d <houdini_unescape_ent+0xa3>
  6035bd:	44 89 f8             	mov    %r15d,%eax
  6035c0:	44 29 f0             	sub    %r14d,%eax
  6035c3:	75 d2                	jne    603597 <houdini_unescape_ent+0xfd>
  6035c5:	45 89 f0             	mov    %r14d,%r8d
  6035c8:	48 8b 7c 24 18       	mov    0x18(%rsp),%rdi
  6035cd:	44 89 ea             	mov    %r13d,%edx
  6035d0:	c1 ea 14             	shr    $0x14,%edx
  6035d3:	4a 8d 34 03          	lea    (%rbx,%r8,1),%rsi
  6035d7:	e8 ee fa ff ff       	call   6030ca <cmark_strbuf_put>
  6035dc:	45 8d 4f 01          	lea    0x1(%r15),%r9d
  6035e0:	48 83 c4 28          	add    $0x28,%rsp
  6035e4:	44 89 c8             	mov    %r9d,%eax
  6035e7:	5b                   	pop    %rbx
  6035e8:	5d                   	pop    %rbp
  6035e9:	41 5c                	pop    %r12
  6035eb:	41 5d                	pop    %r13
  6035ed:	41 5e                	pop    %r14
  6035ef:	41 5f                	pop    %r15
  6035f1:	c3                   	ret
  6035f2:	0f b6 46 01          	movzbl 0x1(%rsi),%eax
  6035f6:	8d 50 d0             	lea    -0x30(%rax),%edx
  6035f9:	80 fa 09             	cmp    $0x9,%dl
  6035fc:	0f 87 ad 00 00 00    	ja     6036af <houdini_unescape_ent+0x215>
  603602:	48 8d 56 01          	lea    0x1(%rsi),%rdx
  603606:	31 db                	xor    %ebx,%ebx
  603608:	41 bf 01 00 00 00    	mov    $0x1,%r15d
  60360e:	0f b6 02             	movzbl (%rdx),%eax
  603611:	8d 70 d0             	lea    -0x30(%rax),%esi
  603614:	40 80 fe 09          	cmp    $0x9,%sil
  603618:	76 62                	jbe    60367c <houdini_unescape_ent+0x1e2>
  60361a:	41 8d 47 ff          	lea    -0x1(%r15),%eax
  60361e:	be 07 00 00 00       	mov    $0x7,%esi
  603623:	85 c0                	test   %eax,%eax
  603625:	0f 9f c2             	setg   %dl
  603628:	39 f0                	cmp    %esi,%eax
  60362a:	0f 9e c0             	setle  %al
  60362d:	84 c2                	test   %al,%dl
  60362f:	74 6d                	je     60369e <houdini_unescape_ent+0x204>
  603631:	45 39 f7             	cmp    %r14d,%r15d
  603634:	7d 68                	jge    60369e <houdini_unescape_ent+0x204>
  603636:	49 63 c7             	movslq %r15d,%rax
  603639:	45 31 c9             	xor    %r9d,%r9d
  60363c:	41 80 3c 02 3b       	cmpb   $0x3b,(%r10,%rax,1)
  603641:	75 9d                	jne    6035e0 <houdini_unescape_ent+0x146>
  603643:	85 db                	test   %ebx,%ebx
  603645:	0f 94 c0             	sete   %al
  603648:	81 fb 00 00 11 00    	cmp    $0x110000,%ebx
  60364e:	0f 94 c2             	sete   %dl
  603651:	08 d0                	or     %dl,%al
  603653:	75 0d                	jne    603662 <houdini_unescape_ent+0x1c8>
  603655:	8d 83 00 28 ff ff    	lea    -0xd800(%rbx),%eax
  60365b:	3d ff 07 00 00       	cmp    $0x7ff,%eax
  603660:	77 05                	ja     603667 <houdini_unescape_ent+0x1cd>
  603662:	bb fd ff 00 00       	mov    $0xfffd,%ebx
  603667:	48 8b 74 24 18       	mov    0x18(%rsp),%rsi
  60366c:	89 df                	mov    %ebx,%edi
  60366e:	e8 ed 1d c2 ff       	call   225460 <cmark_utf8proc_encode_char>
  603673:	45 8d 4f 01          	lea    0x1(%r15),%r9d
  603677:	e9 64 ff ff ff       	jmp    6035e0 <houdini_unescape_ent+0x146>
  60367c:	8d 34 9b             	lea    (%rbx,%rbx,4),%esi
  60367f:	8d 5c 70 d0          	lea    -0x30(%rax,%rsi,2),%ebx
  603683:	b8 00 00 11 00       	mov    $0x110000,%eax
  603688:	39 c3                	cmp    %eax,%ebx
  60368a:	0f 4f d8             	cmovg  %eax,%ebx
  60368d:	41 83 c7 01          	add    $0x1,%r15d
  603691:	48 83 c2 01          	add    $0x1,%rdx
  603695:	45 39 fe             	cmp    %r15d,%r14d
  603698:	0f 85 70 ff ff ff    	jne    60360e <houdini_unescape_ent+0x174>
  60369e:	45 31 c9             	xor    %r9d,%r9d
  6036a1:	e9 3a ff ff ff       	jmp    6035e0 <houdini_unescape_ent+0x146>
  6036a6:	85 c0                	test   %eax,%eax
  6036a8:	7e f4                	jle    60369e <houdini_unescape_ent+0x204>
  6036aa:	e9 f0 fe ff ff       	jmp    60359f <houdini_unescape_ent+0x105>
  6036af:	83 e0 df             	and    $0xffffffdf,%eax
  6036b2:	3c 58                	cmp    $0x58,%al
  6036b4:	0f 85 26 ff ff ff    	jne    6035e0 <houdini_unescape_ent+0x146>
  6036ba:	48 8d 6e 02          	lea    0x2(%rsi),%rbp
  6036be:	31 db                	xor    %ebx,%ebx
  6036c0:	41 bf 02 00 00 00    	mov    $0x2,%r15d
  6036c6:	41 bd a5 ff ff ff    	mov    $0xffffffa5,%r13d
  6036cc:	0f b6 75 00          	movzbl 0x0(%rbp),%esi
  6036d0:	48 8d 3d 99 d7 bf ff 	lea    -0x402867(%rip),%rdi        # 200e70 <.LC0>
  6036d7:	4c 89 54 24 08       	mov    %r10,0x8(%rsp)
  6036dc:	41 89 f4             	mov    %esi,%r12d
  6036df:	e8 6c 42 c2 ff       	call   227950 <strchr@plt>
  6036e4:	4c 8b 54 24 08       	mov    0x8(%rsp),%r10
  6036e9:	48 85 c0             	test   %rax,%rax
  6036ec:	74 4a                	je     603738 <houdini_unescape_ent+0x29e>
  6036ee:	44 89 e2             	mov    %r12d,%edx
  6036f1:	c1 e3 04             	shl    $0x4,%ebx
  6036f4:	83 ca 20             	or     $0x20,%edx
  6036f7:	89 d0                	mov    %edx,%eax
  6036f9:	41 f6 e5             	mul    %r13b
  6036fc:	66 c1 e8 08          	shr    $0x8,%ax
  603700:	89 c7                	mov    %eax,%edi
  603702:	89 d0                	mov    %edx,%eax
  603704:	29 f8                	sub    %edi,%eax
  603706:	d0 e8                	shr    $1,%al
  603708:	89 c6                	mov    %eax,%esi
  60370a:	8d 04 3e             	lea    (%rsi,%rdi,1),%eax
  60370d:	be 27 00 00 00       	mov    $0x27,%esi
  603712:	c0 e8 05             	shr    $0x5,%al
  603715:	0f af c6             	imul   %esi,%eax
  603718:	29 c2                	sub    %eax,%edx
  60371a:	b8 00 00 11 00       	mov    $0x110000,%eax
  60371f:	0f b6 d2             	movzbl %dl,%edx
  603722:	8d 5c 13 f7          	lea    -0x9(%rbx,%rdx,1),%ebx
  603726:	39 c3                	cmp    %eax,%ebx
  603728:	0f 4f d8             	cmovg  %eax,%ebx
  60372b:	41 83 c7 01          	add    $0x1,%r15d
  60372f:	48 83 c5 01          	add    $0x1,%rbp
  603733:	45 39 fe             	cmp    %r15d,%r14d
  603736:	75 94                	jne    6036cc <houdini_unescape_ent+0x232>
  603738:	41 8d 47 fe          	lea    -0x2(%r15),%eax
  60373c:	be 06 00 00 00       	mov    $0x6,%esi
  603741:	e9 dd fe ff ff       	jmp    603623 <houdini_unescape_ent+0x189>
