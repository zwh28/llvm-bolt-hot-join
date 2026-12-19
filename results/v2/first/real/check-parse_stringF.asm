
/tmp/tmpkjpjxk4c/checkF:     file format elf64-x86-64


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
  6002e6:	0f 85 a7 00 00 00    	jne    600393 <parse_string+0xd3>
  6002ec:	48 8b 76 08          	mov    0x8(%rsi),%rsi
  6002f0:	48 89 eb             	mov    %rbp,%rbx
  6002f3:	45 31 c0             	xor    %r8d,%r8d
  6002f6:	48 39 f2             	cmp    %rsi,%rdx
  6002f9:	0f 83 94 00 00 00    	jae    600393 <parse_string+0xd3>
  6002ff:	0f b6 03             	movzbl (%rbx),%eax
  600302:	3c 22                	cmp    $0x22,%al
  600304:	74 19                	je     60031f <parse_string+0x5f>
  600306:	3c 5c                	cmp    $0x5c,%al
  600308:	0f 84 97 00 00 00    	je     6003a5 <parse_string+0xe5>
  60030e:	48 83 c3 01          	add    $0x1,%rbx
  600312:	48 89 da             	mov    %rbx,%rdx
  600315:	48 29 ca             	sub    %rcx,%rdx
  600318:	48 39 f2             	cmp    %rsi,%rdx
  60031b:	73 76                	jae    600393 <parse_string+0xd3>
  60031d:	eb e0                	jmp    6002ff <parse_string+0x3f>
  60031f:	48 39 f2             	cmp    %rsi,%rdx
  600322:	73 6f                	jae    600393 <parse_string+0xd3>
  600324:	48 89 d8             	mov    %rbx,%rax
  600327:	48 29 f8             	sub    %rdi,%rax
  60032a:	4c 29 c0             	sub    %r8,%rax
  60032d:	48 8d 78 01          	lea    0x1(%rax),%rdi
  600331:	41 ff 54 24 20       	call   *0x20(%r12)
  600336:	49 89 c2             	mov    %rax,%r10
  600339:	48 85 c0             	test   %rax,%rax
  60033c:	74 55                	je     600393 <parse_string+0xd3>
  60033e:	48 39 dd             	cmp    %rbx,%rbp
  600341:	0f 83 2f 01 00 00    	jae    600476 <parse_string+0x1b6>
  600347:	4d 89 d1             	mov    %r10,%r9
  60034a:	eb 03                	jmp    60034f <parse_string+0x8f>
  60034c:	49 89 d1             	mov    %rdx,%r9
  60034f:	0f b6 45 00          	movzbl 0x0(%rbp),%eax
  600353:	3c 5c                	cmp    $0x5c,%al
  600355:	74 66                	je     6003bd <parse_string+0xfd>
  600357:	48 83 c5 01          	add    $0x1,%rbp
  60035b:	49 8d 51 01          	lea    0x1(%r9),%rdx
  60035f:	41 88 01             	mov    %al,(%r9)
  600362:	48 39 dd             	cmp    %rbx,%rbp
  600365:	72 e5                	jb     60034c <parse_string+0x8c>
  600367:	c6 02 00             	movb   $0x0,(%rdx)
  60036a:	49 2b 1c 24          	sub    (%r12),%rbx
  60036e:	48 8d 43 01          	lea    0x1(%rbx),%rax
  600372:	41 c7 45 18 10 00 00 	movl   $0x10,0x18(%r13)
  600379:	00 
  60037a:	4d 89 55 20          	mov    %r10,0x20(%r13)
  60037e:	49 89 44 24 10       	mov    %rax,0x10(%r12)
  600383:	b8 01 00 00 00       	mov    $0x1,%eax
  600388:	48 83 c4 08          	add    $0x8,%rsp
  60038c:	5b                   	pop    %rbx
  60038d:	5d                   	pop    %rbp
  60038e:	41 5c                	pop    %r12
  600390:	41 5d                	pop    %r13
  600392:	c3                   	ret
  600393:	48 85 ed             	test   %rbp,%rbp
  600396:	74 09                	je     6003a1 <parse_string+0xe1>
  600398:	49 2b 2c 24          	sub    (%r12),%rbp
  60039c:	49 89 6c 24 10       	mov    %rbp,0x10(%r12)
  6003a1:	31 c0                	xor    %eax,%eax
  6003a3:	eb e3                	jmp    600388 <parse_string+0xc8>
  6003a5:	48 83 c3 01          	add    $0x1,%rbx
  6003a9:	48 89 d8             	mov    %rbx,%rax
  6003ac:	48 29 c8             	sub    %rcx,%rax
  6003af:	48 39 f0             	cmp    %rsi,%rax
  6003b2:	73 df                	jae    600393 <parse_string+0xd3>
  6003b4:	49 83 c0 01          	add    $0x1,%r8
  6003b8:	e9 51 ff ff ff       	jmp    60030e <parse_string+0x4e>
  6003bd:	0f b6 45 01          	movzbl 0x1(%rbp),%eax
  6003c1:	3c 6e                	cmp    $0x6e,%al
  6003c3:	74 7e                	je     600443 <parse_string+0x183>
  6003c5:	77 33                	ja     6003fa <parse_string+0x13a>
  6003c7:	3c 62                	cmp    $0x62,%al
  6003c9:	0f 84 84 00 00 00    	je     600453 <parse_string+0x193>
  6003cf:	77 45                	ja     600416 <parse_string+0x156>
  6003d1:	8d 50 de             	lea    -0x22(%rax),%edx
  6003d4:	80 fa 3a             	cmp    $0x3a,%dl
  6003d7:	77 5d                	ja     600436 <parse_string+0x176>
  6003d9:	48 b9 01 20 00 00 00 	movabs $0x400000000002001,%rcx
  6003e0:	00 00 04 
  6003e3:	48 0f a3 d1          	bt     %rdx,%rcx
  6003e7:	73 4d                	jae    600436 <parse_string+0x176>
  6003e9:	49 8d 51 01          	lea    0x1(%r9),%rdx
  6003ed:	b9 02 00 00 00       	mov    $0x2,%ecx
  6003f2:	48 01 cd             	add    %rcx,%rbp
  6003f5:	e9 65 ff ff ff       	jmp    60035f <parse_string+0x9f>
  6003fa:	3c 74                	cmp    $0x74,%al
  6003fc:	74 65                	je     600463 <parse_string+0x1a3>
  6003fe:	3c 75                	cmp    $0x75,%al
  600400:	74 28                	je     60042a <parse_string+0x16a>
  600402:	3c 72                	cmp    $0x72,%al
  600404:	75 30                	jne    600436 <parse_string+0x176>
  600406:	49 8d 51 01          	lea    0x1(%r9),%rdx
  60040a:	b8 0d 00 00 00       	mov    $0xd,%eax
  60040f:	b9 02 00 00 00       	mov    $0x2,%ecx
  600414:	eb dc                	jmp    6003f2 <parse_string+0x132>
  600416:	3c 66                	cmp    $0x66,%al
  600418:	75 1c                	jne    600436 <parse_string+0x176>
  60041a:	49 8d 51 01          	lea    0x1(%r9),%rdx
  60041e:	b8 0c 00 00 00       	mov    $0xc,%eax
  600423:	b9 02 00 00 00       	mov    $0x2,%ecx
  600428:	eb c8                	jmp    6003f2 <parse_string+0x132>
  60042a:	48 89 d8             	mov    %rbx,%rax
  60042d:	48 29 e8             	sub    %rbp,%rax
  600430:	48 83 f8 05          	cmp    $0x5,%rax
  600434:	7f 48                	jg     60047e <parse_string+0x1be>
  600436:	4c 89 d7             	mov    %r10,%rdi
  600439:	41 ff 54 24 28       	call   *0x28(%r12)
  60043e:	e9 55 ff ff ff       	jmp    600398 <parse_string+0xd8>
  600443:	49 8d 51 01          	lea    0x1(%r9),%rdx
  600447:	b8 0a 00 00 00       	mov    $0xa,%eax
  60044c:	b9 02 00 00 00       	mov    $0x2,%ecx
  600451:	eb 9f                	jmp    6003f2 <parse_string+0x132>
  600453:	49 8d 51 01          	lea    0x1(%r9),%rdx
  600457:	b8 08 00 00 00       	mov    $0x8,%eax
  60045c:	b9 02 00 00 00       	mov    $0x2,%ecx
  600461:	eb 8f                	jmp    6003f2 <parse_string+0x132>
  600463:	49 8d 51 01          	lea    0x1(%r9),%rdx
  600467:	b8 09 00 00 00       	mov    $0x9,%eax
  60046c:	b9 02 00 00 00       	mov    $0x2,%ecx
  600471:	e9 7c ff ff ff       	jmp    6003f2 <parse_string+0x132>
  600476:	4c 89 d2             	mov    %r10,%rdx
  600479:	e9 e9 fe ff ff       	jmp    600367 <parse_string+0xa7>
  60047e:	48 8d 7d 02          	lea    0x2(%rbp),%rdi
  600482:	e8 39 2a c0 ff       	call   202ec0 <parse_hex4>
  600487:	41 89 c0             	mov    %eax,%r8d
  60048a:	8d 80 00 24 ff ff    	lea    -0xdc00(%rax),%eax
  600490:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  600495:	76 9f                	jbe    600436 <parse_string+0x176>
  600497:	41 8d 80 00 28 ff ff 	lea    -0xd800(%r8),%eax
  60049e:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  6004a3:	0f 87 9d 00 00 00    	ja     600546 <parse_string+0x286>
  6004a9:	48 8d 55 06          	lea    0x6(%rbp),%rdx
  6004ad:	48 89 d8             	mov    %rbx,%rax
  6004b0:	48 29 d0             	sub    %rdx,%rax
  6004b3:	48 83 f8 05          	cmp    $0x5,%rax
  6004b7:	0f 8e 79 ff ff ff    	jle    600436 <parse_string+0x176>
  6004bd:	80 7d 06 5c          	cmpb   $0x5c,0x6(%rbp)
  6004c1:	0f 85 6f ff ff ff    	jne    600436 <parse_string+0x176>
  6004c7:	80 7d 07 75          	cmpb   $0x75,0x7(%rbp)
  6004cb:	0f 85 65 ff ff ff    	jne    600436 <parse_string+0x176>
  6004d1:	48 8d 7d 08          	lea    0x8(%rbp),%rdi
  6004d5:	e8 e6 29 c0 ff       	call   202ec0 <parse_hex4>
  6004da:	89 c2                	mov    %eax,%edx
  6004dc:	8d 80 00 24 ff ff    	lea    -0xdc00(%rax),%eax
  6004e2:	3d ff 03 00 00       	cmp    $0x3ff,%eax
  6004e7:	0f 87 49 ff ff ff    	ja     600436 <parse_string+0x176>
  6004ed:	44 89 c0             	mov    %r8d,%eax
  6004f0:	81 e2 ff 03 00 00    	and    $0x3ff,%edx
  6004f6:	b9 0c 00 00 00       	mov    $0xc,%ecx
  6004fb:	c1 e0 0a             	shl    $0xa,%eax
  6004fe:	25 00 fc 0f 00       	and    $0xffc00,%eax
  600503:	09 d0                	or     %edx,%eax
  600505:	8d b0 00 00 01 00    	lea    0x10000(%rax),%esi
  60050b:	b8 f0 ff ff ff       	mov    $0xfffffff0,%eax
  600510:	41 b8 03 00 00 00    	mov    $0x3,%r8d
  600516:	ba 04 00 00 00       	mov    $0x4,%edx
  60051b:	45 0f b6 d8          	movzbl %r8b,%r11d
  60051f:	4d 01 cb             	add    %r9,%r11
  600522:	89 f7                	mov    %esi,%edi
  600524:	49 83 eb 01          	sub    $0x1,%r11
  600528:	48 c1 ee 06          	shr    $0x6,%rsi
  60052c:	83 e7 3f             	and    $0x3f,%edi
  60052f:	83 cf 80             	or     $0xffffff80,%edi
  600532:	41 88 7b 01          	mov    %dil,0x1(%r11)
  600536:	41 80 e8 01          	sub    $0x1,%r8b
  60053a:	75 e6                	jne    600522 <parse_string+0x262>
  60053c:	09 f0                	or     %esi,%eax
  60053e:	4c 01 ca             	add    %r9,%rdx
  600541:	e9 ac fe ff ff       	jmp    6003f2 <parse_string+0x132>
  600546:	44 89 c6             	mov    %r8d,%esi
  600549:	41 83 f8 7f          	cmp    $0x7f,%r8d
  60054d:	77 0f                	ja     60055e <parse_string+0x29e>
  60054f:	44 89 c0             	mov    %r8d,%eax
  600552:	b9 06 00 00 00       	mov    $0x6,%ecx
  600557:	ba 01 00 00 00       	mov    $0x1,%edx
  60055c:	eb e0                	jmp    60053e <parse_string+0x27e>
  60055e:	48 81 fe ff 07 00 00 	cmp    $0x7ff,%rsi
  600565:	77 17                	ja     60057e <parse_string+0x2be>
  600567:	b9 06 00 00 00       	mov    $0x6,%ecx
  60056c:	b8 c0 ff ff ff       	mov    $0xffffffc0,%eax
  600571:	41 b8 01 00 00 00    	mov    $0x1,%r8d
  600577:	ba 02 00 00 00       	mov    $0x2,%edx
  60057c:	eb 9d                	jmp    60051b <parse_string+0x25b>
  60057e:	48 81 fe ff ff 00 00 	cmp    $0xffff,%rsi
  600585:	77 1a                	ja     6005a1 <parse_string+0x2e1>
  600587:	b9 06 00 00 00       	mov    $0x6,%ecx
  60058c:	b8 e0 ff ff ff       	mov    $0xffffffe0,%eax
  600591:	41 b8 02 00 00 00    	mov    $0x2,%r8d
  600597:	ba 03 00 00 00       	mov    $0x3,%edx
  60059c:	e9 7a ff ff ff       	jmp    60051b <parse_string+0x25b>
  6005a1:	48 81 fe ff ff 10 00 	cmp    $0x10ffff,%rsi
  6005a8:	0f 87 88 fe ff ff    	ja     600436 <parse_string+0x176>
  6005ae:	b9 06 00 00 00       	mov    $0x6,%ecx
  6005b3:	e9 53 ff ff ff       	jmp    60050b <parse_string+0x24b>
