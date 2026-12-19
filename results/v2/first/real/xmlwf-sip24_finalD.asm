
/tmp/tmpkjpjxk4c/xmlwfD:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .plt.sec:

Disassembly of section .text:

0000000000601ece <sip24_final>:
  601ece:	48 8b 47 28          	mov    0x28(%rdi),%rax
  601ed2:	4c 8b 47 30          	mov    0x30(%rdi),%r8
  601ed6:	48 8d 57 20          	lea    0x20(%rdi),%rdx
  601eda:	48 29 d0             	sub    %rdx,%rax
  601edd:	49 01 c0             	add    %rax,%r8
  601ee0:	49 c1 e0 38          	shl    $0x38,%r8
  601ee4:	3c 04                	cmp    $0x4,%al
  601ee6:	74 2a                	je     601f12 <sip24_final+0x44>
  601ee8:	7f 09                	jg     601ef3 <sip24_final+0x25>
  601eea:	3c 02                	cmp    $0x2,%al
  601eec:	74 3a                	je     601f28 <sip24_final+0x5a>
  601eee:	e9 fc 00 00 00       	jmp    601fef <sip24_final+0x121>
  601ef3:	3c 06                	cmp    $0x6,%al
  601ef5:	0f 84 14 01 00 00    	je     60200f <sip24_final+0x141>
  601efb:	3c 07                	cmp    $0x7,%al
  601efd:	0f 84 01 01 00 00    	je     602004 <sip24_final+0x136>
  601f03:	3c 05                	cmp    $0x5,%al
  601f05:	75 33                	jne    601f3a <sip24_final+0x6c>
  601f07:	0f b6 47 24          	movzbl 0x24(%rdi),%eax
  601f0b:	48 c1 e0 20          	shl    $0x20,%rax
  601f0f:	49 09 c0             	or     %rax,%r8
  601f12:	0f b6 47 23          	movzbl 0x23(%rdi),%eax
  601f16:	48 c1 e0 18          	shl    $0x18,%rax
  601f1a:	49 09 c0             	or     %rax,%r8
  601f1d:	0f b6 47 22          	movzbl 0x22(%rdi),%eax
  601f21:	48 c1 e0 10          	shl    $0x10,%rax
  601f25:	49 09 c0             	or     %rax,%r8
  601f28:	0f b6 47 21          	movzbl 0x21(%rdi),%eax
  601f2c:	48 c1 e0 08          	shl    $0x8,%rax
  601f30:	49 09 c0             	or     %rax,%r8
  601f33:	0f b6 47 20          	movzbl 0x20(%rdi),%eax
  601f37:	49 09 c0             	or     %rax,%r8
  601f3a:	48 8b 57 18          	mov    0x18(%rdi),%rdx
  601f3e:	4c 8b 0f             	mov    (%rdi),%r9
  601f41:	41 ba 02 00 00 00    	mov    $0x2,%r10d
  601f47:	48 8b 4f 08          	mov    0x8(%rdi),%rcx
  601f4b:	48 8b 77 10          	mov    0x10(%rdi),%rsi
  601f4f:	4c 31 c2             	xor    %r8,%rdx
  601f52:	eb 06                	jmp    601f5a <sip24_final+0x8c>
  601f54:	41 ba 01 00 00 00    	mov    $0x1,%r10d
  601f5a:	49 01 c9             	add    %rcx,%r9
  601f5d:	48 01 d6             	add    %rdx,%rsi
  601f60:	48 c1 c1 0d          	rol    $0xd,%rcx
  601f64:	48 c1 c2 10          	rol    $0x10,%rdx
  601f68:	4c 31 c9             	xor    %r9,%rcx
  601f6b:	49 c1 c1 20          	rol    $0x20,%r9
  601f6f:	48 31 f2             	xor    %rsi,%rdx
  601f72:	48 01 ce             	add    %rcx,%rsi
  601f75:	48 c1 c1 11          	rol    $0x11,%rcx
  601f79:	49 01 d1             	add    %rdx,%r9
  601f7c:	48 c1 c2 15          	rol    $0x15,%rdx
  601f80:	48 31 f1             	xor    %rsi,%rcx
  601f83:	4c 31 ca             	xor    %r9,%rdx
  601f86:	48 c1 c6 20          	rol    $0x20,%rsi
  601f8a:	41 83 fa 01          	cmp    $0x1,%r10d
  601f8e:	75 c4                	jne    601f54 <sip24_final+0x86>
  601f90:	4d 31 c8             	xor    %r9,%r8
  601f93:	40 80 f6 ff          	xor    $0xff,%sil
  601f97:	41 b9 04 00 00 00    	mov    $0x4,%r9d
  601f9d:	49 01 c8             	add    %rcx,%r8
  601fa0:	48 01 d6             	add    %rdx,%rsi
  601fa3:	48 c1 c1 0d          	rol    $0xd,%rcx
  601fa7:	48 c1 c2 10          	rol    $0x10,%rdx
  601fab:	4c 31 c1             	xor    %r8,%rcx
  601fae:	49 c1 c0 20          	rol    $0x20,%r8
  601fb2:	48 31 f2             	xor    %rsi,%rdx
  601fb5:	48 01 ce             	add    %rcx,%rsi
  601fb8:	48 c1 c1 11          	rol    $0x11,%rcx
  601fbc:	49 01 d0             	add    %rdx,%r8
  601fbf:	48 c1 c2 15          	rol    $0x15,%rdx
  601fc3:	48 31 f1             	xor    %rsi,%rcx
  601fc6:	4c 31 c2             	xor    %r8,%rdx
  601fc9:	48 c1 c6 20          	rol    $0x20,%rsi
  601fcd:	41 83 e9 01          	sub    $0x1,%r9d
  601fd1:	75 ca                	jne    601f9d <sip24_final+0xcf>
  601fd3:	48 89 d0             	mov    %rdx,%rax
  601fd6:	4c 89 07             	mov    %r8,(%rdi)
  601fd9:	48 31 c8             	xor    %rcx,%rax
  601fdc:	48 89 57 18          	mov    %rdx,0x18(%rdi)
  601fe0:	4c 31 c0             	xor    %r8,%rax
  601fe3:	48 89 4f 08          	mov    %rcx,0x8(%rdi)
  601fe7:	48 89 77 10          	mov    %rsi,0x10(%rdi)
  601feb:	48 31 f0             	xor    %rsi,%rax
  601fee:	c3                   	ret
  601fef:	3c 03                	cmp    $0x3,%al
  601ff1:	0f 84 26 ff ff ff    	je     601f1d <sip24_final+0x4f>
  601ff7:	3c 01                	cmp    $0x1,%al
  601ff9:	0f 84 34 ff ff ff    	je     601f33 <sip24_final+0x65>
  601fff:	e9 36 ff ff ff       	jmp    601f3a <sip24_final+0x6c>
  602004:	0f b6 47 26          	movzbl 0x26(%rdi),%eax
  602008:	48 c1 e0 30          	shl    $0x30,%rax
  60200c:	49 09 c0             	or     %rax,%r8
  60200f:	0f b6 47 25          	movzbl 0x25(%rdi),%eax
  602013:	48 c1 e0 28          	shl    $0x28,%rax
  602017:	49 09 c0             	or     %rax,%r8
  60201a:	e9 e8 fe ff ff       	jmp    601f07 <sip24_final+0x39>
