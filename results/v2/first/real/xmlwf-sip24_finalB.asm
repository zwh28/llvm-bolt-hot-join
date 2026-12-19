
/tmp/tmpkjpjxk4c/xmlwfB:     file format elf64-x86-64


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
  601ee6:	0f 85 80 00 00 00    	jne    601f6c <sip24_final+0x9e>
  601eec:	0f b6 47 23          	movzbl 0x23(%rdi),%eax
  601ef0:	48 c1 e0 18          	shl    $0x18,%rax
  601ef4:	49 09 c0             	or     %rax,%r8
  601ef7:	0f b6 47 22          	movzbl 0x22(%rdi),%eax
  601efb:	48 c1 e0 10          	shl    $0x10,%rax
  601eff:	49 09 c0             	or     %rax,%r8
  601f02:	0f b6 47 21          	movzbl 0x21(%rdi),%eax
  601f06:	48 c1 e0 08          	shl    $0x8,%rax
  601f0a:	49 09 c0             	or     %rax,%r8
  601f0d:	0f b6 47 20          	movzbl 0x20(%rdi),%eax
  601f11:	49 09 c0             	or     %rax,%r8
  601f14:	48 8b 57 18          	mov    0x18(%rdi),%rdx
  601f18:	4c 8b 0f             	mov    (%rdi),%r9
  601f1b:	41 ba 02 00 00 00    	mov    $0x2,%r10d
  601f21:	48 8b 4f 08          	mov    0x8(%rdi),%rcx
  601f25:	48 8b 77 10          	mov    0x10(%rdi),%rsi
  601f29:	4c 31 c2             	xor    %r8,%rdx
  601f2c:	eb 06                	jmp    601f34 <sip24_final+0x66>
  601f2e:	41 ba 01 00 00 00    	mov    $0x1,%r10d
  601f34:	49 01 c9             	add    %rcx,%r9
  601f37:	48 01 d6             	add    %rdx,%rsi
  601f3a:	48 c1 c1 0d          	rol    $0xd,%rcx
  601f3e:	48 c1 c2 10          	rol    $0x10,%rdx
  601f42:	4c 31 c9             	xor    %r9,%rcx
  601f45:	49 c1 c1 20          	rol    $0x20,%r9
  601f49:	48 31 f2             	xor    %rsi,%rdx
  601f4c:	48 01 ce             	add    %rcx,%rsi
  601f4f:	48 c1 c1 11          	rol    $0x11,%rcx
  601f53:	49 01 d1             	add    %rdx,%r9
  601f56:	48 c1 c2 15          	rol    $0x15,%rdx
  601f5a:	48 31 f1             	xor    %rsi,%rcx
  601f5d:	4c 31 ca             	xor    %r9,%rdx
  601f60:	48 c1 c6 20          	rol    $0x20,%rsi
  601f64:	41 83 fa 01          	cmp    $0x1,%r10d
  601f68:	75 c4                	jne    601f2e <sip24_final+0x60>
  601f6a:	eb 2f                	jmp    601f9b <sip24_final+0xcd>
  601f6c:	7f 09                	jg     601f77 <sip24_final+0xa9>
  601f6e:	3c 02                	cmp    $0x2,%al
  601f70:	74 90                	je     601f02 <sip24_final+0x34>
  601f72:	e9 83 00 00 00       	jmp    601ffa <sip24_final+0x12c>
  601f77:	3c 06                	cmp    $0x6,%al
  601f79:	0f 84 9b 00 00 00    	je     60201a <sip24_final+0x14c>
  601f7f:	3c 07                	cmp    $0x7,%al
  601f81:	0f 84 88 00 00 00    	je     60200f <sip24_final+0x141>
  601f87:	3c 05                	cmp    $0x5,%al
  601f89:	75 89                	jne    601f14 <sip24_final+0x46>
  601f8b:	0f b6 47 24          	movzbl 0x24(%rdi),%eax
  601f8f:	48 c1 e0 20          	shl    $0x20,%rax
  601f93:	49 09 c0             	or     %rax,%r8
  601f96:	e9 51 ff ff ff       	jmp    601eec <sip24_final+0x1e>
  601f9b:	4d 31 c8             	xor    %r9,%r8
  601f9e:	40 80 f6 ff          	xor    $0xff,%sil
  601fa2:	41 b9 04 00 00 00    	mov    $0x4,%r9d
  601fa8:	49 01 c8             	add    %rcx,%r8
  601fab:	48 01 d6             	add    %rdx,%rsi
  601fae:	48 c1 c1 0d          	rol    $0xd,%rcx
  601fb2:	48 c1 c2 10          	rol    $0x10,%rdx
  601fb6:	4c 31 c1             	xor    %r8,%rcx
  601fb9:	49 c1 c0 20          	rol    $0x20,%r8
  601fbd:	48 31 f2             	xor    %rsi,%rdx
  601fc0:	48 01 ce             	add    %rcx,%rsi
  601fc3:	48 c1 c1 11          	rol    $0x11,%rcx
  601fc7:	49 01 d0             	add    %rdx,%r8
  601fca:	48 c1 c2 15          	rol    $0x15,%rdx
  601fce:	48 31 f1             	xor    %rsi,%rcx
  601fd1:	4c 31 c2             	xor    %r8,%rdx
  601fd4:	48 c1 c6 20          	rol    $0x20,%rsi
  601fd8:	41 83 e9 01          	sub    $0x1,%r9d
  601fdc:	75 ca                	jne    601fa8 <sip24_final+0xda>
  601fde:	48 89 d0             	mov    %rdx,%rax
  601fe1:	4c 89 07             	mov    %r8,(%rdi)
  601fe4:	48 31 c8             	xor    %rcx,%rax
  601fe7:	48 89 57 18          	mov    %rdx,0x18(%rdi)
  601feb:	4c 31 c0             	xor    %r8,%rax
  601fee:	48 89 4f 08          	mov    %rcx,0x8(%rdi)
  601ff2:	48 89 77 10          	mov    %rsi,0x10(%rdi)
  601ff6:	48 31 f0             	xor    %rsi,%rax
  601ff9:	c3                   	ret
  601ffa:	3c 03                	cmp    $0x3,%al
  601ffc:	0f 84 f5 fe ff ff    	je     601ef7 <sip24_final+0x29>
  602002:	3c 01                	cmp    $0x1,%al
  602004:	0f 84 03 ff ff ff    	je     601f0d <sip24_final+0x3f>
  60200a:	e9 05 ff ff ff       	jmp    601f14 <sip24_final+0x46>
  60200f:	0f b6 47 26          	movzbl 0x26(%rdi),%eax
  602013:	48 c1 e0 30          	shl    $0x30,%rax
  602017:	49 09 c0             	or     %rax,%r8
  60201a:	0f b6 47 25          	movzbl 0x25(%rdi),%eax
  60201e:	48 c1 e0 28          	shl    $0x28,%rax
  602022:	49 09 c0             	or     %rax,%r8
  602025:	e9 61 ff ff ff       	jmp    601f8b <sip24_final+0xbd>
