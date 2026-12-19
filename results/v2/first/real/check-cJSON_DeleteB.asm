
/tmp/tmpkjpjxk4c/checkB:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .plt.sec:

Disassembly of section .text:

00000000006006c0 <cJSON_Delete>:
  6006c0:	f3 0f 1e fa          	endbr64
  6006c4:	48 85 ff             	test   %rdi,%rdi
  6006c7:	0f 84 85 00 00 00    	je     600752 <cJSON_Delete+0x92>
  6006cd:	55                   	push   %rbp
  6006ce:	48 89 fd             	mov    %rdi,%rbp
  6006d1:	53                   	push   %rbx
  6006d2:	48 83 ec 08          	sub    $0x8,%rsp
  6006d6:	eb 2c                	jmp    600704 <cJSON_Delete+0x44>
  6006d8:	89 c2                	mov    %eax,%edx
  6006da:	80 e6 02             	and    $0x2,%dh
  6006dd:	75 17                	jne    6006f6 <cJSON_Delete+0x36>
  6006df:	48 8b 7b 38          	mov    0x38(%rbx),%rdi
  6006e3:	48 85 ff             	test   %rdi,%rdi
  6006e6:	74 0e                	je     6006f6 <cJSON_Delete+0x36>
  6006e8:	ff 15 fa 85 c0 ff    	call   *-0x3f7a06(%rip)        # 208ce8 <free@GLIBC_2.2.5>
  6006ee:	48 c7 43 38 00 00 00 	movq   $0x0,0x38(%rbx)
  6006f5:	00 
  6006f6:	48 89 df             	mov    %rbx,%rdi
  6006f9:	ff 15 e9 85 c0 ff    	call   *-0x3f7a17(%rip)        # 208ce8 <free@GLIBC_2.2.5>
  6006ff:	48 85 ed             	test   %rbp,%rbp
  600702:	74 47                	je     60074b <cJSON_Delete+0x8b>
  600704:	48 89 eb             	mov    %rbp,%rbx
  600707:	48 8b 6d 00          	mov    0x0(%rbp),%rbp
  60070b:	8b 43 18             	mov    0x18(%rbx),%eax
  60070e:	89 c2                	mov    %eax,%edx
  600710:	f6 c4 01             	test   $0x1,%ah
  600713:	75 c5                	jne    6006da <cJSON_Delete+0x1a>
  600715:	48 8b 7b 10          	mov    0x10(%rbx),%rdi
  600719:	48 85 ff             	test   %rdi,%rdi
  60071c:	75 1c                	jne    60073a <cJSON_Delete+0x7a>
  60071e:	48 8b 7b 20          	mov    0x20(%rbx),%rdi
  600722:	48 85 ff             	test   %rdi,%rdi
  600725:	74 b1                	je     6006d8 <cJSON_Delete+0x18>
  600727:	ff 15 bb 85 c0 ff    	call   *-0x3f7a45(%rip)        # 208ce8 <free@GLIBC_2.2.5>
  60072d:	48 c7 43 20 00 00 00 	movq   $0x0,0x20(%rbx)
  600734:	00 
  600735:	8b 53 18             	mov    0x18(%rbx),%edx
  600738:	eb a0                	jmp    6006da <cJSON_Delete+0x1a>
  60073a:	e8 81 ff ff ff       	call   6006c0 <cJSON_Delete>
  60073f:	8b 43 18             	mov    0x18(%rbx),%eax
  600742:	89 c2                	mov    %eax,%edx
  600744:	f6 c4 01             	test   $0x1,%ah
  600747:	75 91                	jne    6006da <cJSON_Delete+0x1a>
  600749:	eb d3                	jmp    60071e <cJSON_Delete+0x5e>
  60074b:	48 83 c4 08          	add    $0x8,%rsp
  60074f:	5b                   	pop    %rbx
  600750:	5d                   	pop    %rbp
  600751:	c3                   	ret
  600752:	c3                   	ret
