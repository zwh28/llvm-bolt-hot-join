
/tmp/tmpkjpjxk4c/checkF:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .plt.sec:

Disassembly of section .text:

00000000006006c0 <cJSON_Delete>:
  6006c0:	f3 0f 1e fa          	endbr64
  6006c4:	48 85 ff             	test   %rdi,%rdi
  6006c7:	0f 84 83 00 00 00    	je     600750 <cJSON_Delete+0x90>
  6006cd:	55                   	push   %rbp
  6006ce:	48 89 fd             	mov    %rdi,%rbp
  6006d1:	53                   	push   %rbx
  6006d2:	48 83 ec 08          	sub    $0x8,%rsp
  6006d6:	48 89 eb             	mov    %rbp,%rbx
  6006d9:	48 8b 6d 00          	mov    0x0(%rbp),%rbp
  6006dd:	8b 43 18             	mov    0x18(%rbx),%eax
  6006e0:	89 c2                	mov    %eax,%edx
  6006e2:	f6 c4 01             	test   $0x1,%ah
  6006e5:	75 38                	jne    60071f <cJSON_Delete+0x5f>
  6006e7:	48 8b 7b 10          	mov    0x10(%rbx),%rdi
  6006eb:	48 85 ff             	test   %rdi,%rdi
  6006ee:	75 1c                	jne    60070c <cJSON_Delete+0x4c>
  6006f0:	48 8b 7b 20          	mov    0x20(%rbx),%rdi
  6006f4:	48 85 ff             	test   %rdi,%rdi
  6006f7:	74 24                	je     60071d <cJSON_Delete+0x5d>
  6006f9:	ff 15 e9 85 c0 ff    	call   *-0x3f7a17(%rip)        # 208ce8 <free@GLIBC_2.2.5>
  6006ff:	48 c7 43 20 00 00 00 	movq   $0x0,0x20(%rbx)
  600706:	00 
  600707:	8b 53 18             	mov    0x18(%rbx),%edx
  60070a:	eb 13                	jmp    60071f <cJSON_Delete+0x5f>
  60070c:	e8 af ff ff ff       	call   6006c0 <cJSON_Delete>
  600711:	8b 43 18             	mov    0x18(%rbx),%eax
  600714:	89 c2                	mov    %eax,%edx
  600716:	f6 c4 01             	test   $0x1,%ah
  600719:	75 04                	jne    60071f <cJSON_Delete+0x5f>
  60071b:	eb d3                	jmp    6006f0 <cJSON_Delete+0x30>
  60071d:	89 c2                	mov    %eax,%edx
  60071f:	80 e6 02             	and    $0x2,%dh
  600722:	75 17                	jne    60073b <cJSON_Delete+0x7b>
  600724:	48 8b 7b 38          	mov    0x38(%rbx),%rdi
  600728:	48 85 ff             	test   %rdi,%rdi
  60072b:	74 0e                	je     60073b <cJSON_Delete+0x7b>
  60072d:	ff 15 b5 85 c0 ff    	call   *-0x3f7a4b(%rip)        # 208ce8 <free@GLIBC_2.2.5>
  600733:	48 c7 43 38 00 00 00 	movq   $0x0,0x38(%rbx)
  60073a:	00 
  60073b:	48 89 df             	mov    %rbx,%rdi
  60073e:	ff 15 a4 85 c0 ff    	call   *-0x3f7a5c(%rip)        # 208ce8 <free@GLIBC_2.2.5>
  600744:	48 85 ed             	test   %rbp,%rbp
  600747:	75 8d                	jne    6006d6 <cJSON_Delete+0x16>
  600749:	48 83 c4 08          	add    $0x8,%rsp
  60074d:	5b                   	pop    %rbx
  60074e:	5d                   	pop    %rbp
  60074f:	c3                   	ret
  600750:	c3                   	ret
