
/tmp/tmpkrvyswlw/joinD:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .text:

0000000000600302 <dispatch>:
  600302:	89 f8                	mov    %edi,%eax
  600304:	83 c0 01             	add    $0x1,%eax
  600307:	f7 c7 01 00 00 00    	test   $0x1,%edi
  60030d:	75 37                	jne    600346 <dispatch+0x44>
  60030f:	83 c0 02             	add    $0x2,%eax
  600312:	f7 c7 02 00 00 00    	test   $0x2,%edi
  600318:	75 42                	jne    60035c <dispatch+0x5a>
  60031a:	83 c0 03             	add    $0x3,%eax
  60031d:	f7 c7 04 00 00 00    	test   $0x4,%edi
  600323:	74 3b                	je     600360 <dispatch+0x5e>
  600325:	83 c0 05             	add    $0x5,%eax
  600328:	f7 c7 10 00 00 00    	test   $0x10,%edi
  60032e:	75 2f                	jne    60035f <dispatch+0x5d>
  600330:	83 c0 06             	add    $0x6,%eax
  600333:	f7 c7 20 00 00 00    	test   $0x20,%edi
  600339:	74 32                	je     60036d <dispatch+0x6b>
  60033b:	83 c0 0a             	add    $0xa,%eax
  60033e:	f7 c7 00 02 00 00    	test   $0x200,%edi
  600344:	75 0b                	jne    600351 <dispatch+0x4f>
  600346:	83 c0 0b             	add    $0xb,%eax
  600349:	f7 c7 00 04 00 00    	test   $0x400,%edi
  60034f:	75 0e                	jne    60035f <dispatch+0x5d>
  600351:	83 c0 0c             	add    $0xc,%eax
  600354:	f7 c7 00 08 00 00    	test   $0x800,%edi
  60035a:	75 03                	jne    60035f <dispatch+0x5d>
  60035c:	83 c0 0d             	add    $0xd,%eax
  60035f:	c3                   	ret
  600360:	83 c0 04             	add    $0x4,%eax
  600363:	f7 c7 08 00 00 00    	test   $0x8,%edi
  600369:	75 db                	jne    600346 <dispatch+0x44>
  60036b:	eb b8                	jmp    600325 <dispatch+0x23>
  60036d:	83 c0 07             	add    $0x7,%eax
  600370:	f7 c7 40 00 00 00    	test   $0x40,%edi
  600376:	75 ce                	jne    600346 <dispatch+0x44>
  600378:	83 c0 08             	add    $0x8,%eax
  60037b:	f7 c7 80 00 00 00    	test   $0x80,%edi
  600381:	75 c3                	jne    600346 <dispatch+0x44>
  600383:	83 c0 09             	add    $0x9,%eax
  600386:	f7 c7 00 01 00 00    	test   $0x100,%edi
  60038c:	75 ce                	jne    60035c <dispatch+0x5a>
  60038e:	eb ab                	jmp    60033b <dispatch+0x39>
