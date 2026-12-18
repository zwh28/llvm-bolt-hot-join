
/tmp/tmp1pa1nkd7/joinB:     file format elf64-x86-64


Disassembly of section .bolt.org.text:

Disassembly of section .init:

Disassembly of section .fini:

Disassembly of section .plt:

Disassembly of section .text:

0000000000600302 <dispatch>:
  600302:	89 f8                	mov    %edi,%eax
  600304:	83 c0 01             	add    $0x1,%eax
  600307:	f7 c7 01 00 00 00    	test   $0x1,%edi
  60030d:	75 3b                	jne    60034a <dispatch+0x48>
  60030f:	83 c0 02             	add    $0x2,%eax
  600312:	f7 c7 02 00 00 00    	test   $0x2,%edi
  600318:	74 04                	je     60031e <dispatch+0x1c>
  60031a:	83 c0 0d             	add    $0xd,%eax
  60031d:	c3                   	ret
  60031e:	83 c0 03             	add    $0x3,%eax
  600321:	f7 c7 04 00 00 00    	test   $0x4,%edi
  600327:	74 39                	je     600362 <dispatch+0x60>
  600329:	83 c0 05             	add    $0x5,%eax
  60032c:	f7 c7 10 00 00 00    	test   $0x10,%edi
  600332:	75 e9                	jne    60031d <dispatch+0x1b>
  600334:	83 c0 06             	add    $0x6,%eax
  600337:	f7 c7 20 00 00 00    	test   $0x20,%edi
  60033d:	74 30                	je     60036f <dispatch+0x6d>
  60033f:	83 c0 0a             	add    $0xa,%eax
  600342:	f7 c7 00 02 00 00    	test   $0x200,%edi
  600348:	75 0b                	jne    600355 <dispatch+0x53>
  60034a:	83 c0 0b             	add    $0xb,%eax
  60034d:	f7 c7 00 04 00 00    	test   $0x400,%edi
  600353:	75 c8                	jne    60031d <dispatch+0x1b>
  600355:	83 c0 0c             	add    $0xc,%eax
  600358:	f7 c7 00 08 00 00    	test   $0x800,%edi
  60035e:	75 bd                	jne    60031d <dispatch+0x1b>
  600360:	eb b8                	jmp    60031a <dispatch+0x18>
  600362:	83 c0 04             	add    $0x4,%eax
  600365:	f7 c7 08 00 00 00    	test   $0x8,%edi
  60036b:	75 dd                	jne    60034a <dispatch+0x48>
  60036d:	eb ba                	jmp    600329 <dispatch+0x27>
  60036f:	83 c0 07             	add    $0x7,%eax
  600372:	f7 c7 40 00 00 00    	test   $0x40,%edi
  600378:	75 d0                	jne    60034a <dispatch+0x48>
  60037a:	83 c0 08             	add    $0x8,%eax
  60037d:	f7 c7 80 00 00 00    	test   $0x80,%edi
  600383:	75 c5                	jne    60034a <dispatch+0x48>
  600385:	83 c0 09             	add    $0x9,%eax
  600388:	f7 c7 00 01 00 00    	test   $0x100,%edi
  60038e:	75 8a                	jne    60031a <dispatch+0x18>
  600390:	eb ad                	jmp    60033f <dispatch+0x3d>
