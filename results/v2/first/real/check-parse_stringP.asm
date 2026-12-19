
/tmp/tmpkjpjxk4c/checkP:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .plt.sec:

Disassembly of section .text:

00000000006002c0 <parse_string>:
  6002c0:	41 55                	push   %r13
  6002c2:	49 89 fd             	mov    %rdi,%r13
  6002c5:	41 54                	push   %r12
  6002c7:	49 89 f4             	mov    %rsi,%r12
  6002ca:	55                   	push   %rbp
  6002cb:	53                   	push   %rbx
  6002cc:	48 83 ec 08          	sub    $0x8,%rsp
  6002d0:	48 8b 0e             	mov    (%rsi),%rcx
  6002d3:	48 8b 46 10          	mov    0x10(%rsi),%rax
  6002d7:	48 8d 3c 01          	lea    (%rcx,%rax,1),%rdi
  6002db:	48 8d 50 01          	lea    0x1(%rax),%rdx
  6002df:	80 3f 22             	cmpb   $0x22,(%rdi)
  6002e2:	48 8d 2c 11          	lea    (%rcx,%rdx,1),%rbp
  6002e6:	0f 85 a6 00 00 00    	jne    600392 <parse_string+0xd2>
  6002ec:	48 8b 76 08          	mov    0x8(%rsi),%rsi
  6002f0:	48 89 eb             	mov    %rbp,%rbx
  6002f3:	45 31 c0             	xor    %r8d,%r8d
  6002f6:	48 39 f2             	cmp    %rsi,%rdx
  6002f9:	72 1c                	jb     600317 <parse_string+0x57>
  6002fb:	e9 92 00 00 00       	jmp    600392 <parse_string+0xd2>
  600300:	3c 5c                	cmp    $0x5c,%al
  600302:	0f 84 9c 00 00 00    	je     6003a4 <parse_string+0xe4>
  600308:	48 83 c3 01          	add    $0x1,%rbx
  60030c:	48 89 da             	mov    %rbx,%rdx
  60030f:	48 29 ca             	sub    %rcx,%rdx
  600312:	48 39 f2             	cmp    %rsi,%rdx
  600315:	73 7b                	jae    600392 <parse_string+0xd2>
  600317:	0f b6 03             	movzbl (%rbx),%eax
  60031a:	3c 22                	cmp    $0x22,%al
  60031c:	75 e2                	jne    600300 <parse_string+0x40>
  60031e:	48 39 f2             	cmp    %rsi,%rdx
  600321:	73 6f                	jae    600392 <parse_string+0xd2>
  600323:	48 89 d8             	mov    %rbx,%rax
  600326:	48 29 f8             	sub    %rdi,%rax
  600329:	4c 29 c0             	sub    %r8,%rax
  60032c:	48 8d 78 01          	lea    0x1(%rax),%rdi
  600330:	41 ff 54 24 20       	call   *0x20(%r12)
  600335:	49 89 c2             	mov    %rax,%r10
  600338:	48 85 c0             	test   %rax,%rax
  60033b:	74 55                	je     600392 <parse_string+0xd2>
  60033d:	48 39 dd             	cmp    %rbx,%rbp
  600340:	0f 83 2f 01 00 00    	jae    600475 <parse_string+0x1b5>
  600346:	4d 89 d1             	mov    %r10,%r9
  600349:	eb 03                	jmp    60034e <parse_string+0x8e>
  60034b:	49 89 d1             	mov    %rdx,%r9
  60034e:	0f b6 45 00          	movzbl 0x0(%rbp),%eax
  600352:	3c 5c                	cmp    $0x5c,%al
  600354:	74 66                	je     6003bc <parse_string+0xfc>
  600356:	48 83 c5 01          	add    $0x1,%rbp
  60035a:	49 8d 51 01          	lea    0x1(%r9),%rdx
  60035e:	41 88 01             	mov    %al,(%r9)
  600361:	48 39 dd             	cmp    %rbx,%rbp
  600364:	72 e5                	jb     60034b <parse_string+0x8b>
  600366:	c6 02 00             	movb   $0x0,(%rdx)
  600369:	49 2b 1c 24          	sub    (%r12),%rbx
  60036d:	48 8d 43 01          	lea    0x1(%rbx),%rax
  600371:	41 c7 45 18 10 00 00 	movl   $0x10,0x18(%r13)
  600378:	00 
  600379:	4d 89 55 20          	mov    %r10,0x20(%r13)
  60037d:	49 89 44 24 10       	mov    %rax,0x10(%r12)
  600382:	b8 01 00 00 00       	mov    $0x1,%eax
  600387:	48 83 c4 08          	add    $0x8,%rsp
  60038b:	5b                   	pop    %rbx
  60038c:	5d                   	pop    %rbp
  60038d:	41 5c                	pop    %r12
  60038f:	41 5d                	pop    %r13
  600391:	c3                   	ret
  600392:	48 85 ed             	test   %rbp,%rbp
  600395:	74 09                	je     6003a0 <parse_string+0xe0>
  600397:	49 2b 2c 24          	sub    (%r12),%rbp
  60039b:	49 89 6c 24 10       	mov    %rbp,0x10(%r12)
  6003a0:	31 c0                	xor    %eax,%eax
  6003a2:	eb e3                	jmp    600387 <parse_string+0xc7>
  6003a4:	48 83 c3 01          	add    $0x1,%rbx
  6003a8:	48 89 d8             	mov    %rbx,%rax
  6003ab:	48 29 c8             	sub    %rcx,%rax
  6003ae:	48 39 f0             	cmp    %rsi,%rax
  6003b1:	73 df                	jae    600392 <parse_string+0xd2>
  6003b3:	49 83 c0 01          	add    $0x1,%r8
  6003b7:	e9 4c ff ff ff       	jmp    600308 <parse_string+0x48>
  6003bc:	0f b6 45 01          	movzbl 0x1(%rbp),%eax
  6003c0:	3c 6e                	cmp    $0x6e,%al
  6003c2:	74 7e                	je     600442 <parse_string+0x182>
  6003c4:	77 33                	ja     6003f9 <parse_string+0x139>
  6003c6:	3c 62                	cmp    $0x62,%al
  6003c8:	0f 84 84 00 00 00    	je     600452 <parse_string+0x192>
  6003ce:	77 45                	ja     600415 <parse_string+0x155>
  6003d0:	8d 50 de             	lea    -0x22(%rax),%edx
  6003d3:	80 fa 3a             	cmp    $0x3a,%dl
  6003d6:	77 5d                	ja     600435 <parse_string+0x175>
  6003d8:	48 b9 01 20 00 00 00 	movabs $0x400000000002001,%rcx
  6003df:	00 00 04 
  6003e2:	48 0f a3 d1          	bt     %rdx,%rcx
  6003e6:	73 4d                	jae    600435 <parse_string+0x175>
  6003e8:	49 8d 51 01          	lea    0x1(%r9),%rdx
  6003ec:	b9 02 00 00 00       	mov    $0x2,%ecx
  6003f1:	48 01 cd             	add    %rcx,%rbp
  6003f4:	e9 65 ff ff ff       	jmp    60035e <parse_string+0x9e>
  6003f9:	3c 74                	cmp    $0x74,%al
  6003fb:	74 65                	je     600462 <parse_string+0x1a2>
  6003fd:	3c 75                	cmp    $0x75,%al
  6003ff:	74 28                	je     600429 <parse_string+0x169>
  600401:	3c 72                	cmp    $0x72,%al
  600403:	75 30                	jne    600435 <parse_string+0x175>
  600405:	49 8d 51 01          	lea    0x1(%r9),%rdx
  600409:	b8 0d 00 00 00       	mov    $0xd,%eax
  60040e:	b9 02 00 00 00       	mov    $0x2,%ecx
  600413:	eb dc                	jmp    6003f1 <parse_string+0x131>
  600415:	3c 66                	cmp    $0x66,%al
  600417:	75 1c                	jne    600435 <parse_string+0x175>
  600419:	49 8d 51 01          	lea    0x1(%r9),%rdx
  60041d:	b8 0c 00 00 00       	mov    $0xc,%eax
  600422:	b9 02 00 00 00       	mov    $0x2,%ecx
  600427:	eb c8                	jmp    6003f1 <parse_string+0x131>
  600429:	48 89 d8             	mov    %rbx,%rax
  60042c:	48 29 e8             	sub    %rbp,%rax
  60042f:	48 83 f8 05          	cmp    $0x5,%rax
  600433:	7f 48                	jg     60047d <parse_string+0x1bd>
  600435:	4c 89 d7             	mov    %r10,%rdi
  600438:	41 ff 54 24 28       	call   *0x28(%r12)
  60043d:	e9 55 ff ff ff       	jmp    600397 <parse_string+0xd7>
  600442:	49 8d 51 01          	lea    0x1(%r9),%rdx
  600446:	b8 0a 00 00 00       	mov    $0xa,%eax
  60044b:	b9 02 00 00 00       	mov    $0x2,%ecx
  600450:	eb 9f                	jmp    6003f1 <parse_string+0x131>
  600452:	49 8d 51 01          	lea    0x1(%r9),%rdx
  600456:	b8 08 00 00 00       	mov    $0x8,%eax
  60045b:	b9 02 00 00 00       	mov    $0x2,%ecx
  600460:	eb 8f                	jmp    6003f1 <parse_string+0x131>
  600462:	49 8d 51 01          	lea    0x1(%r9),%rdx
  600466:	b8 09 00 00 00       	mov    $0x9,%eax
  60046b:	b9 02 00 00 00       	mov    $0x2,%ecx
  600470:	e9 7c ff ff ff       	jmp    6003f1 <parse_string+0x131>
  600475:	4c 89 d2             	mov    %r10,%rdx
  600478:	e9 e9 fe ff ff       	jmp    600366 <parse_string+0xa6>
  60047d:	48 8d 7d 02          	lea    0x2(%rbp),%rdi
  600481:	e8 3a 2a c0 ff       	call   202ec0 <parse_hex4>
  600486:	41 89 c0             	mov    %eax,%r8d
  600489:	8d 80 00 24 ff ff    	lea    -0xdc00(%rax),%eax
  60048f:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  600494:	76 9f                	jbe    600435 <parse_string+0x175>
  600496:	41 8d 80 00 28 ff ff 	lea    -0xd800(%r8),%eax
  60049d:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  6004a2:	0f 87 9d 00 00 00    	ja     600545 <parse_string+0x285>
  6004a8:	48 8d 55 06          	lea    0x6(%rbp),%rdx
  6004ac:	48 89 d8             	mov    %rbx,%rax
  6004af:	48 29 d0             	sub    %rdx,%rax
  6004b2:	48 83 f8 05          	cmp    $0x5,%rax
  6004b6:	0f 8e 79 ff ff ff    	jle    600435 <parse_string+0x175>
  6004bc:	80 7d 06 5c          	cmpb   $0x5c,0x6(%rbp)
  6004c0:	0f 85 6f ff ff ff    	jne    600435 <parse_string+0x175>
  6004c6:	80 7d 07 75          	cmpb   $0x75,0x7(%rbp)
  6004ca:	0f 85 65 ff ff ff    	jne    600435 <parse_string+0x175>
  6004d0:	48 8d 7d 08          	lea    0x8(%rbp),%rdi
  6004d4:	e8 e7 29 c0 ff       	call   202ec0 <parse_hex4>
  6004d9:	89 c2                	mov    %eax,%edx
  6004db:	8d 80 00 24 ff ff    	lea    -0xdc00(%rax),%eax
  6004e1:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  6004e6:	0f 87 49 ff ff ff    	ja     600435 <parse_string+0x175>
  6004ec:	44 89 c0             	mov    %r8d,%eax
  6004ef:	81 e2 ff 03 00 00    	and    $0x3ff,%edx
  6004f5:	b9 0c 00 00 00       	mov    $0xc,%ecx
  6004fa:	c1 e0 0a             	shl    $0xa,%eax
  6004fd:	25 00 fc 0f 00       	and    $0xffc00,%eax
  600502:	09 d0                	or     %edx,%eax
  600504:	8d b0 00 00 01 00    	lea    0x10000(%rax),%esi
  60050a:	b8 f0 ff ff ff       	mov    $0xfffffff0,%eax
  60050f:	41 b8 03 00 00 00    	mov    $0x3,%r8d
  600515:	ba 04 00 00 00       	mov    $0x4,%edx
  60051a:	45 0f b6 d8          	movzbl %r8b,%r11d
  60051e:	4d 01 cb             	add    %r9,%r11
  600521:	89 f7                	mov    %esi,%edi
  600523:	49 83 eb 01          	sub    $0x1,%r11
  600527:	48 c1 ee 06          	shr    $0x6,%rsi
  60052b:	83 e7 3f             	and    $0x3f,%edi
  60052e:	83 cf 80             	or     $0xffffff80,%edi
  600531:	41 88 7b 01          	mov    %dil,0x1(%r11)
  600535:	41 80 e8 01          	sub    $0x1,%r8b
  600539:	75 e6                	jne    600521 <parse_string+0x261>
  60053b:	09 f0                	or     %esi,%eax
  60053d:	4c 01 ca             	add    %r9,%rdx
  600540:	e9 ac fe ff ff       	jmp    6003f1 <parse_string+0x131>
  600545:	44 89 c6             	mov    %r8d,%esi
  600548:	41 83 f8 7f          	cmp    $0x7f,%r8d
  60054c:	77 0f                	ja     60055d <parse_string+0x29d>
  60054e:	44 89 c0             	mov    %r8d,%eax
  600551:	b9 06 00 00 00       	mov    $0x6,%ecx
  600556:	ba 01 00 00 00       	mov    $0x1,%edx
  60055b:	eb e0                	jmp    60053d <parse_string+0x27d>
  60055d:	48 81 fe ff 07 00 00 	cmp    $0x7ff,%rsi
  600564:	77 17                	ja     60057d <parse_string+0x2bd>
  600566:	b9 06 00 00 00       	mov    $0x6,%ecx
  60056b:	b8 c0 ff ff ff       	mov    $0xffffffc0,%eax
  600570:	41 b8 01 00 00 00    	mov    $0x1,%r8d
  600576:	ba 02 00 00 00       	mov    $0x2,%edx
  60057b:	eb 9d                	jmp    60051a <parse_string+0x25a>
  60057d:	48 81 fe ff ff 00 00 	cmp    $0xffff,%rsi
  600584:	77 1a                	ja     6005a0 <parse_string+0x2e0>
  600586:	b9 06 00 00 00       	mov    $0x6,%ecx
  60058b:	b8 e0 ff ff ff       	mov    $0xffffffe0,%eax
  600590:	41 b8 02 00 00 00    	mov    $0x2,%r8d
  600596:	ba 03 00 00 00       	mov    $0x3,%edx
  60059b:	e9 7a ff ff ff       	jmp    60051a <parse_string+0x25a>
  6005a0:	48 81 fe ff ff 10 00 	cmp    $0x10ffff,%rsi
  6005a7:	0f 87 88 fe ff ff    	ja     600435 <parse_string+0x175>
  6005ad:	b9 06 00 00 00       	mov    $0x6,%ecx
  6005b2:	e9 53 ff ff ff       	jmp    60050a <parse_string+0x24a>
