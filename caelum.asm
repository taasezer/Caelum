
caelum.elf:     file format elf64-x86-64


Disassembly of section .text:

ffffffff80000000 <_start>:
ffffffff80000000:	fa                   	cli
ffffffff80000001:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
ffffffff80000005:	e8 8e 00 00 00       	call   ffffffff80000098 <init_gdt>
ffffffff8000000a:	e8 cd 03 00 00       	call   ffffffff800003dc <init_cpu>
ffffffff8000000f:	e8 ac 00 00 00       	call   ffffffff800000c0 <init_idt>
ffffffff80000014:	e8 77 06 00 00       	call   ffffffff80000690 <early_mem_init>
ffffffff80000019:	e8 72 60 00 00       	call   ffffffff80006090 <numa_init>
ffffffff8000001e:	e8 3d 58 00 00       	call   ffffffff80005860 <pmm_init>
ffffffff80000023:	e8 f8 60 00 00       	call   ffffffff80006120 <slab_init>
ffffffff80000028:	e8 53 7e 00 00       	call   ffffffff80007e80 <vmm_init>
ffffffff8000002d:	e8 9e 24 00 00       	call   ffffffff800024d0 <process_subsystem_init>
ffffffff80000032:	e8 b9 3d 00 00       	call   ffffffff80003df0 <thread_subsystem_init>
ffffffff80000037:	e8 24 08 00 00       	call   ffffffff80000860 <acpi_init>
ffffffff8000003c:	e8 cf 10 00 00       	call   ffffffff80001110 <smp_init>
ffffffff80000041:	66 ba f8 03          	mov    $0x3f8,%dx
ffffffff80000045:	b0 43                	mov    $0x43,%al
ffffffff80000047:	ee                   	out    %al,(%dx)
ffffffff80000048:	b0 41                	mov    $0x41,%al
ffffffff8000004a:	ee                   	out    %al,(%dx)
ffffffff8000004b:	b0 45                	mov    $0x45,%al
ffffffff8000004d:	ee                   	out    %al,(%dx)
ffffffff8000004e:	b0 4c                	mov    $0x4c,%al
ffffffff80000050:	ee                   	out    %al,(%dx)
ffffffff80000051:	b0 55                	mov    $0x55,%al
ffffffff80000053:	ee                   	out    %al,(%dx)
ffffffff80000054:	b0 4d                	mov    $0x4d,%al
ffffffff80000056:	ee                   	out    %al,(%dx)
ffffffff80000057:	b0 20                	mov    $0x20,%al
ffffffff80000059:	ee                   	out    %al,(%dx)
ffffffff8000005a:	b0 42                	mov    $0x42,%al
ffffffff8000005c:	ee                   	out    %al,(%dx)
ffffffff8000005d:	b0 4f                	mov    $0x4f,%al
ffffffff8000005f:	ee                   	out    %al,(%dx)
ffffffff80000060:	b0 4f                	mov    $0x4f,%al
ffffffff80000062:	ee                   	out    %al,(%dx)
ffffffff80000063:	b0 54                	mov    $0x54,%al
ffffffff80000065:	ee                   	out    %al,(%dx)
ffffffff80000066:	b0 20                	mov    $0x20,%al
ffffffff80000068:	ee                   	out    %al,(%dx)
ffffffff80000069:	b0 53                	mov    $0x53,%al
ffffffff8000006b:	ee                   	out    %al,(%dx)
ffffffff8000006c:	b0 54                	mov    $0x54,%al
ffffffff8000006e:	ee                   	out    %al,(%dx)
ffffffff8000006f:	b0 41                	mov    $0x41,%al
ffffffff80000071:	ee                   	out    %al,(%dx)
ffffffff80000072:	b0 47                	mov    $0x47,%al
ffffffff80000074:	ee                   	out    %al,(%dx)
ffffffff80000075:	b0 45                	mov    $0x45,%al
ffffffff80000077:	ee                   	out    %al,(%dx)
ffffffff80000078:	b0 20                	mov    $0x20,%al
ffffffff8000007a:	ee                   	out    %al,(%dx)
ffffffff8000007b:	b0 53                	mov    $0x53,%al
ffffffff8000007d:	ee                   	out    %al,(%dx)
ffffffff8000007e:	b0 55                	mov    $0x55,%al
ffffffff80000080:	ee                   	out    %al,(%dx)
ffffffff80000081:	b0 43                	mov    $0x43,%al
ffffffff80000083:	ee                   	out    %al,(%dx)
ffffffff80000084:	b0 43                	mov    $0x43,%al
ffffffff80000086:	ee                   	out    %al,(%dx)
ffffffff80000087:	b0 45                	mov    $0x45,%al
ffffffff80000089:	ee                   	out    %al,(%dx)
ffffffff8000008a:	b0 53                	mov    $0x53,%al
ffffffff8000008c:	ee                   	out    %al,(%dx)
ffffffff8000008d:	b0 53                	mov    $0x53,%al
ffffffff8000008f:	ee                   	out    %al,(%dx)
ffffffff80000090:	b0 0a                	mov    $0xa,%al
ffffffff80000092:	ee                   	out    %al,(%dx)

ffffffff80000093 <.halt>:
ffffffff80000093:	f4                   	hlt
ffffffff80000094:	eb fd                	jmp    ffffffff80000093 <.halt>
ffffffff80000096:	cc                   	int3
ffffffff80000097:	cc                   	int3

ffffffff80000098 <init_gdt>:
ffffffff80000098:	0f 01 14 25 40 d0 00 	lgdt   0xffffffff8000d040
ffffffff8000009f:	80 
ffffffff800000a0:	66 b8 10 00          	mov    $0x10,%ax
ffffffff800000a4:	66 8e d8             	mov    %ax,%ds
ffffffff800000a7:	66 8e c0             	mov    %ax,%es
ffffffff800000aa:	66 8e e0             	mov    %ax,%fs
ffffffff800000ad:	66 8e e8             	mov    %ax,%gs
ffffffff800000b0:	66 8e d0             	mov    %ax,%ss
ffffffff800000b3:	6a 08                	push   $0x8
ffffffff800000b5:	48 8d 05 03 00 00 00 	lea    0x3(%rip),%rax        # ffffffff800000bf <.reload_cs>
ffffffff800000bc:	50                   	push   %rax
ffffffff800000bd:	48 cb                	lretq

ffffffff800000bf <.reload_cs>:
ffffffff800000bf:	c3                   	ret

ffffffff800000c0 <init_idt>:
ffffffff800000c0:	48 8d 05 6c 01 00 00 	lea    0x16c(%rip),%rax        # ffffffff80000233 <isr3>
ffffffff800000c7:	48 8d 3d c2 d0 00 00 	lea    0xd0c2(%rip),%rdi        # ffffffff8000d190 <idt_table>
ffffffff800000ce:	48 83 c7 30          	add    $0x30,%rdi
ffffffff800000d2:	48 89 c1             	mov    %rax,%rcx
ffffffff800000d5:	66 89 0f             	mov    %cx,(%rdi)
ffffffff800000d8:	66 c7 47 02 08 00    	movw   $0x8,0x2(%rdi)
ffffffff800000de:	66 c7 47 04 00 8e    	movw   $0x8e00,0x4(%rdi)
ffffffff800000e4:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff800000e8:	66 89 4f 06          	mov    %cx,0x6(%rdi)
ffffffff800000ec:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff800000f0:	89 4f 08             	mov    %ecx,0x8(%rdi)
ffffffff800000f3:	c7 47 0c 00 00 00 00 	movl   $0x0,0xc(%rdi)
ffffffff800000fa:	48 8d 05 6d 01 00 00 	lea    0x16d(%rip),%rax        # ffffffff8000026e <isr14>
ffffffff80000101:	48 8d 3d 88 d0 00 00 	lea    0xd088(%rip),%rdi        # ffffffff8000d190 <idt_table>
ffffffff80000108:	48 81 c7 e0 00 00 00 	add    $0xe0,%rdi
ffffffff8000010f:	48 89 c1             	mov    %rax,%rcx
ffffffff80000112:	66 89 0f             	mov    %cx,(%rdi)
ffffffff80000115:	66 c7 47 02 08 00    	movw   $0x8,0x2(%rdi)
ffffffff8000011b:	66 c7 47 04 00 8e    	movw   $0x8e00,0x4(%rdi)
ffffffff80000121:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff80000125:	66 89 4f 06          	mov    %cx,0x6(%rdi)
ffffffff80000129:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff8000012d:	89 4f 08             	mov    %ecx,0x8(%rdi)
ffffffff80000130:	c7 47 0c 00 00 00 00 	movl   $0x0,0xc(%rdi)
ffffffff80000137:	48 8d 05 c2 01 00 00 	lea    0x1c2(%rip),%rax        # ffffffff80000300 <isr253>
ffffffff8000013e:	48 8d 3d 4b d0 00 00 	lea    0xd04b(%rip),%rdi        # ffffffff8000d190 <idt_table>
ffffffff80000145:	48 81 c7 d0 0f 00 00 	add    $0xfd0,%rdi
ffffffff8000014c:	48 89 c1             	mov    %rax,%rcx
ffffffff8000014f:	66 89 0f             	mov    %cx,(%rdi)
ffffffff80000152:	66 c7 47 02 08 00    	movw   $0x8,0x2(%rdi)
ffffffff80000158:	66 c7 47 04 00 8e    	movw   $0x8e00,0x4(%rdi)
ffffffff8000015e:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff80000162:	66 89 4f 06          	mov    %cx,0x6(%rdi)
ffffffff80000166:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff8000016a:	89 4f 08             	mov    %ecx,0x8(%rdi)
ffffffff8000016d:	c7 47 0c 00 00 00 00 	movl   $0x0,0xc(%rdi)
ffffffff80000174:	48 8d 05 d5 01 00 00 	lea    0x1d5(%rip),%rax        # ffffffff80000350 <isr13>
ffffffff8000017b:	48 8d 3d 0e d0 00 00 	lea    0xd00e(%rip),%rdi        # ffffffff8000d190 <idt_table>
ffffffff80000182:	48 81 c7 d0 00 00 00 	add    $0xd0,%rdi
ffffffff80000189:	48 89 c1             	mov    %rax,%rcx
ffffffff8000018c:	66 89 0f             	mov    %cx,(%rdi)
ffffffff8000018f:	66 c7 47 02 08 00    	movw   $0x8,0x2(%rdi)
ffffffff80000195:	66 c7 47 04 00 8e    	movw   $0x8e00,0x4(%rdi)
ffffffff8000019b:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff8000019f:	66 89 4f 06          	mov    %cx,0x6(%rdi)
ffffffff800001a3:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff800001a7:	89 4f 08             	mov    %ecx,0x8(%rdi)
ffffffff800001aa:	c7 47 0c 00 00 00 00 	movl   $0x0,0xc(%rdi)
ffffffff800001b1:	48 8d 05 b8 01 00 00 	lea    0x1b8(%rip),%rax        # ffffffff80000370 <isr32>
ffffffff800001b8:	48 8d 3d d1 cf 00 00 	lea    0xcfd1(%rip),%rdi        # ffffffff8000d190 <idt_table>
ffffffff800001bf:	48 81 c7 00 02 00 00 	add    $0x200,%rdi
ffffffff800001c6:	48 89 c1             	mov    %rax,%rcx
ffffffff800001c9:	66 89 0f             	mov    %cx,(%rdi)
ffffffff800001cc:	66 c7 47 02 08 00    	movw   $0x8,0x2(%rdi)
ffffffff800001d2:	66 c7 47 04 00 8e    	movw   $0x8e00,0x4(%rdi)
ffffffff800001d8:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff800001dc:	66 89 4f 06          	mov    %cx,0x6(%rdi)
ffffffff800001e0:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff800001e4:	89 4f 08             	mov    %ecx,0x8(%rdi)
ffffffff800001e7:	c7 47 0c 00 00 00 00 	movl   $0x0,0xc(%rdi)
ffffffff800001ee:	48 8d 05 7b 01 00 00 	lea    0x17b(%rip),%rax        # ffffffff80000370 <isr32>
ffffffff800001f5:	48 8d 3d 94 cf 00 00 	lea    0xcf94(%rip),%rdi        # ffffffff8000d190 <idt_table>
ffffffff800001fc:	48 81 c7 00 02 00 00 	add    $0x200,%rdi
ffffffff80000203:	48 89 c1             	mov    %rax,%rcx
ffffffff80000206:	66 89 0f             	mov    %cx,(%rdi)
ffffffff80000209:	66 c7 47 02 08 00    	movw   $0x8,0x2(%rdi)
ffffffff8000020f:	66 c7 47 04 00 8e    	movw   $0x8e00,0x4(%rdi)
ffffffff80000215:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff80000219:	66 89 4f 06          	mov    %cx,0x6(%rdi)
ffffffff8000021d:	48 c1 e9 10          	shr    $0x10,%rcx
ffffffff80000221:	89 4f 08             	mov    %ecx,0x8(%rdi)
ffffffff80000224:	c7 47 0c 00 00 00 00 	movl   $0x0,0xc(%rdi)
ffffffff8000022b:	0f 01 1d 1e ce 00 00 	lidt   0xce1e(%rip)        # ffffffff8000d050 <idt_descriptor>
ffffffff80000232:	c3                   	ret

ffffffff80000233 <isr3>:
ffffffff80000233:	66 ba f8 03          	mov    $0x3f8,%dx
ffffffff80000237:	b0 43                	mov    $0x43,%al
ffffffff80000239:	ee                   	out    %al,(%dx)
ffffffff8000023a:	b0 41                	mov    $0x41,%al
ffffffff8000023c:	ee                   	out    %al,(%dx)
ffffffff8000023d:	b0 45                	mov    $0x45,%al
ffffffff8000023f:	ee                   	out    %al,(%dx)
ffffffff80000240:	b0 4c                	mov    $0x4c,%al
ffffffff80000242:	ee                   	out    %al,(%dx)
ffffffff80000243:	b0 55                	mov    $0x55,%al
ffffffff80000245:	ee                   	out    %al,(%dx)
ffffffff80000246:	b0 4d                	mov    $0x4d,%al
ffffffff80000248:	ee                   	out    %al,(%dx)
ffffffff80000249:	b0 20                	mov    $0x20,%al
ffffffff8000024b:	ee                   	out    %al,(%dx)
ffffffff8000024c:	b0 45                	mov    $0x45,%al
ffffffff8000024e:	ee                   	out    %al,(%dx)
ffffffff8000024f:	b0 58                	mov    $0x58,%al
ffffffff80000251:	ee                   	out    %al,(%dx)
ffffffff80000252:	b0 43                	mov    $0x43,%al
ffffffff80000254:	ee                   	out    %al,(%dx)
ffffffff80000255:	b0 45                	mov    $0x45,%al
ffffffff80000257:	ee                   	out    %al,(%dx)
ffffffff80000258:	b0 50                	mov    $0x50,%al
ffffffff8000025a:	ee                   	out    %al,(%dx)
ffffffff8000025b:	b0 54                	mov    $0x54,%al
ffffffff8000025d:	ee                   	out    %al,(%dx)
ffffffff8000025e:	b0 49                	mov    $0x49,%al
ffffffff80000260:	ee                   	out    %al,(%dx)
ffffffff80000261:	b0 4f                	mov    $0x4f,%al
ffffffff80000263:	ee                   	out    %al,(%dx)
ffffffff80000264:	b0 4e                	mov    $0x4e,%al
ffffffff80000266:	ee                   	out    %al,(%dx)
ffffffff80000267:	b0 0a                	mov    $0xa,%al
ffffffff80000269:	ee                   	out    %al,(%dx)

ffffffff8000026a <.hlt_loop>:
ffffffff8000026a:	fa                   	cli
ffffffff8000026b:	f4                   	hlt
ffffffff8000026c:	eb fc                	jmp    ffffffff8000026a <.hlt_loop>

ffffffff8000026e <isr14>:
ffffffff8000026e:	48 f7 44 24 10 03 00 	testq  $0x3,0x10(%rsp)
ffffffff80000275:	00 00 
ffffffff80000277:	74 03                	je     ffffffff8000027c <.pf_from_kernel>
ffffffff80000279:	0f 01 f8             	swapgs

ffffffff8000027c <.pf_from_kernel>:
ffffffff8000027c:	50                   	push   %rax
ffffffff8000027d:	51                   	push   %rcx
ffffffff8000027e:	52                   	push   %rdx
ffffffff8000027f:	53                   	push   %rbx
ffffffff80000280:	55                   	push   %rbp
ffffffff80000281:	56                   	push   %rsi
ffffffff80000282:	57                   	push   %rdi
ffffffff80000283:	41 50                	push   %r8
ffffffff80000285:	41 51                	push   %r9
ffffffff80000287:	41 52                	push   %r10
ffffffff80000289:	41 53                	push   %r11
ffffffff8000028b:	41 54                	push   %r12
ffffffff8000028d:	41 55                	push   %r13
ffffffff8000028f:	41 56                	push   %r14
ffffffff80000291:	41 57                	push   %r15
ffffffff80000293:	0f 20 d7             	mov    %cr2,%rdi
ffffffff80000296:	48 8b 74 24 78       	mov    0x78(%rsp),%rsi
ffffffff8000029b:	48 89 e0             	mov    %rsp,%rax
ffffffff8000029e:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
ffffffff800002a2:	48 83 ec 08          	sub    $0x8,%rsp
ffffffff800002a6:	50                   	push   %rax
ffffffff800002a7:	e8 04 91 00 00       	call   ffffffff800093b0 <page_fault_handler>
ffffffff800002ac:	5c                   	pop    %rsp
ffffffff800002ad:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800002b1:	74 1e                	je     ffffffff800002d1 <.pf_success>
ffffffff800002b3:	65 4c 8b 04 25 38 00 	mov    %gs:0x38,%r8
ffffffff800002ba:	00 00 
ffffffff800002bc:	49 83 f8 00          	cmp    $0x0,%r8
ffffffff800002c0:	74 3a                	je     ffffffff800002fc <.pf_panic>
ffffffff800002c2:	4c 89 84 24 80 00 00 	mov    %r8,0x80(%rsp)
ffffffff800002c9:	00 
ffffffff800002ca:	48 89 44 24 70       	mov    %rax,0x70(%rsp)
ffffffff800002cf:	eb 00                	jmp    ffffffff800002d1 <.pf_success>

ffffffff800002d1 <.pf_success>:
ffffffff800002d1:	41 5f                	pop    %r15
ffffffff800002d3:	41 5e                	pop    %r14
ffffffff800002d5:	41 5d                	pop    %r13
ffffffff800002d7:	41 5c                	pop    %r12
ffffffff800002d9:	41 5b                	pop    %r11
ffffffff800002db:	41 5a                	pop    %r10
ffffffff800002dd:	41 59                	pop    %r9
ffffffff800002df:	41 58                	pop    %r8
ffffffff800002e1:	5f                   	pop    %rdi
ffffffff800002e2:	5e                   	pop    %rsi
ffffffff800002e3:	5d                   	pop    %rbp
ffffffff800002e4:	5b                   	pop    %rbx
ffffffff800002e5:	5a                   	pop    %rdx
ffffffff800002e6:	59                   	pop    %rcx
ffffffff800002e7:	58                   	pop    %rax
ffffffff800002e8:	48 83 c4 08          	add    $0x8,%rsp
ffffffff800002ec:	48 f7 44 24 08 03 00 	testq  $0x3,0x8(%rsp)
ffffffff800002f3:	00 00 
ffffffff800002f5:	74 03                	je     ffffffff800002fa <.pf_iret>
ffffffff800002f7:	0f 01 f8             	swapgs

ffffffff800002fa <.pf_iret>:
ffffffff800002fa:	48 cf                	iretq

ffffffff800002fc <.pf_panic>:
ffffffff800002fc:	fa                   	cli
ffffffff800002fd:	f4                   	hlt
ffffffff800002fe:	eb fc                	jmp    ffffffff800002fc <.pf_panic>

ffffffff80000300 <isr253>:
ffffffff80000300:	48 f7 44 24 08 03 00 	testq  $0x3,0x8(%rsp)
ffffffff80000307:	00 00 
ffffffff80000309:	74 03                	je     ffffffff8000030e <.tlb_from_kernel>
ffffffff8000030b:	0f 01 f8             	swapgs

ffffffff8000030e <.tlb_from_kernel>:
ffffffff8000030e:	50                   	push   %rax
ffffffff8000030f:	51                   	push   %rcx
ffffffff80000310:	52                   	push   %rdx
ffffffff80000311:	56                   	push   %rsi
ffffffff80000312:	57                   	push   %rdi
ffffffff80000313:	41 50                	push   %r8
ffffffff80000315:	41 51                	push   %r9
ffffffff80000317:	41 52                	push   %r10
ffffffff80000319:	41 53                	push   %r11
ffffffff8000031b:	48 89 e0             	mov    %rsp,%rax
ffffffff8000031e:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
ffffffff80000322:	48 83 ec 08          	sub    $0x8,%rsp
ffffffff80000326:	50                   	push   %rax
ffffffff80000327:	e8 f4 99 00 00       	call   ffffffff80009d20 <tlb_shootdown_handler>
ffffffff8000032c:	5c                   	pop    %rsp
ffffffff8000032d:	41 5b                	pop    %r11
ffffffff8000032f:	41 5a                	pop    %r10
ffffffff80000331:	41 59                	pop    %r9
ffffffff80000333:	41 58                	pop    %r8
ffffffff80000335:	5f                   	pop    %rdi
ffffffff80000336:	5e                   	pop    %rsi
ffffffff80000337:	5a                   	pop    %rdx
ffffffff80000338:	59                   	pop    %rcx
ffffffff80000339:	58                   	pop    %rax
ffffffff8000033a:	48 f7 44 24 08 03 00 	testq  $0x3,0x8(%rsp)
ffffffff80000341:	00 00 
ffffffff80000343:	74 03                	je     ffffffff80000348 <.tlb_iret>
ffffffff80000345:	0f 01 f8             	swapgs

ffffffff80000348 <.tlb_iret>:
ffffffff80000348:	48 cf                	iretq
ffffffff8000034a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

ffffffff80000350 <isr13>:
ffffffff80000350:	66 ba f8 03          	mov    $0x3f8,%dx
ffffffff80000354:	b0 47                	mov    $0x47,%al
ffffffff80000356:	ee                   	out    %al,(%dx)
ffffffff80000357:	b0 50                	mov    $0x50,%al
ffffffff80000359:	ee                   	out    %al,(%dx)
ffffffff8000035a:	b0 46                	mov    $0x46,%al
ffffffff8000035c:	ee                   	out    %al,(%dx)
ffffffff8000035d:	b0 0a                	mov    $0xa,%al
ffffffff8000035f:	ee                   	out    %al,(%dx)
ffffffff80000360:	fa                   	cli
ffffffff80000361:	f4                   	hlt
ffffffff80000362:	eb fc                	jmp    ffffffff80000360 <isr13+0x10>
ffffffff80000364:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff8000036b:	00 00 00 
ffffffff8000036e:	66 90                	xchg   %ax,%ax

ffffffff80000370 <isr32>:
ffffffff80000370:	48 f7 44 24 08 03 00 	testq  $0x3,0x8(%rsp)
ffffffff80000377:	00 00 
ffffffff80000379:	74 03                	je     ffffffff8000037e <.timer_from_kernel>
ffffffff8000037b:	0f 01 f8             	swapgs

ffffffff8000037e <.timer_from_kernel>:
ffffffff8000037e:	50                   	push   %rax
ffffffff8000037f:	51                   	push   %rcx
ffffffff80000380:	52                   	push   %rdx
ffffffff80000381:	53                   	push   %rbx
ffffffff80000382:	55                   	push   %rbp
ffffffff80000383:	56                   	push   %rsi
ffffffff80000384:	57                   	push   %rdi
ffffffff80000385:	41 50                	push   %r8
ffffffff80000387:	41 51                	push   %r9
ffffffff80000389:	41 52                	push   %r10
ffffffff8000038b:	41 53                	push   %r11
ffffffff8000038d:	41 54                	push   %r12
ffffffff8000038f:	41 55                	push   %r13
ffffffff80000391:	41 56                	push   %r14
ffffffff80000393:	41 57                	push   %r15
ffffffff80000395:	48 89 e7             	mov    %rsp,%rdi
ffffffff80000398:	48 89 e0             	mov    %rsp,%rax
ffffffff8000039b:	48 83 e4 f0          	and    $0xfffffffffffffff0,%rsp
ffffffff8000039f:	48 83 ec 08          	sub    $0x8,%rsp
ffffffff800003a3:	50                   	push   %rax
ffffffff800003a4:	e8 67 34 00 00       	call   ffffffff80003810 <timer_interrupt_handler>
ffffffff800003a9:	5c                   	pop    %rsp
ffffffff800003aa:	41 5f                	pop    %r15
ffffffff800003ac:	41 5e                	pop    %r14
ffffffff800003ae:	41 5d                	pop    %r13
ffffffff800003b0:	41 5c                	pop    %r12
ffffffff800003b2:	41 5b                	pop    %r11
ffffffff800003b4:	41 5a                	pop    %r10
ffffffff800003b6:	41 59                	pop    %r9
ffffffff800003b8:	41 58                	pop    %r8
ffffffff800003ba:	5f                   	pop    %rdi
ffffffff800003bb:	5e                   	pop    %rsi
ffffffff800003bc:	5d                   	pop    %rbp
ffffffff800003bd:	5b                   	pop    %rbx
ffffffff800003be:	5a                   	pop    %rdx
ffffffff800003bf:	59                   	pop    %rcx
ffffffff800003c0:	58                   	pop    %rax
ffffffff800003c1:	48 f7 44 24 08 03 00 	testq  $0x3,0x8(%rsp)
ffffffff800003c8:	00 00 
ffffffff800003ca:	74 03                	je     ffffffff800003cf <.timer_iret>
ffffffff800003cc:	0f 01 f8             	swapgs

ffffffff800003cf <.timer_iret>:
ffffffff800003cf:	48 cf                	iretq

ffffffff800003d1 <load_idt>:
ffffffff800003d1:	0f 01 1d 78 cc 00 00 	lidt   0xcc78(%rip)        # ffffffff8000d050 <idt_descriptor>
ffffffff800003d8:	c3                   	ret
ffffffff800003d9:	cc                   	int3
ffffffff800003da:	cc                   	int3
ffffffff800003db:	cc                   	int3

ffffffff800003dc <init_cpu>:
ffffffff800003dc:	b8 01 00 00 00       	mov    $0x1,%eax
ffffffff800003e1:	0f a2                	cpuid
ffffffff800003e3:	48 8d 3d a6 dd 00 00 	lea    0xdda6(%rip),%rdi        # ffffffff8000e190 <cpu_features_ecx>
ffffffff800003ea:	89 0f                	mov    %ecx,(%rdi)
ffffffff800003ec:	48 8d 3d a5 dd 00 00 	lea    0xdda5(%rip),%rdi        # ffffffff8000e198 <cpu_features_edx>
ffffffff800003f3:	89 17                	mov    %edx,(%rdi)
ffffffff800003f5:	0f 20 e0             	mov    %cr4,%rax
ffffffff800003f8:	48 0d 00 06 00 00    	or     $0x600,%rax
ffffffff800003fe:	0f 22 e0             	mov    %rax,%cr4
ffffffff80000401:	0f 20 c0             	mov    %cr0,%rax
ffffffff80000404:	48 83 c8 02          	or     $0x2,%rax
ffffffff80000408:	48 83 e0 f3          	and    $0xfffffffffffffff3,%rax
ffffffff8000040c:	0f 22 c0             	mov    %rax,%cr0
ffffffff8000040f:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff80000414:	31 c0                	xor    %eax,%eax
ffffffff80000416:	31 d2                	xor    %edx,%edx
ffffffff80000418:	0f 30                	wrmsr
ffffffff8000041a:	b9 02 01 00 c0       	mov    $0xc0000102,%ecx
ffffffff8000041f:	0f 30                	wrmsr
ffffffff80000421:	b9 00 01 00 c0       	mov    $0xc0000100,%ecx
ffffffff80000426:	0f 30                	wrmsr
ffffffff80000428:	c3                   	ret
ffffffff80000429:	cc                   	int3
ffffffff8000042a:	cc                   	int3
ffffffff8000042b:	cc                   	int3
ffffffff8000042c:	cc                   	int3
ffffffff8000042d:	cc                   	int3
ffffffff8000042e:	cc                   	int3
ffffffff8000042f:	cc                   	int3

ffffffff80000430 <print_serial>:
ffffffff80000430:	55                   	push   %rbp
ffffffff80000431:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000434:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80000438:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000043c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000440:	80 38 00             	cmpb   $0x0,(%rax)
ffffffff80000443:	74 1e                	je     ffffffff80000463 <print_serial+0x33>
ffffffff80000445:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000449:	48 89 c1             	mov    %rax,%rcx
ffffffff8000044c:	48 83 c1 01          	add    $0x1,%rcx
ffffffff80000450:	48 89 4d f8          	mov    %rcx,-0x8(%rbp)
ffffffff80000454:	bf f8 03 00 00       	mov    $0x3f8,%edi
ffffffff80000459:	0f b6 30             	movzbl (%rax),%esi
ffffffff8000045c:	e8 0f 00 00 00       	call   ffffffff80000470 <outb>
ffffffff80000461:	eb d9                	jmp    ffffffff8000043c <print_serial+0xc>
ffffffff80000463:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80000467:	5d                   	pop    %rbp
ffffffff80000468:	c3                   	ret
ffffffff80000469:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80000470 <outb>:
ffffffff80000470:	55                   	push   %rbp
ffffffff80000471:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000474:	48 83 ec 04          	sub    $0x4,%rsp
ffffffff80000478:	40 88 f0             	mov    %sil,%al
ffffffff8000047b:	66 89 f9             	mov    %di,%cx
ffffffff8000047e:	66 89 4d fe          	mov    %cx,-0x2(%rbp)
ffffffff80000482:	88 45 fd             	mov    %al,-0x3(%rbp)
ffffffff80000485:	8a 45 fd             	mov    -0x3(%rbp),%al
ffffffff80000488:	66 8b 55 fe          	mov    -0x2(%rbp),%dx
ffffffff8000048c:	ee                   	out    %al,(%dx)
ffffffff8000048d:	48 83 c4 04          	add    $0x4,%rsp
ffffffff80000491:	5d                   	pop    %rbp
ffffffff80000492:	c3                   	ret
ffffffff80000493:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000049a:	84 00 00 00 00 00 

ffffffff800004a0 <early_alloc_pages>:
ffffffff800004a0:	55                   	push   %rbp
ffffffff800004a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800004a4:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff800004a8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800004ac:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800004b0:	48 c1 e0 0c          	shl    $0xc,%rax
ffffffff800004b4:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800004b8:	48 8b 04 25 b0 e1 00 	mov    0xffffffff8000e1b0,%rax
ffffffff800004bf:	80 
ffffffff800004c0:	48 03 45 e8          	add    -0x18(%rbp),%rax
ffffffff800004c4:	48 3b 04 25 b8 e1 00 	cmp    0xffffffff8000e1b8,%rax
ffffffff800004cb:	80 
ffffffff800004cc:	0f 86 16 01 00 00    	jbe    ffffffff800005e8 <early_alloc_pages+0x148>
ffffffff800004d2:	48 8b 04 25 b8 d0 00 	mov    0xffffffff8000d0b8,%rax
ffffffff800004d9:	80 
ffffffff800004da:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800004de:	75 1f                	jne    ffffffff800004ff <early_alloc_pages+0x5f>
ffffffff800004e0:	48 bf c5 bc 00 80 ff 	movabs $0xffffffff8000bcc5,%rdi
ffffffff800004e7:	ff ff ff 
ffffffff800004ea:	e8 41 ff ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800004ef:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
ffffffff800004f6:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800004fa:	e9 5b 01 00 00       	jmp    ffffffff8000065a <early_alloc_pages+0x1ba>
ffffffff800004ff:	48 8b 04 25 c0 e1 00 	mov    0xffffffff8000e1c0,%rax
ffffffff80000506:	80 
ffffffff80000507:	48 8b 0c 25 b8 d0 00 	mov    0xffffffff8000d0b8,%rcx
ffffffff8000050e:	80 
ffffffff8000050f:	48 3b 41 08          	cmp    0x8(%rcx),%rax
ffffffff80000513:	72 1f                	jb     ffffffff80000534 <early_alloc_pages+0x94>
ffffffff80000515:	48 bf 2e b8 00 80 ff 	movabs $0xffffffff8000b82e,%rdi
ffffffff8000051c:	ff ff ff 
ffffffff8000051f:	e8 0c ff ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80000524:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
ffffffff8000052b:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000052f:	e9 26 01 00 00       	jmp    ffffffff8000065a <early_alloc_pages+0x1ba>
ffffffff80000534:	48 8b 04 25 b8 d0 00 	mov    0xffffffff8000d0b8,%rax
ffffffff8000053b:	80 
ffffffff8000053c:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80000540:	48 8b 0c 25 c0 e1 00 	mov    0xffffffff8000e1c0,%rcx
ffffffff80000547:	80 
ffffffff80000548:	48 89 ca             	mov    %rcx,%rdx
ffffffff8000054b:	48 83 c2 01          	add    $0x1,%rdx
ffffffff8000054f:	48 89 14 25 c0 e1 00 	mov    %rdx,0xffffffff8000e1c0
ffffffff80000556:	80 
ffffffff80000557:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff8000055b:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000055f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80000563:	48 83 78 10 00       	cmpq   $0x0,0x10(%rax)
ffffffff80000568:	75 79                	jne    ffffffff800005e3 <early_alloc_pages+0x143>
ffffffff8000056a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000056e:	48 8b 00             	mov    (%rax),%rax
ffffffff80000571:	48 89 04 25 b0 e1 00 	mov    %rax,0xffffffff8000e1b0
ffffffff80000578:	80 
ffffffff80000579:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000057d:	48 8b 00             	mov    (%rax),%rax
ffffffff80000580:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80000584:	48 03 41 08          	add    0x8(%rcx),%rax
ffffffff80000588:	48 89 04 25 b8 e1 00 	mov    %rax,0xffffffff8000e1b8
ffffffff8000058f:	80 
ffffffff80000590:	48 8b 04 25 b0 e1 00 	mov    0xffffffff8000e1b0,%rax
ffffffff80000597:	80 
ffffffff80000598:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff8000059e:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800005a2:	74 1c                	je     ffffffff800005c0 <early_alloc_pages+0x120>
ffffffff800005a4:	48 8b 04 25 b0 e1 00 	mov    0xffffffff8000e1b0,%rax
ffffffff800005ab:	80 
ffffffff800005ac:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff800005b2:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
ffffffff800005b8:	48 89 04 25 b0 e1 00 	mov    %rax,0xffffffff8000e1b0
ffffffff800005bf:	80 
ffffffff800005c0:	48 83 3c 25 b0 e1 00 	cmpq   $0x0,0xffffffff8000e1b0
ffffffff800005c7:	80 00 
ffffffff800005c9:	75 16                	jne    ffffffff800005e1 <early_alloc_pages+0x141>
ffffffff800005cb:	48 8b 04 25 b0 e1 00 	mov    0xffffffff8000e1b0,%rax
ffffffff800005d2:	80 
ffffffff800005d3:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff800005d9:	48 89 04 25 b0 e1 00 	mov    %rax,0xffffffff8000e1b0
ffffffff800005e0:	80 
ffffffff800005e1:	eb 00                	jmp    ffffffff800005e3 <early_alloc_pages+0x143>
ffffffff800005e3:	e9 d0 fe ff ff       	jmp    ffffffff800004b8 <early_alloc_pages+0x18>
ffffffff800005e8:	48 8b 04 25 b0 e1 00 	mov    0xffffffff8000e1b0,%rax
ffffffff800005ef:	80 
ffffffff800005f0:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800005f4:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800005f8:	48 03 04 25 b0 e1 00 	add    0xffffffff8000e1b0,%rax
ffffffff800005ff:	80 
ffffffff80000600:	48 89 04 25 b0 e1 00 	mov    %rax,0xffffffff8000e1b0
ffffffff80000607:	80 
ffffffff80000608:	48 8b 04 25 a0 e1 00 	mov    0xffffffff8000e1a0,%rax
ffffffff8000060f:	80 
ffffffff80000610:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff80000614:	48 01 c8             	add    %rcx,%rax
ffffffff80000617:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff8000061b:	48 c7 45 c8 00 00 00 	movq   $0x0,-0x38(%rbp)
ffffffff80000622:	00 
ffffffff80000623:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80000627:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff8000062b:	48 c1 e9 03          	shr    $0x3,%rcx
ffffffff8000062f:	48 39 c8             	cmp    %rcx,%rax
ffffffff80000632:	73 1e                	jae    ffffffff80000652 <early_alloc_pages+0x1b2>
ffffffff80000634:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80000638:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff8000063c:	48 c7 04 c8 00 00 00 	movq   $0x0,(%rax,%rcx,8)
ffffffff80000643:	00 
ffffffff80000644:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80000648:	48 83 c0 01          	add    $0x1,%rax
ffffffff8000064c:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80000650:	eb d1                	jmp    ffffffff80000623 <early_alloc_pages+0x183>
ffffffff80000652:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80000656:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000065a:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000065e:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80000662:	5d                   	pop    %rbp
ffffffff80000663:	c3                   	ret
ffffffff80000664:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000066b:	00 00 00 00 00 

ffffffff80000670 <early_alloc_page>:
ffffffff80000670:	55                   	push   %rbp
ffffffff80000671:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000674:	bf 01 00 00 00       	mov    $0x1,%edi
ffffffff80000679:	e8 22 fe ff ff       	call   ffffffff800004a0 <early_alloc_pages>
ffffffff8000067e:	5d                   	pop    %rbp
ffffffff8000067f:	c3                   	ret

ffffffff80000680 <early_mem_get_alloc_next>:
ffffffff80000680:	55                   	push   %rbp
ffffffff80000681:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000684:	48 8b 04 25 b0 e1 00 	mov    0xffffffff8000e1b0,%rax
ffffffff8000068b:	80 
ffffffff8000068c:	5d                   	pop    %rbp
ffffffff8000068d:	c3                   	ret
ffffffff8000068e:	66 90                	xchg   %ax,%ax

ffffffff80000690 <early_mem_init>:
ffffffff80000690:	55                   	push   %rbp
ffffffff80000691:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000694:	48 83 ec 60          	sub    $0x60,%rsp
ffffffff80000698:	48 83 3c 25 70 d0 00 	cmpq   $0x0,0xffffffff8000d070
ffffffff8000069f:	80 00 
ffffffff800006a1:	74 11                	je     ffffffff800006b4 <early_mem_init+0x24>
ffffffff800006a3:	48 bf 73 b3 00 80 ff 	movabs $0xffffffff8000b373,%rdi
ffffffff800006aa:	ff ff ff 
ffffffff800006ad:	e8 7e fd ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800006b2:	fa                   	cli
ffffffff800006b3:	f4                   	hlt
ffffffff800006b4:	48 8b 04 25 e8 d0 00 	mov    0xffffffff8000d0e8,%rax
ffffffff800006bb:	80 
ffffffff800006bc:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800006c0:	74 16                	je     ffffffff800006d8 <early_mem_init+0x48>
ffffffff800006c2:	48 8b 04 25 e8 d0 00 	mov    0xffffffff8000d0e8,%rax
ffffffff800006c9:	80 
ffffffff800006ca:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff800006ce:	48 89 04 25 a0 e1 00 	mov    %rax,0xffffffff8000e1a0
ffffffff800006d5:	80 
ffffffff800006d6:	eb 11                	jmp    ffffffff800006e9 <early_mem_init+0x59>
ffffffff800006d8:	48 bf 00 b0 00 80 ff 	movabs $0xffffffff8000b000,%rdi
ffffffff800006df:	ff ff ff 
ffffffff800006e2:	e8 49 fd ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800006e7:	fa                   	cli
ffffffff800006e8:	f4                   	hlt
ffffffff800006e9:	e8 82 ff ff ff       	call   ffffffff80000670 <early_alloc_page>
ffffffff800006ee:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800006f2:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
ffffffff800006f9:	48 39 45 f8          	cmp    %rax,-0x8(%rbp)
ffffffff800006fd:	75 11                	jne    ffffffff80000710 <early_mem_init+0x80>
ffffffff800006ff:	48 bf dc b9 00 80 ff 	movabs $0xffffffff8000b9dc,%rdi
ffffffff80000706:	ff ff ff 
ffffffff80000709:	e8 22 fd ff ff       	call   ffffffff80000430 <print_serial>
ffffffff8000070e:	fa                   	cli
ffffffff8000070f:	f4                   	hlt
ffffffff80000710:	48 8b 04 25 a0 e1 00 	mov    0xffffffff8000e1a0,%rax
ffffffff80000717:	80 
ffffffff80000718:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff8000071c:	48 01 c8             	add    %rcx,%rax
ffffffff8000071f:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80000723:	e8 48 ff ff ff       	call   ffffffff80000670 <early_alloc_page>
ffffffff80000728:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000072c:	48 8b 04 25 a0 e1 00 	mov    0xffffffff8000e1a0,%rax
ffffffff80000733:	80 
ffffffff80000734:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80000738:	48 01 c8             	add    %rcx,%rax
ffffffff8000073b:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000073f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
ffffffff80000746:	83 7d dc 04          	cmpl   $0x4,-0x24(%rbp)
ffffffff8000074a:	0f 8d 96 00 00 00    	jge    ffffffff800007e6 <early_mem_init+0x156>
ffffffff80000750:	e8 1b ff ff ff       	call   ffffffff80000670 <early_alloc_page>
ffffffff80000755:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80000759:	48 8b 04 25 a0 e1 00 	mov    0xffffffff8000e1a0,%rax
ffffffff80000760:	80 
ffffffff80000761:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80000765:	48 01 c8             	add    %rcx,%rax
ffffffff80000768:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff8000076c:	c7 45 c4 00 00 00 00 	movl   $0x0,-0x3c(%rbp)
ffffffff80000773:	81 7d c4 00 02 00 00 	cmpl   $0x200,-0x3c(%rbp)
ffffffff8000077a:	7d 48                	jge    ffffffff800007c4 <early_mem_init+0x134>
ffffffff8000077c:	48 63 45 dc          	movslq -0x24(%rbp),%rax
ffffffff80000780:	48 c1 e0 0a          	shl    $0xa,%rax
ffffffff80000784:	48 c1 e0 0a          	shl    $0xa,%rax
ffffffff80000788:	48 c1 e0 0a          	shl    $0xa,%rax
ffffffff8000078c:	48 63 4d c4          	movslq -0x3c(%rbp),%rcx
ffffffff80000790:	48 d1 e1             	shl    $1,%rcx
ffffffff80000793:	48 c1 e1 0a          	shl    $0xa,%rcx
ffffffff80000797:	48 c1 e1 0a          	shl    $0xa,%rcx
ffffffff8000079b:	48 01 c8             	add    %rcx,%rax
ffffffff8000079e:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff800007a2:	48 8b 55 b8          	mov    -0x48(%rbp),%rdx
ffffffff800007a6:	48 81 ca 83 00 00 00 	or     $0x83,%rdx
ffffffff800007ad:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800007b1:	48 63 4d c4          	movslq -0x3c(%rbp),%rcx
ffffffff800007b5:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff800007b9:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffffffff800007bc:	83 c0 01             	add    $0x1,%eax
ffffffff800007bf:	89 45 c4             	mov    %eax,-0x3c(%rbp)
ffffffff800007c2:	eb af                	jmp    ffffffff80000773 <early_mem_init+0xe3>
ffffffff800007c4:	48 8b 55 d0          	mov    -0x30(%rbp),%rdx
ffffffff800007c8:	48 83 ca 03          	or     $0x3,%rdx
ffffffff800007cc:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800007d0:	48 63 4d dc          	movslq -0x24(%rbp),%rcx
ffffffff800007d4:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff800007d8:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800007db:	83 c0 01             	add    $0x1,%eax
ffffffff800007de:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff800007e1:	e9 60 ff ff ff       	jmp    ffffffff80000746 <early_mem_init+0xb6>
ffffffff800007e6:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff800007ea:	48 83 c9 03          	or     $0x3,%rcx
ffffffff800007ee:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800007f2:	48 89 88 00 08 00 00 	mov    %rcx,0x800(%rax)
ffffffff800007f9:	0f 20 d8             	mov    %cr3,%rax
ffffffff800007fc:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80000800:	48 8b 04 25 a0 e1 00 	mov    0xffffffff8000e1a0,%rax
ffffffff80000807:	80 
ffffffff80000808:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff8000080c:	48 81 e1 00 f0 ff ff 	and    $0xfffffffffffff000,%rcx
ffffffff80000813:	48 01 c8             	add    %rcx,%rax
ffffffff80000816:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff8000081a:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000081e:	48 8b 88 f8 0f 00 00 	mov    0xff8(%rax),%rcx
ffffffff80000825:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000829:	48 89 88 f8 0f 00 00 	mov    %rcx,0xff8(%rax)
ffffffff80000830:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000834:	48 89 04 25 a8 e1 00 	mov    %rax,0xffffffff8000e1a8
ffffffff8000083b:	80 
ffffffff8000083c:	48 8b 04 25 a8 e1 00 	mov    0xffffffff8000e1a8,%rax
ffffffff80000843:	80 
ffffffff80000844:	0f 22 d8             	mov    %rax,%cr3
ffffffff80000847:	48 bf bf b7 00 80 ff 	movabs $0xffffffff8000b7bf,%rdi
ffffffff8000084e:	ff ff ff 
ffffffff80000851:	e8 da fb ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80000856:	48 83 c4 60          	add    $0x60,%rsp
ffffffff8000085a:	5d                   	pop    %rbp
ffffffff8000085b:	c3                   	ret
ffffffff8000085c:	cc                   	int3
ffffffff8000085d:	cc                   	int3
ffffffff8000085e:	cc                   	int3
ffffffff8000085f:	cc                   	int3

ffffffff80000860 <acpi_init>:
ffffffff80000860:	55                   	push   %rbp
ffffffff80000861:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000864:	48 81 ec 90 00 00 00 	sub    $0x90,%rsp
ffffffff8000086b:	48 8b 04 25 48 d1 00 	mov    0xffffffff8000d148,%rax
ffffffff80000872:	80 
ffffffff80000873:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80000877:	75 14                	jne    ffffffff8000088d <acpi_init+0x2d>
ffffffff80000879:	48 bf 7f be 00 80 ff 	movabs $0xffffffff8000be7f,%rdi
ffffffff80000880:	ff ff ff 
ffffffff80000883:	e8 28 04 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000888:	e9 0f 04 00 00       	jmp    ffffffff80000c9c <acpi_init+0x43c>
ffffffff8000088d:	48 bf 97 b3 00 80 ff 	movabs $0xffffffff8000b397,%rdi
ffffffff80000894:	ff ff ff 
ffffffff80000897:	e8 14 04 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff8000089c:	48 8b 3c 25 a0 e1 00 	mov    0xffffffff8000e1a0,%rdi
ffffffff800008a3:	80 
ffffffff800008a4:	e8 47 04 00 00       	call   ffffffff80000cf0 <print_hex>
ffffffff800008a9:	48 8b 04 25 48 d1 00 	mov    0xffffffff8000d148,%rax
ffffffff800008b0:	80 
ffffffff800008b1:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff800008b5:	48 03 04 25 a0 e1 00 	add    0xffffffff8000e1a0,%rax
ffffffff800008bc:	80 
ffffffff800008bd:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800008c1:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff800008c6:	75 14                	jne    ffffffff800008dc <acpi_init+0x7c>
ffffffff800008c8:	48 bf 70 ba 00 80 ff 	movabs $0xffffffff8000ba70,%rdi
ffffffff800008cf:	ff ff ff 
ffffffff800008d2:	e8 d9 03 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff800008d7:	e9 c0 03 00 00       	jmp    ffffffff80000c9c <acpi_init+0x43c>
ffffffff800008dc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800008e0:	48 be 49 b5 00 80 ff 	movabs $0xffffffff8000b549,%rsi
ffffffff800008e7:	ff ff ff 
ffffffff800008ea:	ba 08 00 00 00       	mov    $0x8,%edx
ffffffff800008ef:	e8 8c 04 00 00       	call   ffffffff80000d80 <strncmp>
ffffffff800008f4:	83 f8 00             	cmp    $0x0,%eax
ffffffff800008f7:	74 14                	je     ffffffff8000090d <acpi_init+0xad>
ffffffff800008f9:	48 bf 57 bd 00 80 ff 	movabs $0xffffffff8000bd57,%rdi
ffffffff80000900:	ff ff ff 
ffffffff80000903:	e8 a8 03 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000908:	e9 8f 03 00 00       	jmp    ffffffff80000c9c <acpi_init+0x43c>
ffffffff8000090d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000911:	0f b6 48 0f          	movzbl 0xf(%rax),%ecx
ffffffff80000915:	31 c0                	xor    %eax,%eax
ffffffff80000917:	83 f9 02             	cmp    $0x2,%ecx
ffffffff8000091a:	88 85 73 ff ff ff    	mov    %al,-0x8d(%rbp)
ffffffff80000920:	7c 12                	jl     ffffffff80000934 <acpi_init+0xd4>
ffffffff80000922:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000926:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff8000092b:	0f 95 c0             	setne  %al
ffffffff8000092e:	88 85 73 ff ff ff    	mov    %al,-0x8d(%rbp)
ffffffff80000934:	8a 85 73 ff ff ff    	mov    -0x8d(%rbp),%al
ffffffff8000093a:	24 01                	and    $0x1,%al
ffffffff8000093c:	0f b6 c0             	movzbl %al,%eax
ffffffff8000093f:	89 45 e8             	mov    %eax,-0x18(%rbp)
ffffffff80000942:	83 7d e8 00          	cmpl   $0x0,-0x18(%rbp)
ffffffff80000946:	74 37                	je     ffffffff8000097f <acpi_init+0x11f>
ffffffff80000948:	48 bf 91 be 00 80 ff 	movabs $0xffffffff8000be91,%rdi
ffffffff8000094f:	ff ff ff 
ffffffff80000952:	e8 59 03 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000957:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000095b:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff8000095f:	48 03 04 25 a0 e1 00 	add    0xffffffff8000e1a0,%rax
ffffffff80000966:	80 
ffffffff80000967:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff8000096b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000096f:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff80000972:	48 83 e8 24          	sub    $0x24,%rax
ffffffff80000976:	48 c1 e8 03          	shr    $0x3,%rax
ffffffff8000097a:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff8000097d:	eb 34                	jmp    ffffffff800009b3 <acpi_init+0x153>
ffffffff8000097f:	48 bf dd bb 00 80 ff 	movabs $0xffffffff8000bbdd,%rdi
ffffffff80000986:	ff ff ff 
ffffffff80000989:	e8 22 03 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff8000098e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000992:	8b 40 10             	mov    0x10(%rax),%eax
ffffffff80000995:	48 03 04 25 a0 e1 00 	add    0xffffffff8000e1a0,%rax
ffffffff8000099c:	80 
ffffffff8000099d:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800009a1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800009a5:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff800009a8:	48 83 e8 24          	sub    $0x24,%rax
ffffffff800009ac:	48 c1 e8 02          	shr    $0x2,%rax
ffffffff800009b0:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff800009b3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%rbp)
ffffffff800009ba:	8b 45 e4             	mov    -0x1c(%rbp),%eax
ffffffff800009bd:	3b 45 ec             	cmp    -0x14(%rbp),%eax
ffffffff800009c0:	0f 8d c7 02 00 00    	jge    ffffffff80000c8d <acpi_init+0x42d>
ffffffff800009c6:	83 7d e8 00          	cmpl   $0x0,-0x18(%rbp)
ffffffff800009ca:	74 26                	je     ffffffff800009f2 <acpi_init+0x192>
ffffffff800009cc:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800009d0:	48 83 c0 24          	add    $0x24,%rax
ffffffff800009d4:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800009d8:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff800009dc:	48 63 4d e4          	movslq -0x1c(%rbp),%rcx
ffffffff800009e0:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800009e4:	48 03 04 25 a0 e1 00 	add    0xffffffff8000e1a0,%rax
ffffffff800009eb:	80 
ffffffff800009ec:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800009f0:	eb 23                	jmp    ffffffff80000a15 <acpi_init+0x1b5>
ffffffff800009f2:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800009f6:	48 83 c0 24          	add    $0x24,%rax
ffffffff800009fa:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff800009fe:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80000a02:	48 63 4d e4          	movslq -0x1c(%rbp),%rcx
ffffffff80000a06:	8b 04 88             	mov    (%rax,%rcx,4),%eax
ffffffff80000a09:	48 03 04 25 a0 e1 00 	add    0xffffffff8000e1a0,%rax
ffffffff80000a10:	80 
ffffffff80000a11:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80000a15:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80000a19:	48 be 2c b9 00 80 ff 	movabs $0xffffffff8000b92c,%rsi
ffffffff80000a20:	ff ff ff 
ffffffff80000a23:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff80000a28:	e8 53 03 00 00       	call   ffffffff80000d80 <strncmp>
ffffffff80000a2d:	83 f8 00             	cmp    $0x0,%eax
ffffffff80000a30:	0f 85 0e 01 00 00    	jne    ffffffff80000b44 <acpi_init+0x2e4>
ffffffff80000a36:	48 bf 6f bd 00 80 ff 	movabs $0xffffffff8000bd6f,%rdi
ffffffff80000a3d:	ff ff ff 
ffffffff80000a40:	e8 6b 02 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000a45:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80000a49:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80000a4d:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80000a51:	8b 40 24             	mov    0x24(%rax),%eax
ffffffff80000a54:	48 89 04 25 c8 e1 00 	mov    %rax,0xffffffff8000e1c8
ffffffff80000a5b:	80 
ffffffff80000a5c:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80000a60:	48 83 c0 2c          	add    $0x2c,%rax
ffffffff80000a64:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80000a68:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80000a6c:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
ffffffff80000a70:	8b 49 04             	mov    0x4(%rcx),%ecx
ffffffff80000a73:	48 01 c8             	add    %rcx,%rax
ffffffff80000a76:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80000a7a:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80000a7e:	48 3b 45 b0          	cmp    -0x50(%rbp),%rax
ffffffff80000a82:	0f 83 b7 00 00 00    	jae    ffffffff80000b3f <acpi_init+0x2df>
ffffffff80000a88:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80000a8c:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff80000a90:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80000a94:	0f b6 00             	movzbl (%rax),%eax
ffffffff80000a97:	83 f8 00             	cmp    $0x0,%eax
ffffffff80000a9a:	75 37                	jne    ffffffff80000ad3 <acpi_init+0x273>
ffffffff80000a9c:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80000aa0:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff80000aa4:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80000aa8:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff80000aab:	83 e0 01             	and    $0x1,%eax
ffffffff80000aae:	83 f8 00             	cmp    $0x0,%eax
ffffffff80000ab1:	74 1e                	je     ffffffff80000ad1 <acpi_init+0x271>
ffffffff80000ab3:	48 bf 8c bf 00 80 ff 	movabs $0xffffffff8000bf8c,%rdi
ffffffff80000aba:	ff ff ff 
ffffffff80000abd:	e8 ee 01 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000ac2:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80000ac6:	0f b6 40 03          	movzbl 0x3(%rax),%eax
ffffffff80000aca:	89 c7                	mov    %eax,%edi
ffffffff80000acc:	e8 1f 02 00 00       	call   ffffffff80000cf0 <print_hex>
ffffffff80000ad1:	eb 51                	jmp    ffffffff80000b24 <acpi_init+0x2c4>
ffffffff80000ad3:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80000ad7:	0f b6 00             	movzbl (%rax),%eax
ffffffff80000ada:	83 f8 01             	cmp    $0x1,%eax
ffffffff80000add:	75 43                	jne    ffffffff80000b22 <acpi_init+0x2c2>
ffffffff80000adf:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80000ae3:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff80000ae7:	48 bf 09 b0 00 80 ff 	movabs $0xffffffff8000b009,%rdi
ffffffff80000aee:	ff ff ff 
ffffffff80000af1:	e8 ba 01 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000af6:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80000afa:	0f b6 40 02          	movzbl 0x2(%rax),%eax
ffffffff80000afe:	89 c7                	mov    %eax,%edi
ffffffff80000b00:	e8 eb 01 00 00       	call   ffffffff80000cf0 <print_hex>
ffffffff80000b05:	48 bf 90 b1 00 80 ff 	movabs $0xffffffff8000b190,%rdi
ffffffff80000b0c:	ff ff ff 
ffffffff80000b0f:	e8 9c 01 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000b14:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80000b18:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff80000b1b:	89 c7                	mov    %eax,%edi
ffffffff80000b1d:	e8 ce 01 00 00       	call   ffffffff80000cf0 <print_hex>
ffffffff80000b22:	eb 00                	jmp    ffffffff80000b24 <acpi_init+0x2c4>
ffffffff80000b24:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80000b28:	0f b6 48 01          	movzbl 0x1(%rax),%ecx
ffffffff80000b2c:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80000b30:	48 63 c9             	movslq %ecx,%rcx
ffffffff80000b33:	48 01 c8             	add    %rcx,%rax
ffffffff80000b36:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80000b3a:	e9 3b ff ff ff       	jmp    ffffffff80000a7a <acpi_init+0x21a>
ffffffff80000b3f:	e9 39 01 00 00       	jmp    ffffffff80000c7d <acpi_init+0x41d>
ffffffff80000b44:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80000b48:	48 be e9 bb 00 80 ff 	movabs $0xffffffff8000bbe9,%rsi
ffffffff80000b4f:	ff ff ff 
ffffffff80000b52:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff80000b57:	e8 24 02 00 00       	call   ffffffff80000d80 <strncmp>
ffffffff80000b5c:	83 f8 00             	cmp    $0x0,%eax
ffffffff80000b5f:	75 38                	jne    ffffffff80000b99 <acpi_init+0x339>
ffffffff80000b61:	48 bf a5 b3 00 80 ff 	movabs $0xffffffff8000b3a5,%rdi
ffffffff80000b68:	ff ff ff 
ffffffff80000b6b:	e8 40 01 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000b70:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80000b74:	48 89 45 90          	mov    %rax,-0x70(%rbp)
ffffffff80000b78:	48 bf 84 b2 00 80 ff 	movabs $0xffffffff8000b284,%rdi
ffffffff80000b7f:	ff ff ff 
ffffffff80000b82:	e8 29 01 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000b87:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff80000b8b:	48 8b 78 2c          	mov    0x2c(%rax),%rdi
ffffffff80000b8f:	e8 5c 01 00 00       	call   ffffffff80000cf0 <print_hex>
ffffffff80000b94:	e9 e2 00 00 00       	jmp    ffffffff80000c7b <acpi_init+0x41b>
ffffffff80000b99:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80000b9d:	48 be 4e b2 00 80 ff 	movabs $0xffffffff8000b24e,%rsi
ffffffff80000ba4:	ff ff ff 
ffffffff80000ba7:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff80000bac:	e8 cf 01 00 00       	call   ffffffff80000d80 <strncmp>
ffffffff80000bb1:	83 f8 00             	cmp    $0x0,%eax
ffffffff80000bb4:	75 14                	jne    ffffffff80000bca <acpi_init+0x36a>
ffffffff80000bb6:	48 bf 04 b6 00 80 ff 	movabs $0xffffffff8000b604,%rdi
ffffffff80000bbd:	ff ff ff 
ffffffff80000bc0:	e8 eb 00 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000bc5:	e9 af 00 00 00       	jmp    ffffffff80000c79 <acpi_init+0x419>
ffffffff80000bca:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80000bce:	48 be d9 bc 00 80 ff 	movabs $0xffffffff8000bcd9,%rsi
ffffffff80000bd5:	ff ff ff 
ffffffff80000bd8:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff80000bdd:	e8 9e 01 00 00       	call   ffffffff80000d80 <strncmp>
ffffffff80000be2:	83 f8 00             	cmp    $0x0,%eax
ffffffff80000be5:	0f 85 8c 00 00 00    	jne    ffffffff80000c77 <acpi_init+0x417>
ffffffff80000beb:	48 bf 12 b7 00 80 ff 	movabs $0xffffffff8000b712,%rdi
ffffffff80000bf2:	ff ff ff 
ffffffff80000bf5:	e8 b6 00 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000bfa:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80000bfe:	48 89 45 88          	mov    %rax,-0x78(%rbp)
ffffffff80000c02:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff80000c06:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff80000c09:	48 83 e8 2c          	sub    $0x2c,%rax
ffffffff80000c0d:	48 c1 e8 04          	shr    $0x4,%rax
ffffffff80000c11:	89 45 84             	mov    %eax,-0x7c(%rbp)
ffffffff80000c14:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff80000c18:	48 83 c0 2c          	add    $0x2c,%rax
ffffffff80000c1c:	48 89 85 78 ff ff ff 	mov    %rax,-0x88(%rbp)
ffffffff80000c23:	c7 85 74 ff ff ff 00 	movl   $0x0,-0x8c(%rbp)
ffffffff80000c2a:	00 00 00 
ffffffff80000c2d:	8b 85 74 ff ff ff    	mov    -0x8c(%rbp),%eax
ffffffff80000c33:	3b 45 84             	cmp    -0x7c(%rbp),%eax
ffffffff80000c36:	7d 3d                	jge    ffffffff80000c75 <acpi_init+0x415>
ffffffff80000c38:	48 bf 44 b8 00 80 ff 	movabs $0xffffffff8000b844,%rdi
ffffffff80000c3f:	ff ff ff 
ffffffff80000c42:	e8 69 00 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000c47:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80000c4e:	48 63 8d 74 ff ff ff 	movslq -0x8c(%rbp),%rcx
ffffffff80000c55:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80000c59:	48 01 c8             	add    %rcx,%rax
ffffffff80000c5c:	48 8b 38             	mov    (%rax),%rdi
ffffffff80000c5f:	e8 8c 00 00 00       	call   ffffffff80000cf0 <print_hex>
ffffffff80000c64:	8b 85 74 ff ff ff    	mov    -0x8c(%rbp),%eax
ffffffff80000c6a:	83 c0 01             	add    $0x1,%eax
ffffffff80000c6d:	89 85 74 ff ff ff    	mov    %eax,-0x8c(%rbp)
ffffffff80000c73:	eb b8                	jmp    ffffffff80000c2d <acpi_init+0x3cd>
ffffffff80000c75:	eb 00                	jmp    ffffffff80000c77 <acpi_init+0x417>
ffffffff80000c77:	eb 00                	jmp    ffffffff80000c79 <acpi_init+0x419>
ffffffff80000c79:	eb 00                	jmp    ffffffff80000c7b <acpi_init+0x41b>
ffffffff80000c7b:	eb 00                	jmp    ffffffff80000c7d <acpi_init+0x41d>
ffffffff80000c7d:	eb 00                	jmp    ffffffff80000c7f <acpi_init+0x41f>
ffffffff80000c7f:	8b 45 e4             	mov    -0x1c(%rbp),%eax
ffffffff80000c82:	83 c0 01             	add    $0x1,%eax
ffffffff80000c85:	89 45 e4             	mov    %eax,-0x1c(%rbp)
ffffffff80000c88:	e9 2d fd ff ff       	jmp    ffffffff800009ba <acpi_init+0x15a>
ffffffff80000c8d:	48 bf 55 b7 00 80 ff 	movabs $0xffffffff8000b755,%rdi
ffffffff80000c94:	ff ff ff 
ffffffff80000c97:	e8 14 00 00 00       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000c9c:	48 81 c4 90 00 00 00 	add    $0x90,%rsp
ffffffff80000ca3:	5d                   	pop    %rbp
ffffffff80000ca4:	c3                   	ret
ffffffff80000ca5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80000cac:	00 00 00 00 

ffffffff80000cb0 <print_acpi>:
ffffffff80000cb0:	55                   	push   %rbp
ffffffff80000cb1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000cb4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80000cb8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80000cbc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000cc0:	80 38 00             	cmpb   $0x0,(%rax)
ffffffff80000cc3:	74 1e                	je     ffffffff80000ce3 <print_acpi+0x33>
ffffffff80000cc5:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000cc9:	48 89 c1             	mov    %rax,%rcx
ffffffff80000ccc:	48 83 c1 01          	add    $0x1,%rcx
ffffffff80000cd0:	48 89 4d f8          	mov    %rcx,-0x8(%rbp)
ffffffff80000cd4:	bf f8 03 00 00       	mov    $0x3f8,%edi
ffffffff80000cd9:	0f b6 30             	movzbl (%rax),%esi
ffffffff80000cdc:	e8 4f 01 00 00       	call   ffffffff80000e30 <outb_acpi>
ffffffff80000ce1:	eb d9                	jmp    ffffffff80000cbc <print_acpi+0xc>
ffffffff80000ce3:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80000ce7:	5d                   	pop    %rbp
ffffffff80000ce8:	c3                   	ret
ffffffff80000ce9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80000cf0 <print_hex>:
ffffffff80000cf0:	55                   	push   %rbp
ffffffff80000cf1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000cf4:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80000cf8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80000cfc:	48 b8 a0 b1 00 80 ff 	movabs $0xffffffff8000b1a0,%rax
ffffffff80000d03:	ff ff ff 
ffffffff80000d06:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80000d0a:	c6 45 e0 00          	movb   $0x0,-0x20(%rbp)
ffffffff80000d0e:	c7 45 cc 0f 00 00 00 	movl   $0xf,-0x34(%rbp)
ffffffff80000d15:	83 7d cc 00          	cmpl   $0x0,-0x34(%rbp)
ffffffff80000d19:	7c 2e                	jl     ffffffff80000d49 <print_hex+0x59>
ffffffff80000d1b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000d1f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80000d23:	48 83 e1 0f          	and    $0xf,%rcx
ffffffff80000d27:	8a 0c 08             	mov    (%rax,%rcx,1),%cl
ffffffff80000d2a:	48 63 45 cc          	movslq -0x34(%rbp),%rax
ffffffff80000d2e:	88 4c 05 d0          	mov    %cl,-0x30(%rbp,%rax,1)
ffffffff80000d32:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000d36:	48 c1 e8 04          	shr    $0x4,%rax
ffffffff80000d3a:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80000d3e:	8b 45 cc             	mov    -0x34(%rbp),%eax
ffffffff80000d41:	83 c0 ff             	add    $0xffffffff,%eax
ffffffff80000d44:	89 45 cc             	mov    %eax,-0x34(%rbp)
ffffffff80000d47:	eb cc                	jmp    ffffffff80000d15 <print_hex+0x25>
ffffffff80000d49:	48 bf 1e b7 00 80 ff 	movabs $0xffffffff8000b71e,%rdi
ffffffff80000d50:	ff ff ff 
ffffffff80000d53:	e8 58 ff ff ff       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000d58:	48 8d 7d d0          	lea    -0x30(%rbp),%rdi
ffffffff80000d5c:	e8 4f ff ff ff       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000d61:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff80000d68:	ff ff ff 
ffffffff80000d6b:	e8 40 ff ff ff       	call   ffffffff80000cb0 <print_acpi>
ffffffff80000d70:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80000d74:	5d                   	pop    %rbp
ffffffff80000d75:	c3                   	ret
ffffffff80000d76:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80000d7d:	00 00 00 

ffffffff80000d80 <strncmp>:
ffffffff80000d80:	55                   	push   %rbp
ffffffff80000d81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000d84:	48 83 ec 28          	sub    $0x28,%rsp
ffffffff80000d88:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80000d8c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80000d90:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff80000d94:	31 c0                	xor    %eax,%eax
ffffffff80000d96:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80000d9b:	88 45 df             	mov    %al,-0x21(%rbp)
ffffffff80000d9e:	74 27                	je     ffffffff80000dc7 <strncmp+0x47>
ffffffff80000da0:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000da4:	0f be 08             	movsbl (%rax),%ecx
ffffffff80000da7:	31 c0                	xor    %eax,%eax
ffffffff80000da9:	83 f9 00             	cmp    $0x0,%ecx
ffffffff80000dac:	88 45 df             	mov    %al,-0x21(%rbp)
ffffffff80000daf:	74 16                	je     ffffffff80000dc7 <strncmp+0x47>
ffffffff80000db1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000db5:	0f be 00             	movsbl (%rax),%eax
ffffffff80000db8:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80000dbc:	0f be 09             	movsbl (%rcx),%ecx
ffffffff80000dbf:	39 c8                	cmp    %ecx,%eax
ffffffff80000dc1:	0f 94 c0             	sete   %al
ffffffff80000dc4:	88 45 df             	mov    %al,-0x21(%rbp)
ffffffff80000dc7:	8a 45 df             	mov    -0x21(%rbp),%al
ffffffff80000dca:	a8 01                	test   $0x1,%al
ffffffff80000dcc:	75 02                	jne    ffffffff80000dd0 <strncmp+0x50>
ffffffff80000dce:	eb 26                	jmp    ffffffff80000df6 <strncmp+0x76>
ffffffff80000dd0:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000dd4:	48 83 c0 01          	add    $0x1,%rax
ffffffff80000dd8:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80000ddc:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80000de0:	48 83 c0 01          	add    $0x1,%rax
ffffffff80000de4:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80000de8:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80000dec:	48 83 c0 ff          	add    $0xffffffffffffffff,%rax
ffffffff80000df0:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80000df4:	eb 9e                	jmp    ffffffff80000d94 <strncmp+0x14>
ffffffff80000df6:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80000dfb:	75 09                	jne    ffffffff80000e06 <strncmp+0x86>
ffffffff80000dfd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80000e04:	eb 13                	jmp    ffffffff80000e19 <strncmp+0x99>
ffffffff80000e06:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000e0a:	0f b6 00             	movzbl (%rax),%eax
ffffffff80000e0d:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80000e11:	0f b6 09             	movzbl (%rcx),%ecx
ffffffff80000e14:	29 c8                	sub    %ecx,%eax
ffffffff80000e16:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff80000e19:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80000e1c:	48 83 c4 28          	add    $0x28,%rsp
ffffffff80000e20:	5d                   	pop    %rbp
ffffffff80000e21:	c3                   	ret
ffffffff80000e22:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80000e29:	1f 84 00 00 00 00 00 

ffffffff80000e30 <outb_acpi>:
ffffffff80000e30:	55                   	push   %rbp
ffffffff80000e31:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000e34:	48 83 ec 04          	sub    $0x4,%rsp
ffffffff80000e38:	40 88 f0             	mov    %sil,%al
ffffffff80000e3b:	66 89 f9             	mov    %di,%cx
ffffffff80000e3e:	66 89 4d fe          	mov    %cx,-0x2(%rbp)
ffffffff80000e42:	88 45 fd             	mov    %al,-0x3(%rbp)
ffffffff80000e45:	8a 45 fd             	mov    -0x3(%rbp),%al
ffffffff80000e48:	66 8b 55 fe          	mov    -0x2(%rbp),%dx
ffffffff80000e4c:	ee                   	out    %al,(%dx)
ffffffff80000e4d:	48 83 c4 04          	add    $0x4,%rsp
ffffffff80000e51:	5d                   	pop    %rbp
ffffffff80000e52:	c3                   	ret
ffffffff80000e53:	cc                   	int3
ffffffff80000e54:	cc                   	int3
ffffffff80000e55:	cc                   	int3
ffffffff80000e56:	cc                   	int3
ffffffff80000e57:	cc                   	int3
ffffffff80000e58:	cc                   	int3
ffffffff80000e59:	cc                   	int3
ffffffff80000e5a:	cc                   	int3
ffffffff80000e5b:	cc                   	int3
ffffffff80000e5c:	cc                   	int3
ffffffff80000e5d:	cc                   	int3
ffffffff80000e5e:	cc                   	int3
ffffffff80000e5f:	cc                   	int3

ffffffff80000e60 <lapic_write>:
ffffffff80000e60:	55                   	push   %rbp
ffffffff80000e61:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000e64:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80000e68:	89 7d fc             	mov    %edi,-0x4(%rbp)
ffffffff80000e6b:	89 75 f8             	mov    %esi,-0x8(%rbp)
ffffffff80000e6e:	48 8b 04 25 c8 e1 00 	mov    0xffffffff8000e1c8,%rax
ffffffff80000e75:	80 
ffffffff80000e76:	48 03 04 25 a0 e1 00 	add    0xffffffff8000e1a0,%rax
ffffffff80000e7d:	80 
ffffffff80000e7e:	8b 4d fc             	mov    -0x4(%rbp),%ecx
ffffffff80000e81:	48 01 c8             	add    %rcx,%rax
ffffffff80000e84:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80000e88:	8b 4d f8             	mov    -0x8(%rbp),%ecx
ffffffff80000e8b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000e8f:	89 08                	mov    %ecx,(%rax)
ffffffff80000e91:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80000e95:	5d                   	pop    %rbp
ffffffff80000e96:	c3                   	ret
ffffffff80000e97:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
ffffffff80000e9e:	00 00 

ffffffff80000ea0 <lapic_init_core>:
ffffffff80000ea0:	55                   	push   %rbp
ffffffff80000ea1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000ea4:	bf f0 00 00 00       	mov    $0xf0,%edi
ffffffff80000ea9:	e8 52 00 00 00       	call   ffffffff80000f00 <lapic_read>
ffffffff80000eae:	89 c6                	mov    %eax,%esi
ffffffff80000eb0:	81 ce 00 01 00 00    	or     $0x100,%esi
ffffffff80000eb6:	81 ce ff 00 00 00    	or     $0xff,%esi
ffffffff80000ebc:	bf f0 00 00 00       	mov    $0xf0,%edi
ffffffff80000ec1:	e8 9a ff ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80000ec6:	bf 80 00 00 00       	mov    $0x80,%edi
ffffffff80000ecb:	31 f6                	xor    %esi,%esi
ffffffff80000ecd:	e8 8e ff ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80000ed2:	bf b0 00 00 00       	mov    $0xb0,%edi
ffffffff80000ed7:	31 f6                	xor    %esi,%esi
ffffffff80000ed9:	e8 82 ff ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80000ede:	bf 20 03 00 00       	mov    $0x320,%edi
ffffffff80000ee3:	be 20 00 02 00       	mov    $0x20020,%esi
ffffffff80000ee8:	e8 73 ff ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80000eed:	bf 80 03 00 00       	mov    $0x380,%edi
ffffffff80000ef2:	be 40 0d 03 00       	mov    $0x30d40,%esi
ffffffff80000ef7:	e8 64 ff ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80000efc:	5d                   	pop    %rbp
ffffffff80000efd:	c3                   	ret
ffffffff80000efe:	66 90                	xchg   %ax,%ax

ffffffff80000f00 <lapic_read>:
ffffffff80000f00:	55                   	push   %rbp
ffffffff80000f01:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000f04:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80000f08:	89 7d fc             	mov    %edi,-0x4(%rbp)
ffffffff80000f0b:	48 8b 04 25 c8 e1 00 	mov    0xffffffff8000e1c8,%rax
ffffffff80000f12:	80 
ffffffff80000f13:	48 03 04 25 a0 e1 00 	add    0xffffffff8000e1a0,%rax
ffffffff80000f1a:	80 
ffffffff80000f1b:	8b 4d fc             	mov    -0x4(%rbp),%ecx
ffffffff80000f1e:	48 01 c8             	add    %rcx,%rax
ffffffff80000f21:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80000f25:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000f29:	8b 00                	mov    (%rax),%eax
ffffffff80000f2b:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80000f2f:	5d                   	pop    %rbp
ffffffff80000f30:	c3                   	ret
ffffffff80000f31:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80000f38:	0f 1f 84 00 00 00 00 
ffffffff80000f3f:	00 

ffffffff80000f40 <lapic_send_eoi>:
ffffffff80000f40:	55                   	push   %rbp
ffffffff80000f41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000f44:	bf b0 00 00 00       	mov    $0xb0,%edi
ffffffff80000f49:	31 f6                	xor    %esi,%esi
ffffffff80000f4b:	e8 10 ff ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80000f50:	5d                   	pop    %rbp
ffffffff80000f51:	c3                   	ret
ffffffff80000f52:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80000f59:	1f 84 00 00 00 00 00 

ffffffff80000f60 <lapic_send_ipi>:
ffffffff80000f60:	55                   	push   %rbp
ffffffff80000f61:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000f64:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80000f68:	40 88 f0             	mov    %sil,%al
ffffffff80000f6b:	89 7d fc             	mov    %edi,-0x4(%rbp)
ffffffff80000f6e:	88 45 fb             	mov    %al,-0x5(%rbp)
ffffffff80000f71:	8b 75 fc             	mov    -0x4(%rbp),%esi
ffffffff80000f74:	c1 e6 18             	shl    $0x18,%esi
ffffffff80000f77:	bf 10 03 00 00       	mov    $0x310,%edi
ffffffff80000f7c:	e8 df fe ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80000f81:	0f b6 75 fb          	movzbl -0x5(%rbp),%esi
ffffffff80000f85:	bf 00 03 00 00       	mov    $0x300,%edi
ffffffff80000f8a:	e8 d1 fe ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80000f8f:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80000f93:	5d                   	pop    %rbp
ffffffff80000f94:	c3                   	ret
ffffffff80000f95:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80000f9c:	00 00 00 00 

ffffffff80000fa0 <print_hex>:
ffffffff80000fa0:	55                   	push   %rbp
ffffffff80000fa1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80000fa4:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80000fa8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80000fac:	48 b8 a0 b1 00 80 ff 	movabs $0xffffffff8000b1a0,%rax
ffffffff80000fb3:	ff ff ff 
ffffffff80000fb6:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80000fba:	c6 45 e0 00          	movb   $0x0,-0x20(%rbp)
ffffffff80000fbe:	c7 45 cc 0f 00 00 00 	movl   $0xf,-0x34(%rbp)
ffffffff80000fc5:	83 7d cc 00          	cmpl   $0x0,-0x34(%rbp)
ffffffff80000fc9:	7c 2e                	jl     ffffffff80000ff9 <print_hex+0x59>
ffffffff80000fcb:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80000fcf:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80000fd3:	48 83 e1 0f          	and    $0xf,%rcx
ffffffff80000fd7:	8a 0c 08             	mov    (%rax,%rcx,1),%cl
ffffffff80000fda:	48 63 45 cc          	movslq -0x34(%rbp),%rax
ffffffff80000fde:	88 4c 05 d0          	mov    %cl,-0x30(%rbp,%rax,1)
ffffffff80000fe2:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80000fe6:	48 c1 e8 04          	shr    $0x4,%rax
ffffffff80000fea:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80000fee:	8b 45 cc             	mov    -0x34(%rbp),%eax
ffffffff80000ff1:	83 c0 ff             	add    $0xffffffff,%eax
ffffffff80000ff4:	89 45 cc             	mov    %eax,-0x34(%rbp)
ffffffff80000ff7:	eb cc                	jmp    ffffffff80000fc5 <print_hex+0x25>
ffffffff80000ff9:	48 bf 1e b7 00 80 ff 	movabs $0xffffffff8000b71e,%rdi
ffffffff80001000:	ff ff ff 
ffffffff80001003:	e8 28 00 00 00       	call   ffffffff80001030 <print_smp>
ffffffff80001008:	48 8d 7d d0          	lea    -0x30(%rbp),%rdi
ffffffff8000100c:	e8 1f 00 00 00       	call   ffffffff80001030 <print_smp>
ffffffff80001011:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff80001018:	ff ff ff 
ffffffff8000101b:	e8 10 00 00 00       	call   ffffffff80001030 <print_smp>
ffffffff80001020:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80001024:	5d                   	pop    %rbp
ffffffff80001025:	c3                   	ret
ffffffff80001026:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff8000102d:	00 00 00 

ffffffff80001030 <print_smp>:
ffffffff80001030:	55                   	push   %rbp
ffffffff80001031:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001034:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80001038:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000103c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001040:	80 38 00             	cmpb   $0x0,(%rax)
ffffffff80001043:	74 1e                	je     ffffffff80001063 <print_smp+0x33>
ffffffff80001045:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001049:	48 89 c1             	mov    %rax,%rcx
ffffffff8000104c:	48 83 c1 01          	add    $0x1,%rcx
ffffffff80001050:	48 89 4d f8          	mov    %rcx,-0x8(%rbp)
ffffffff80001054:	bf f8 03 00 00       	mov    $0x3f8,%edi
ffffffff80001059:	0f b6 30             	movzbl (%rax),%esi
ffffffff8000105c:	e8 5f 06 00 00       	call   ffffffff800016c0 <outb_smp>
ffffffff80001061:	eb d9                	jmp    ffffffff8000103c <print_smp+0xc>
ffffffff80001063:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80001067:	5d                   	pop    %rbp
ffffffff80001068:	c3                   	ret
ffffffff80001069:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80001070 <kernel_print>:
ffffffff80001070:	55                   	push   %rbp
ffffffff80001071:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001074:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80001078:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000107c:	e8 1f 00 00 00       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff80001081:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80001085:	e8 a6 ff ff ff       	call   ffffffff80001030 <print_smp>
ffffffff8000108a:	e8 51 00 00 00       	call   ffffffff800010e0 <release_print_lock>
ffffffff8000108f:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80001093:	5d                   	pop    %rbp
ffffffff80001094:	c3                   	ret
ffffffff80001095:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000109c:	00 00 00 00 

ffffffff800010a0 <acquire_print_lock>:
ffffffff800010a0:	55                   	push   %rbp
ffffffff800010a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800010a4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800010a8:	9c                   	pushf
ffffffff800010a9:	58                   	pop    %rax
ffffffff800010aa:	fa                   	cli
ffffffff800010ab:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800010af:	b0 01                	mov    $0x1,%al
ffffffff800010b1:	86 05 21 d1 00 00    	xchg   %al,0xd121(%rip)        # ffffffff8000e1d8 <print_lock>
ffffffff800010b7:	3c 00                	cmp    $0x0,%al
ffffffff800010b9:	0f 95 c0             	setne  %al
ffffffff800010bc:	24 01                	and    $0x1,%al
ffffffff800010be:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff800010c1:	f6 45 f7 01          	testb  $0x1,-0x9(%rbp)
ffffffff800010c5:	74 04                	je     ffffffff800010cb <acquire_print_lock+0x2b>
ffffffff800010c7:	f3 90                	pause
ffffffff800010c9:	eb e4                	jmp    ffffffff800010af <acquire_print_lock+0xf>
ffffffff800010cb:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800010cf:	48 89 04 25 e0 e1 00 	mov    %rax,0xffffffff8000e1e0
ffffffff800010d6:	80 
ffffffff800010d7:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800010db:	5d                   	pop    %rbp
ffffffff800010dc:	c3                   	ret
ffffffff800010dd:	0f 1f 00             	nopl   (%rax)

ffffffff800010e0 <release_print_lock>:
ffffffff800010e0:	55                   	push   %rbp
ffffffff800010e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800010e4:	50                   	push   %rax
ffffffff800010e5:	48 8b 05 f4 d0 00 00 	mov    0xd0f4(%rip),%rax        # ffffffff8000e1e0 <print_lock_flags>
ffffffff800010ec:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800010f0:	c6 05 e1 d0 00 00 00 	movb   $0x0,0xd0e1(%rip)        # ffffffff8000e1d8 <print_lock>
ffffffff800010f7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800010fb:	50                   	push   %rax
ffffffff800010fc:	9d                   	popf
ffffffff800010fd:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80001101:	5d                   	pop    %rbp
ffffffff80001102:	c3                   	ret
ffffffff80001103:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000110a:	84 00 00 00 00 00 

ffffffff80001110 <smp_init>:
ffffffff80001110:	55                   	push   %rbp
ffffffff80001111:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001114:	48 83 ec 70          	sub    $0x70,%rsp
ffffffff80001118:	e8 f3 61 00 00       	call   ffffffff80007310 <paging_init>
ffffffff8000111d:	48 8b 04 25 78 d1 00 	mov    0xffffffff8000d178,%rax
ffffffff80001124:	80 
ffffffff80001125:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80001129:	75 1e                	jne    ffffffff80001149 <smp_init+0x39>
ffffffff8000112b:	e8 70 ff ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff80001130:	48 bf db b7 00 80 ff 	movabs $0xffffffff8000b7db,%rdi
ffffffff80001137:	ff ff ff 
ffffffff8000113a:	e8 f1 fe ff ff       	call   ffffffff80001030 <print_smp>
ffffffff8000113f:	e8 9c ff ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff80001144:	e9 33 03 00 00       	jmp    ffffffff8000147c <smp_init+0x36c>
ffffffff80001149:	e8 52 fd ff ff       	call   ffffffff80000ea0 <lapic_init_core>
ffffffff8000114e:	48 8b 04 25 78 d1 00 	mov    0xffffffff8000d178,%rax
ffffffff80001155:	80 
ffffffff80001156:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff8000115a:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000115e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001162:	48 89 04 25 d0 e1 00 	mov    %rax,0xffffffff8000e1d0
ffffffff80001169:	80 
ffffffff8000116a:	e8 31 ff ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff8000116f:	48 bf b1 b3 00 80 ff 	movabs $0xffffffff8000b3b1,%rdi
ffffffff80001176:	ff ff ff 
ffffffff80001179:	e8 b2 fe ff ff       	call   ffffffff80001030 <print_smp>
ffffffff8000117e:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80001182:	e8 19 fe ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80001187:	e8 54 ff ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff8000118c:	48 8b 04 25 78 d1 00 	mov    0xffffffff8000d178,%rax
ffffffff80001193:	80 
ffffffff80001194:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80001198:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff8000119c:	48 c7 45 e8 00 00 00 	movq   $0x0,-0x18(%rbp)
ffffffff800011a3:	00 
ffffffff800011a4:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800011a8:	48 3b 45 f8          	cmp    -0x8(%rbp),%rax
ffffffff800011ac:	0f 83 9d 02 00 00    	jae    ffffffff8000144f <smp_init+0x33f>
ffffffff800011b2:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800011b6:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff800011ba:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800011be:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800011c2:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800011c6:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff800011c9:	48 8b 0c 25 78 d1 00 	mov    0xffffffff8000d178,%rcx
ffffffff800011d0:	80 
ffffffff800011d1:	3b 41 0c             	cmp    0xc(%rcx),%eax
ffffffff800011d4:	0f 85 2e 01 00 00    	jne    ffffffff80001308 <smp_init+0x1f8>
ffffffff800011da:	e8 c1 fe ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff800011df:	48 bf a1 bf 00 80 ff 	movabs $0xffffffff8000bfa1,%rdi
ffffffff800011e6:	ff ff ff 
ffffffff800011e9:	e8 42 fe ff ff       	call   ffffffff80001030 <print_smp>
ffffffff800011ee:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800011f2:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff800011f5:	89 c7                	mov    %eax,%edi
ffffffff800011f7:	e8 a4 fd ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff800011fc:	e8 df fe ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff80001201:	bf e0 00 00 00       	mov    $0xe0,%edi
ffffffff80001206:	e8 c5 5c 00 00       	call   ffffffff80006ed0 <kmalloc>
ffffffff8000120b:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff8000120f:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff80001214:	75 1d                	jne    ffffffff80001233 <smp_init+0x123>
ffffffff80001216:	e8 85 fe ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff8000121b:	48 bf 1d b0 00 80 ff 	movabs $0xffffffff8000b01d,%rdi
ffffffff80001222:	ff ff ff 
ffffffff80001225:	e8 06 fe ff ff       	call   ffffffff80001030 <print_smp>
ffffffff8000122a:	e8 b1 fe ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff8000122f:	fa                   	cli
ffffffff80001230:	f4                   	hlt
ffffffff80001231:	eb fc                	jmp    ffffffff8000122f <smp_init+0x11f>
ffffffff80001233:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80001237:	8b 08                	mov    (%rax),%ecx
ffffffff80001239:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000123d:	89 08                	mov    %ecx,(%rax)
ffffffff8000123f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80001243:	8b 48 04             	mov    0x4(%rax),%ecx
ffffffff80001246:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000124a:	89 48 04             	mov    %ecx,0x4(%rax)
ffffffff8000124d:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80001251:	c7 40 30 00 00 00 00 	movl   $0x0,0x30(%rax)
ffffffff80001258:	e8 23 49 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff8000125d:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80001261:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff80001266:	75 1d                	jne    ffffffff80001285 <smp_init+0x175>
ffffffff80001268:	e8 33 fe ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff8000126d:	48 bf 9d be 00 80 ff 	movabs $0xffffffff8000be9d,%rdi
ffffffff80001274:	ff ff ff 
ffffffff80001277:	e8 b4 fd ff ff       	call   ffffffff80001030 <print_smp>
ffffffff8000127c:	e8 5f fe ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff80001281:	fa                   	cli
ffffffff80001282:	f4                   	hlt
ffffffff80001283:	eb fc                	jmp    ffffffff80001281 <smp_init+0x171>
ffffffff80001285:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80001289:	48 03 0c 25 a0 e1 00 	add    0xffffffff8000e1a0,%rcx
ffffffff80001290:	80 
ffffffff80001291:	48 81 c1 00 10 00 00 	add    $0x1000,%rcx
ffffffff80001298:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000129c:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff800012a0:	48 89 e0             	mov    %rsp,%rax
ffffffff800012a3:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff800012a7:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff800012ab:	48 81 c1 ff 0f 00 00 	add    $0xfff,%rcx
ffffffff800012b2:	48 81 e1 00 f0 ff ff 	and    $0xfffffffffffff000,%rcx
ffffffff800012b9:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800012bd:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff800012c1:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800012c5:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff800012c9:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800012cd:	89 45 bc             	mov    %eax,-0x44(%rbp)
ffffffff800012d0:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800012d4:	48 c1 e8 20          	shr    $0x20,%rax
ffffffff800012d8:	89 45 b8             	mov    %eax,-0x48(%rbp)
ffffffff800012db:	8b 45 bc             	mov    -0x44(%rbp),%eax
ffffffff800012de:	8b 55 b8             	mov    -0x48(%rbp),%edx
ffffffff800012e1:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff800012e6:	0f 30                	wrmsr
ffffffff800012e8:	8b 45 bc             	mov    -0x44(%rbp),%eax
ffffffff800012eb:	8b 55 b8             	mov    -0x48(%rbp),%edx
ffffffff800012ee:	b9 02 01 00 c0       	mov    $0xc0000102,%ecx
ffffffff800012f3:	0f 30                	wrmsr
ffffffff800012f5:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff800012f9:	e8 92 01 00 00       	call   ffffffff80001490 <gdt_init_cpu>
ffffffff800012fe:	e8 ed 38 00 00       	call   ffffffff80004bf0 <syscall_init_cpu>
ffffffff80001303:	e9 36 01 00 00       	jmp    ffffffff8000143e <smp_init+0x32e>
ffffffff80001308:	e8 93 fd ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff8000130d:	48 bf 6f b7 00 80 ff 	movabs $0xffffffff8000b76f,%rdi
ffffffff80001314:	ff ff ff 
ffffffff80001317:	e8 14 fd ff ff       	call   ffffffff80001030 <print_smp>
ffffffff8000131c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80001320:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff80001323:	89 c7                	mov    %eax,%edi
ffffffff80001325:	e8 76 fc ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff8000132a:	e8 b1 fd ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff8000132f:	e8 4c 48 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80001334:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80001338:	48 83 7d b0 00       	cmpq   $0x0,-0x50(%rbp)
ffffffff8000133d:	75 1d                	jne    ffffffff8000135c <smp_init+0x24c>
ffffffff8000133f:	e8 5c fd ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff80001344:	48 bf ad b0 00 80 ff 	movabs $0xffffffff8000b0ad,%rdi
ffffffff8000134b:	ff ff ff 
ffffffff8000134e:	e8 dd fc ff ff       	call   ffffffff80001030 <print_smp>
ffffffff80001353:	e8 88 fd ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff80001358:	fa                   	cli
ffffffff80001359:	f4                   	hlt
ffffffff8000135a:	eb fc                	jmp    ffffffff80001358 <smp_init+0x248>
ffffffff8000135c:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff80001360:	48 03 04 25 a0 e1 00 	add    0xffffffff8000e1a0,%rax
ffffffff80001367:	80 
ffffffff80001368:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff8000136e:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff80001372:	bf e0 00 00 00       	mov    $0xe0,%edi
ffffffff80001377:	e8 54 5b 00 00       	call   ffffffff80006ed0 <kmalloc>
ffffffff8000137c:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff80001380:	48 83 7d a0 00       	cmpq   $0x0,-0x60(%rbp)
ffffffff80001385:	75 1d                	jne    ffffffff800013a4 <smp_init+0x294>
ffffffff80001387:	e8 14 fd ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff8000138c:	48 bf b1 b1 00 80 ff 	movabs $0xffffffff8000b1b1,%rdi
ffffffff80001393:	ff ff ff 
ffffffff80001396:	e8 95 fc ff ff       	call   ffffffff80001030 <print_smp>
ffffffff8000139b:	e8 40 fd ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff800013a0:	fa                   	cli
ffffffff800013a1:	f4                   	hlt
ffffffff800013a2:	eb fc                	jmp    ffffffff800013a0 <smp_init+0x290>
ffffffff800013a4:	e8 d7 47 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff800013a9:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff800013ad:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff800013b2:	75 1d                	jne    ffffffff800013d1 <smp_init+0x2c1>
ffffffff800013b4:	e8 e7 fc ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff800013b9:	48 bf 57 b8 00 80 ff 	movabs $0xffffffff8000b857,%rdi
ffffffff800013c0:	ff ff ff 
ffffffff800013c3:	e8 68 fc ff ff       	call   ffffffff80001030 <print_smp>
ffffffff800013c8:	e8 13 fd ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff800013cd:	fa                   	cli
ffffffff800013ce:	f4                   	hlt
ffffffff800013cf:	eb fc                	jmp    ffffffff800013cd <smp_init+0x2bd>
ffffffff800013d1:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800013d5:	8b 08                	mov    (%rax),%ecx
ffffffff800013d7:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800013db:	89 08                	mov    %ecx,(%rax)
ffffffff800013dd:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800013e1:	8b 48 04             	mov    0x4(%rax),%ecx
ffffffff800013e4:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800013e8:	89 48 04             	mov    %ecx,0x4(%rax)
ffffffff800013eb:	48 8b 4d a8          	mov    -0x58(%rbp),%rcx
ffffffff800013ef:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800013f3:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff800013f7:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800013fb:	c7 40 30 00 00 00 00 	movl   $0x0,0x30(%rax)
ffffffff80001402:	48 8b 4d 98          	mov    -0x68(%rbp),%rcx
ffffffff80001406:	48 03 0c 25 a0 e1 00 	add    0xffffffff8000e1a0,%rcx
ffffffff8000140d:	80 
ffffffff8000140e:	48 81 c1 00 10 00 00 	add    $0x1000,%rcx
ffffffff80001415:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80001419:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff8000141d:	48 8b 4d a0          	mov    -0x60(%rbp),%rcx
ffffffff80001421:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80001425:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80001429:	0f ae f0             	mfence
ffffffff8000142c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80001430:	48 b9 e4 16 00 80 ff 	movabs $0xffffffff800016e4,%rcx
ffffffff80001437:	ff ff ff 
ffffffff8000143a:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff8000143e:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80001442:	48 83 c0 01          	add    $0x1,%rax
ffffffff80001446:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000144a:	e9 55 fd ff ff       	jmp    ffffffff800011a4 <smp_init+0x94>
ffffffff8000144f:	e8 4c fc ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff80001454:	48 bf 10 b6 00 80 ff 	movabs $0xffffffff8000b610,%rdi
ffffffff8000145b:	ff ff ff 
ffffffff8000145e:	e8 cd fb ff ff       	call   ffffffff80001030 <print_smp>
ffffffff80001463:	e8 78 fc ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff80001468:	e8 e3 24 00 00       	call   ffffffff80003950 <run_phase47_tests>
ffffffff8000146d:	48 bf de bc 00 80 ff 	movabs $0xffffffff8000bcde,%rdi
ffffffff80001474:	ff ff ff 
ffffffff80001477:	e8 f4 fb ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000147c:	48 83 c4 70          	add    $0x70,%rsp
ffffffff80001480:	5d                   	pop    %rbp
ffffffff80001481:	c3                   	ret
ffffffff80001482:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80001489:	1f 84 00 00 00 00 00 

ffffffff80001490 <gdt_init_cpu>:
ffffffff80001490:	55                   	push   %rbp
ffffffff80001491:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001494:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80001498:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000149c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800014a0:	48 83 c0 78          	add    $0x78,%rax
ffffffff800014a4:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800014a8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%rbp)
ffffffff800014af:	48 63 45 ec          	movslq -0x14(%rbp),%rax
ffffffff800014b3:	48 83 f8 68          	cmp    $0x68,%rax
ffffffff800014b7:	73 17                	jae    ffffffff800014d0 <gdt_init_cpu+0x40>
ffffffff800014b9:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800014bd:	48 63 4d ec          	movslq -0x14(%rbp),%rcx
ffffffff800014c1:	c6 04 08 00          	movb   $0x0,(%rax,%rcx,1)
ffffffff800014c5:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff800014c8:	83 c0 01             	add    $0x1,%eax
ffffffff800014cb:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff800014ce:	eb df                	jmp    ffffffff800014af <gdt_init_cpu+0x1f>
ffffffff800014d0:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800014d4:	48 8b 48 08          	mov    0x8(%rax),%rcx
ffffffff800014d8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800014dc:	48 89 48 7c          	mov    %rcx,0x7c(%rax)
ffffffff800014e0:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800014e4:	66 c7 80 de 00 00 00 	movw   $0x68,0xde(%rax)
ffffffff800014eb:	68 00 
ffffffff800014ed:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800014f1:	48 c7 40 40 00 00 00 	movq   $0x0,0x40(%rax)
ffffffff800014f8:	00 
ffffffff800014f9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800014fd:	48 b9 00 00 00 00 00 	movabs $0x209a0000000000,%rcx
ffffffff80001504:	9a 20 00 
ffffffff80001507:	48 89 48 48          	mov    %rcx,0x48(%rax)
ffffffff8000150b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000150f:	48 b9 00 00 00 00 00 	movabs $0x920000000000,%rcx
ffffffff80001516:	92 00 00 
ffffffff80001519:	48 89 48 50          	mov    %rcx,0x50(%rax)
ffffffff8000151d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001521:	48 b9 00 00 00 00 00 	movabs $0xf20000000000,%rcx
ffffffff80001528:	f2 00 00 
ffffffff8000152b:	48 89 48 58          	mov    %rcx,0x58(%rax)
ffffffff8000152f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001533:	48 b9 00 00 00 00 00 	movabs $0x20fa0000000000,%rcx
ffffffff8000153a:	fa 20 00 
ffffffff8000153d:	48 89 48 60          	mov    %rcx,0x60(%rax)
ffffffff80001541:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001545:	48 83 c0 78          	add    $0x78,%rax
ffffffff80001549:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000154d:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80001551:	48 81 e1 ff ff ff 00 	and    $0xffffff,%rcx
ffffffff80001558:	48 c1 e1 10          	shl    $0x10,%rcx
ffffffff8000155c:	48 83 c9 67          	or     $0x67,%rcx
ffffffff80001560:	48 b8 00 00 00 00 00 	movabs $0x890000000000,%rax
ffffffff80001567:	89 00 00 
ffffffff8000156a:	48 09 c1             	or     %rax,%rcx
ffffffff8000156d:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80001571:	48 c1 e8 18          	shr    $0x18,%rax
ffffffff80001575:	48 25 ff 00 00 00    	and    $0xff,%rax
ffffffff8000157b:	48 c1 e0 38          	shl    $0x38,%rax
ffffffff8000157f:	48 09 c1             	or     %rax,%rcx
ffffffff80001582:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001586:	48 89 48 68          	mov    %rcx,0x68(%rax)
ffffffff8000158a:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff8000158e:	48 c1 e9 20          	shr    $0x20,%rcx
ffffffff80001592:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001596:	48 89 48 70          	mov    %rcx,0x70(%rax)
ffffffff8000159a:	66 c7 45 d6 37 00    	movw   $0x37,-0x2a(%rbp)
ffffffff800015a0:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800015a4:	48 83 c0 40          	add    $0x40,%rax
ffffffff800015a8:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800015ac:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800015b0:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff800015b4:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800015b8:	89 45 c4             	mov    %eax,-0x3c(%rbp)
ffffffff800015bb:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800015bf:	48 c1 e8 20          	shr    $0x20,%rax
ffffffff800015c3:	89 45 c0             	mov    %eax,-0x40(%rbp)
ffffffff800015c6:	0f 01 55 d6          	lgdt   -0x2a(%rbp)
ffffffff800015ca:	66 b8 10 00          	mov    $0x10,%ax
ffffffff800015ce:	8e d8                	mov    %eax,%ds
ffffffff800015d0:	8e c0                	mov    %eax,%es
ffffffff800015d2:	8e e0                	mov    %eax,%fs
ffffffff800015d4:	8e d0                	mov    %eax,%ss
ffffffff800015d6:	6a 08                	push   $0x8
ffffffff800015d8:	48 8d 05 03 00 00 00 	lea    0x3(%rip),%rax        # ffffffff800015e2 <gdt_init_cpu+0x152>
ffffffff800015df:	50                   	push   %rax
ffffffff800015e0:	48 cb                	lretq
ffffffff800015e2:	66 b8 28 00          	mov    $0x28,%ax
ffffffff800015e6:	0f 00 d8             	ltr    %eax
ffffffff800015e9:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffffffff800015ec:	8b 55 c0             	mov    -0x40(%rbp),%edx
ffffffff800015ef:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff800015f4:	0f 30                	wrmsr
ffffffff800015f6:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffffffff800015f9:	8b 55 c0             	mov    -0x40(%rbp),%edx
ffffffff800015fc:	b9 02 01 00 c0       	mov    $0xc0000102,%ecx
ffffffff80001601:	0f 30                	wrmsr
ffffffff80001603:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80001607:	5d                   	pop    %rbp
ffffffff80001608:	c3                   	ret
ffffffff80001609:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80001610 <ap_main>:
ffffffff80001610:	55                   	push   %rbp
ffffffff80001611:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001614:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80001618:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000161c:	e8 7f f8 ff ff       	call   ffffffff80000ea0 <lapic_init_core>
ffffffff80001621:	e8 7a fa ff ff       	call   ffffffff800010a0 <acquire_print_lock>
ffffffff80001626:	48 bf ec b7 00 80 ff 	movabs $0xffffffff8000b7ec,%rdi
ffffffff8000162d:	ff ff ff 
ffffffff80001630:	e8 fb f9 ff ff       	call   ffffffff80001030 <print_smp>
ffffffff80001635:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001639:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff8000163c:	89 c7                	mov    %eax,%edi
ffffffff8000163e:	e8 5d f9 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80001643:	e8 98 fa ff ff       	call   ffffffff800010e0 <release_print_lock>
ffffffff80001648:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000164c:	e8 3f fe ff ff       	call   ffffffff80001490 <gdt_init_cpu>
ffffffff80001651:	e8 7b ed ff ff       	call   ffffffff800003d1 <load_idt>
ffffffff80001656:	e8 95 35 00 00       	call   ffffffff80004bf0 <syscall_init_cpu>
ffffffff8000165b:	fb                   	sti
ffffffff8000165c:	fb                   	sti
ffffffff8000165d:	f4                   	hlt
ffffffff8000165e:	eb fc                	jmp    ffffffff8000165c <ap_main+0x4c>

ffffffff80001660 <smp_get_current_node>:
ffffffff80001660:	55                   	push   %rbp
ffffffff80001661:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001664:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80001668:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff8000166d:	0f 32                	rdmsr
ffffffff8000166f:	89 45 f8             	mov    %eax,-0x8(%rbp)
ffffffff80001672:	89 55 f4             	mov    %edx,-0xc(%rbp)
ffffffff80001675:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80001678:	48 c1 e0 20          	shl    $0x20,%rax
ffffffff8000167c:	8b 4d f8             	mov    -0x8(%rbp),%ecx
ffffffff8000167f:	48 09 c8             	or     %rcx,%rax
ffffffff80001682:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80001686:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff8000168b:	75 09                	jne    ffffffff80001696 <smp_get_current_node+0x36>
ffffffff8000168d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001694:	eb 12                	jmp    ffffffff800016a8 <smp_get_current_node+0x48>
ffffffff80001696:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000169a:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000169e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800016a2:	8b 40 30             	mov    0x30(%rax),%eax
ffffffff800016a5:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff800016a8:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff800016ab:	48 83 c4 20          	add    $0x20,%rsp
ffffffff800016af:	5d                   	pop    %rbp
ffffffff800016b0:	c3                   	ret
ffffffff800016b1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800016b8:	0f 1f 84 00 00 00 00 
ffffffff800016bf:	00 

ffffffff800016c0 <outb_smp>:
ffffffff800016c0:	55                   	push   %rbp
ffffffff800016c1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800016c4:	48 83 ec 04          	sub    $0x4,%rsp
ffffffff800016c8:	40 88 f0             	mov    %sil,%al
ffffffff800016cb:	66 89 f9             	mov    %di,%cx
ffffffff800016ce:	66 89 4d fe          	mov    %cx,-0x2(%rbp)
ffffffff800016d2:	88 45 fd             	mov    %al,-0x3(%rbp)
ffffffff800016d5:	8a 45 fd             	mov    -0x3(%rbp),%al
ffffffff800016d8:	66 8b 55 fe          	mov    -0x2(%rbp),%dx
ffffffff800016dc:	ee                   	out    %al,(%dx)
ffffffff800016dd:	48 83 c4 04          	add    $0x4,%rsp
ffffffff800016e1:	5d                   	pop    %rbp
ffffffff800016e2:	c3                   	ret
ffffffff800016e3:	cc                   	int3

ffffffff800016e4 <ap_trampoline>:
ffffffff800016e4:	48 8b 77 18          	mov    0x18(%rdi),%rsi
ffffffff800016e8:	48 8b 66 08          	mov    0x8(%rsi),%rsp
ffffffff800016ec:	48 8b 05 b5 ca 00 00 	mov    0xcab5(%rip),%rax        # ffffffff8000e1a8 <os_cr3>
ffffffff800016f3:	0f 22 d8             	mov    %rax,%cr3
ffffffff800016f6:	56                   	push   %rsi
ffffffff800016f7:	e8 9c e9 ff ff       	call   ffffffff80000098 <init_gdt>
ffffffff800016fc:	0f 20 e0             	mov    %cr4,%rax
ffffffff800016ff:	48 0d 00 06 00 00    	or     $0x600,%rax
ffffffff80001705:	0f 22 e0             	mov    %rax,%cr4
ffffffff80001708:	0f 20 c0             	mov    %cr0,%rax
ffffffff8000170b:	48 83 c8 02          	or     $0x2,%rax
ffffffff8000170f:	48 83 e0 f3          	and    $0xfffffffffffffff3,%rax
ffffffff80001713:	0f 22 c0             	mov    %rax,%cr0
ffffffff80001716:	0f 01 1d 33 b9 00 00 	lidt   0xb933(%rip)        # ffffffff8000d050 <idt_descriptor>
ffffffff8000171d:	5f                   	pop    %rdi
ffffffff8000171e:	48 b9 01 01 00 c0 00 	movabs $0xc0000101,%rcx
ffffffff80001725:	00 00 00 
ffffffff80001728:	48 89 f8             	mov    %rdi,%rax
ffffffff8000172b:	48 89 fa             	mov    %rdi,%rdx
ffffffff8000172e:	48 c1 ea 20          	shr    $0x20,%rdx
ffffffff80001732:	0f 30                	wrmsr
ffffffff80001734:	48 b9 02 01 00 c0 00 	movabs $0xc0000102,%rcx
ffffffff8000173b:	00 00 00 
ffffffff8000173e:	0f 30                	wrmsr
ffffffff80001740:	e8 cb fe ff ff       	call   ffffffff80001610 <ap_main>

ffffffff80001745 <.ap_halt>:
ffffffff80001745:	fa                   	cli
ffffffff80001746:	f4                   	hlt
ffffffff80001747:	eb fc                	jmp    ffffffff80001745 <.ap_halt>
ffffffff80001749:	cc                   	int3
ffffffff8000174a:	cc                   	int3
ffffffff8000174b:	cc                   	int3
ffffffff8000174c:	cc                   	int3
ffffffff8000174d:	cc                   	int3
ffffffff8000174e:	cc                   	int3
ffffffff8000174f:	cc                   	int3

ffffffff80001750 <kobject_init>:
ffffffff80001750:	55                   	push   %rbp
ffffffff80001751:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001754:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80001758:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000175c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000175f:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
ffffffff80001763:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80001768:	75 02                	jne    ffffffff8000176c <kobject_init+0x1c>
ffffffff8000176a:	eb 26                	jmp    ffffffff80001792 <kobject_init+0x42>
ffffffff8000176c:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff8000176f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001773:	89 08                	mov    %ecx,(%rax)
ffffffff80001775:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80001779:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000177d:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff80001781:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001785:	c7 45 e4 01 00 00 00 	movl   $0x1,-0x1c(%rbp)
ffffffff8000178c:	8b 4d e4             	mov    -0x1c(%rbp),%ecx
ffffffff8000178f:	89 48 04             	mov    %ecx,0x4(%rax)
ffffffff80001792:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80001796:	5d                   	pop    %rbp
ffffffff80001797:	c3                   	ret
ffffffff80001798:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000179f:	00 

ffffffff800017a0 <kobject_retain>:
ffffffff800017a0:	55                   	push   %rbp
ffffffff800017a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800017a4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800017a8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800017ac:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff800017b1:	75 02                	jne    ffffffff800017b5 <kobject_retain+0x15>
ffffffff800017b3:	eb 16                	jmp    ffffffff800017cb <kobject_retain+0x2b>
ffffffff800017b5:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff800017b9:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%rbp)
ffffffff800017c0:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800017c3:	f0 0f c1 41 04       	lock xadd %eax,0x4(%rcx)
ffffffff800017c8:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff800017cb:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800017cf:	5d                   	pop    %rbp
ffffffff800017d0:	c3                   	ret
ffffffff800017d1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800017d8:	0f 1f 84 00 00 00 00 
ffffffff800017df:	00 

ffffffff800017e0 <kobject_try_retain>:
ffffffff800017e0:	55                   	push   %rbp
ffffffff800017e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800017e4:	48 83 ec 28          	sub    $0x28,%rsp
ffffffff800017e8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800017ec:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800017f1:	75 06                	jne    ffffffff800017f9 <kobject_try_retain+0x19>
ffffffff800017f3:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff800017f7:	eb 5c                	jmp    ffffffff80001855 <kobject_try_retain+0x75>
ffffffff800017f9:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800017fd:	8b 40 04             	mov    0x4(%rax),%eax
ffffffff80001800:	89 45 e8             	mov    %eax,-0x18(%rbp)
ffffffff80001803:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80001806:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80001809:	83 7d ec 00          	cmpl   $0x0,-0x14(%rbp)
ffffffff8000180d:	76 42                	jbe    ffffffff80001851 <kobject_try_retain+0x71>
ffffffff8000180f:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80001813:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80001816:	ff c0                	inc    %eax
ffffffff80001818:	89 45 e4             	mov    %eax,-0x1c(%rbp)
ffffffff8000181b:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff8000181e:	8b 55 e4             	mov    -0x1c(%rbp),%edx
ffffffff80001821:	f0 0f b1 51 04       	lock cmpxchg %edx,0x4(%rcx)
ffffffff80001826:	89 c1                	mov    %eax,%ecx
ffffffff80001828:	0f 94 c0             	sete   %al
ffffffff8000182b:	88 45 db             	mov    %al,-0x25(%rbp)
ffffffff8000182e:	89 4d dc             	mov    %ecx,-0x24(%rbp)
ffffffff80001831:	a8 01                	test   $0x1,%al
ffffffff80001833:	75 06                	jne    ffffffff8000183b <kobject_try_retain+0x5b>
ffffffff80001835:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80001838:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff8000183b:	8a 45 db             	mov    -0x25(%rbp),%al
ffffffff8000183e:	24 01                	and    $0x1,%al
ffffffff80001840:	88 45 e3             	mov    %al,-0x1d(%rbp)
ffffffff80001843:	f6 45 e3 01          	testb  $0x1,-0x1d(%rbp)
ffffffff80001847:	74 06                	je     ffffffff8000184f <kobject_try_retain+0x6f>
ffffffff80001849:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
ffffffff8000184d:	eb 06                	jmp    ffffffff80001855 <kobject_try_retain+0x75>
ffffffff8000184f:	eb b8                	jmp    ffffffff80001809 <kobject_try_retain+0x29>
ffffffff80001851:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff80001855:	8a 45 ff             	mov    -0x1(%rbp),%al
ffffffff80001858:	24 01                	and    $0x1,%al
ffffffff8000185a:	48 83 c4 28          	add    $0x28,%rsp
ffffffff8000185e:	5d                   	pop    %rbp
ffffffff8000185f:	c3                   	ret

ffffffff80001860 <kobject_release>:
ffffffff80001860:	55                   	push   %rbp
ffffffff80001861:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001864:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80001868:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000186c:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80001871:	75 02                	jne    ffffffff80001875 <kobject_release+0x15>
ffffffff80001873:	eb 43                	jmp    ffffffff800018b8 <kobject_release+0x58>
ffffffff80001875:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
ffffffff80001879:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%rbp)
ffffffff80001880:	8b 4d f0             	mov    -0x10(%rbp),%ecx
ffffffff80001883:	89 c8                	mov    %ecx,%eax
ffffffff80001885:	f7 d8                	neg    %eax
ffffffff80001887:	f0 0f c1 42 04       	lock xadd %eax,0x4(%rdx)
ffffffff8000188c:	29 c8                	sub    %ecx,%eax
ffffffff8000188e:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80001891:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80001894:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80001897:	83 7d f4 00          	cmpl   $0x0,-0xc(%rbp)
ffffffff8000189b:	75 1b                	jne    ffffffff800018b8 <kobject_release+0x58>
ffffffff8000189d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800018a1:	48 83 78 08 00       	cmpq   $0x0,0x8(%rax)
ffffffff800018a6:	74 0e                	je     ffffffff800018b6 <kobject_release+0x56>
ffffffff800018a8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800018ac:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff800018b0:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800018b4:	ff d0                	call   *%rax
ffffffff800018b6:	eb 00                	jmp    ffffffff800018b8 <kobject_release+0x58>
ffffffff800018b8:	48 83 c4 20          	add    $0x20,%rsp
ffffffff800018bc:	5d                   	pop    %rbp
ffffffff800018bd:	c3                   	ret
ffffffff800018be:	cc                   	int3
ffffffff800018bf:	cc                   	int3

ffffffff800018c0 <handle_table_init>:
ffffffff800018c0:	55                   	push   %rbp
ffffffff800018c1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800018c4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800018c8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800018cc:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff800018d1:	75 05                	jne    ffffffff800018d8 <handle_table_init+0x18>
ffffffff800018d3:	e9 8a 00 00 00       	jmp    ffffffff80001962 <handle_table_init+0xa2>
ffffffff800018d8:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800018dc:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff800018e3:	e8 88 00 00 00       	call   ffffffff80001970 <spinlock_init>
ffffffff800018e8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800018ec:	c6 80 08 40 00 00 00 	movb   $0x0,0x4008(%rax)
ffffffff800018f3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
ffffffff800018fa:	81 7d f4 00 04 00 00 	cmpl   $0x400,-0xc(%rbp)
ffffffff80001901:	7d 5f                	jge    ffffffff80001962 <handle_table_init+0xa2>
ffffffff80001903:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001907:	48 63 4d f4          	movslq -0xc(%rbp),%rcx
ffffffff8000190b:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff8000190f:	48 01 c8             	add    %rcx,%rax
ffffffff80001912:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
ffffffff80001919:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000191d:	48 63 4d f4          	movslq -0xc(%rbp),%rcx
ffffffff80001921:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001925:	48 01 c8             	add    %rcx,%rax
ffffffff80001928:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%rax)
ffffffff8000192f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001933:	48 63 4d f4          	movslq -0xc(%rbp),%rcx
ffffffff80001937:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff8000193b:	48 01 c8             	add    %rcx,%rax
ffffffff8000193e:	66 c7 40 0c 00 00    	movw   $0x0,0xc(%rax)
ffffffff80001944:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80001948:	48 63 4d f4          	movslq -0xc(%rbp),%rcx
ffffffff8000194c:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001950:	48 01 c8             	add    %rcx,%rax
ffffffff80001953:	c6 40 0e 00          	movb   $0x0,0xe(%rax)
ffffffff80001957:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff8000195a:	83 c0 01             	add    $0x1,%eax
ffffffff8000195d:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80001960:	eb 98                	jmp    ffffffff800018fa <handle_table_init+0x3a>
ffffffff80001962:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80001966:	5d                   	pop    %rbp
ffffffff80001967:	c3                   	ret
ffffffff80001968:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000196f:	00 

ffffffff80001970 <spinlock_init>:
ffffffff80001970:	55                   	push   %rbp
ffffffff80001971:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001974:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80001978:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000197c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80001980:	31 c0                	xor    %eax,%eax
ffffffff80001982:	31 f6                	xor    %esi,%esi
ffffffff80001984:	e8 f7 07 00 00       	call   ffffffff80002180 <atomic_store_u32>
ffffffff80001989:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000198d:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80001991:	31 c0                	xor    %eax,%eax
ffffffff80001993:	31 f6                	xor    %esi,%esi
ffffffff80001995:	e8 e6 07 00 00       	call   ffffffff80002180 <atomic_store_u32>
ffffffff8000199a:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000199e:	5d                   	pop    %rbp
ffffffff8000199f:	c3                   	ret

ffffffff800019a0 <handle_create>:
ffffffff800019a0:	55                   	push   %rbp
ffffffff800019a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800019a4:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff800019a8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800019ac:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff800019b0:	89 55 e4             	mov    %edx,-0x1c(%rbp)
ffffffff800019b3:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800019b8:	74 07                	je     ffffffff800019c1 <handle_create+0x21>
ffffffff800019ba:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff800019bf:	75 0c                	jne    ffffffff800019cd <handle_create+0x2d>
ffffffff800019c1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff800019c8:	e9 6d 01 00 00       	jmp    ffffffff80001b3a <handle_create+0x19a>
ffffffff800019cd:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800019d1:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff800019d8:	e8 73 01 00 00       	call   ffffffff80001b50 <spinlock_acquire_irqsave>
ffffffff800019dd:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800019e1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800019e5:	f6 80 08 40 00 00 01 	testb  $0x1,0x4008(%rax)
ffffffff800019ec:	74 20                	je     ffffffff80001a0e <handle_create+0x6e>
ffffffff800019ee:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800019f2:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff800019f9:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff800019fd:	e8 7e 01 00 00       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001a02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001a09:	e9 2c 01 00 00       	jmp    ffffffff80001b3a <handle_create+0x19a>
ffffffff80001a0e:	66 c7 45 d6 01 00    	movw   $0x1,-0x2a(%rbp)
ffffffff80001a14:	0f b7 45 d6          	movzwl -0x2a(%rbp),%eax
ffffffff80001a18:	3d 00 04 00 00       	cmp    $0x400,%eax
ffffffff80001a1d:	0f 8d fc 00 00 00    	jge    ffffffff80001b1f <handle_create+0x17f>
ffffffff80001a23:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001a27:	0f b7 4d d6          	movzwl -0x2a(%rbp),%ecx
ffffffff80001a2b:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001a2f:	48 01 c8             	add    %rcx,%rax
ffffffff80001a32:	f6 40 0e 01          	testb  $0x1,0xe(%rax)
ffffffff80001a36:	0f 85 d0 00 00 00    	jne    ffffffff80001b0c <handle_create+0x16c>
ffffffff80001a3c:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80001a40:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001a44:	0f b7 55 d6          	movzwl -0x2a(%rbp),%edx
ffffffff80001a48:	48 c1 e2 04          	shl    $0x4,%rdx
ffffffff80001a4c:	48 01 d0             	add    %rdx,%rax
ffffffff80001a4f:	48 89 08             	mov    %rcx,(%rax)
ffffffff80001a52:	8b 4d e4             	mov    -0x1c(%rbp),%ecx
ffffffff80001a55:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001a59:	0f b7 55 d6          	movzwl -0x2a(%rbp),%edx
ffffffff80001a5d:	48 c1 e2 04          	shl    $0x4,%rdx
ffffffff80001a61:	48 01 d0             	add    %rdx,%rax
ffffffff80001a64:	89 48 08             	mov    %ecx,0x8(%rax)
ffffffff80001a67:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001a6b:	0f b7 4d d6          	movzwl -0x2a(%rbp),%ecx
ffffffff80001a6f:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001a73:	48 01 c8             	add    %rcx,%rax
ffffffff80001a76:	c6 40 0e 01          	movb   $0x1,0xe(%rax)
ffffffff80001a7a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001a7e:	0f b7 4d d6          	movzwl -0x2a(%rbp),%ecx
ffffffff80001a82:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001a86:	48 01 c8             	add    %rcx,%rax
ffffffff80001a89:	66 8b 48 0c          	mov    0xc(%rax),%cx
ffffffff80001a8d:	66 83 c1 01          	add    $0x1,%cx
ffffffff80001a91:	66 89 48 0c          	mov    %cx,0xc(%rax)
ffffffff80001a95:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001a99:	0f b7 4d d6          	movzwl -0x2a(%rbp),%ecx
ffffffff80001a9d:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001aa1:	48 01 c8             	add    %rcx,%rax
ffffffff80001aa4:	0f b7 40 0c          	movzwl 0xc(%rax),%eax
ffffffff80001aa8:	83 f8 00             	cmp    $0x0,%eax
ffffffff80001aab:	75 15                	jne    ffffffff80001ac2 <handle_create+0x122>
ffffffff80001aad:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001ab1:	0f b7 4d d6          	movzwl -0x2a(%rbp),%ecx
ffffffff80001ab5:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001ab9:	48 01 c8             	add    %rcx,%rax
ffffffff80001abc:	66 c7 40 0c 01 00    	movw   $0x1,0xc(%rax)
ffffffff80001ac2:	66 8b 4d d6          	mov    -0x2a(%rbp),%cx
ffffffff80001ac6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001aca:	0f b7 55 d6          	movzwl -0x2a(%rbp),%edx
ffffffff80001ace:	48 c1 e2 04          	shl    $0x4,%rdx
ffffffff80001ad2:	48 01 d0             	add    %rdx,%rax
ffffffff80001ad5:	66 8b 40 0c          	mov    0xc(%rax),%ax
ffffffff80001ad9:	0f b7 f9             	movzwl %cx,%edi
ffffffff80001adc:	0f b7 f0             	movzwl %ax,%esi
ffffffff80001adf:	e8 cc 00 00 00       	call   ffffffff80001bb0 <make_handle>
ffffffff80001ae4:	89 45 d0             	mov    %eax,-0x30(%rbp)
ffffffff80001ae7:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80001aeb:	e8 b0 fc ff ff       	call   ffffffff800017a0 <kobject_retain>
ffffffff80001af0:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001af4:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001afb:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001aff:	e8 7c 00 00 00       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001b04:	8b 45 d0             	mov    -0x30(%rbp),%eax
ffffffff80001b07:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff80001b0a:	eb 2e                	jmp    ffffffff80001b3a <handle_create+0x19a>
ffffffff80001b0c:	eb 00                	jmp    ffffffff80001b0e <handle_create+0x16e>
ffffffff80001b0e:	66 8b 45 d6          	mov    -0x2a(%rbp),%ax
ffffffff80001b12:	66 83 c0 01          	add    $0x1,%ax
ffffffff80001b16:	66 89 45 d6          	mov    %ax,-0x2a(%rbp)
ffffffff80001b1a:	e9 f5 fe ff ff       	jmp    ffffffff80001a14 <handle_create+0x74>
ffffffff80001b1f:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001b23:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001b2a:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001b2e:	e8 4d 00 00 00       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001b33:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001b3a:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80001b3d:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80001b41:	5d                   	pop    %rbp
ffffffff80001b42:	c3                   	ret
ffffffff80001b43:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80001b4a:	84 00 00 00 00 00 

ffffffff80001b50 <spinlock_acquire_irqsave>:
ffffffff80001b50:	55                   	push   %rbp
ffffffff80001b51:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001b54:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80001b58:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80001b5c:	e8 4f 06 00 00       	call   ffffffff800021b0 <spinlock_irq_save>
ffffffff80001b61:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80001b65:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80001b69:	e8 62 06 00 00       	call   ffffffff800021d0 <spinlock_acquire>
ffffffff80001b6e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001b72:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80001b76:	5d                   	pop    %rbp
ffffffff80001b77:	c3                   	ret
ffffffff80001b78:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff80001b7f:	00 

ffffffff80001b80 <spinlock_release_irqrestore>:
ffffffff80001b80:	55                   	push   %rbp
ffffffff80001b81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001b84:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80001b88:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80001b8c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80001b90:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80001b94:	e8 d7 06 00 00       	call   ffffffff80002270 <spinlock_release>
ffffffff80001b99:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001b9d:	e8 fe 06 00 00       	call   ffffffff800022a0 <spinlock_irq_restore>
ffffffff80001ba2:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80001ba6:	5d                   	pop    %rbp
ffffffff80001ba7:	c3                   	ret
ffffffff80001ba8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff80001baf:	00 

ffffffff80001bb0 <make_handle>:
ffffffff80001bb0:	55                   	push   %rbp
ffffffff80001bb1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001bb4:	48 83 ec 04          	sub    $0x4,%rsp
ffffffff80001bb8:	66 89 f0             	mov    %si,%ax
ffffffff80001bbb:	66 89 f9             	mov    %di,%cx
ffffffff80001bbe:	66 89 4d fe          	mov    %cx,-0x2(%rbp)
ffffffff80001bc2:	66 89 45 fc          	mov    %ax,-0x4(%rbp)
ffffffff80001bc6:	0f b7 45 fc          	movzwl -0x4(%rbp),%eax
ffffffff80001bca:	c1 e0 10             	shl    $0x10,%eax
ffffffff80001bcd:	0f b7 4d fe          	movzwl -0x2(%rbp),%ecx
ffffffff80001bd1:	09 c8                	or     %ecx,%eax
ffffffff80001bd3:	48 83 c4 04          	add    $0x4,%rsp
ffffffff80001bd7:	5d                   	pop    %rbp
ffffffff80001bd8:	c3                   	ret
ffffffff80001bd9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80001be0 <handle_duplicate>:
ffffffff80001be0:	55                   	push   %rbp
ffffffff80001be1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001be4:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80001be8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80001bec:	89 75 ec             	mov    %esi,-0x14(%rbp)
ffffffff80001bef:	89 55 e8             	mov    %edx,-0x18(%rbp)
ffffffff80001bf2:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80001bf7:	74 06                	je     ffffffff80001bff <handle_duplicate+0x1f>
ffffffff80001bf9:	83 7d ec 00          	cmpl   $0x0,-0x14(%rbp)
ffffffff80001bfd:	75 0c                	jne    ffffffff80001c0b <handle_duplicate+0x2b>
ffffffff80001bff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001c06:	e9 5b 02 00 00       	jmp    ffffffff80001e66 <handle_duplicate+0x286>
ffffffff80001c0b:	8b 7d ec             	mov    -0x14(%rbp),%edi
ffffffff80001c0e:	e8 5d 02 00 00       	call   ffffffff80001e70 <get_index>
ffffffff80001c13:	66 89 45 e6          	mov    %ax,-0x1a(%rbp)
ffffffff80001c17:	8b 7d ec             	mov    -0x14(%rbp),%edi
ffffffff80001c1a:	e8 71 02 00 00       	call   ffffffff80001e90 <get_generation>
ffffffff80001c1f:	66 89 45 e4          	mov    %ax,-0x1c(%rbp)
ffffffff80001c23:	0f b7 45 e6          	movzwl -0x1a(%rbp),%eax
ffffffff80001c27:	83 f8 00             	cmp    $0x0,%eax
ffffffff80001c2a:	74 0b                	je     ffffffff80001c37 <handle_duplicate+0x57>
ffffffff80001c2c:	0f b7 45 e6          	movzwl -0x1a(%rbp),%eax
ffffffff80001c30:	3d 00 04 00 00       	cmp    $0x400,%eax
ffffffff80001c35:	7c 0c                	jl     ffffffff80001c43 <handle_duplicate+0x63>
ffffffff80001c37:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001c3e:	e9 23 02 00 00       	jmp    ffffffff80001e66 <handle_duplicate+0x286>
ffffffff80001c43:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001c47:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001c4e:	e8 fd fe ff ff       	call   ffffffff80001b50 <spinlock_acquire_irqsave>
ffffffff80001c53:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80001c57:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001c5b:	f6 80 08 40 00 00 01 	testb  $0x1,0x4008(%rax)
ffffffff80001c62:	74 20                	je     ffffffff80001c84 <handle_duplicate+0xa4>
ffffffff80001c64:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001c68:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001c6f:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001c73:	e8 08 ff ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001c78:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001c7f:	e9 e2 01 00 00       	jmp    ffffffff80001e66 <handle_duplicate+0x286>
ffffffff80001c84:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001c88:	0f b7 4d e6          	movzwl -0x1a(%rbp),%ecx
ffffffff80001c8c:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001c90:	48 01 c8             	add    %rcx,%rax
ffffffff80001c93:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80001c97:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001c9b:	f6 40 0e 01          	testb  $0x1,0xe(%rax)
ffffffff80001c9f:	74 10                	je     ffffffff80001cb1 <handle_duplicate+0xd1>
ffffffff80001ca1:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001ca5:	0f b7 40 0c          	movzwl 0xc(%rax),%eax
ffffffff80001ca9:	0f b7 4d e4          	movzwl -0x1c(%rbp),%ecx
ffffffff80001cad:	39 c8                	cmp    %ecx,%eax
ffffffff80001caf:	74 20                	je     ffffffff80001cd1 <handle_duplicate+0xf1>
ffffffff80001cb1:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001cb5:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001cbc:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001cc0:	e8 bb fe ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001cc5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001ccc:	e9 95 01 00 00       	jmp    ffffffff80001e66 <handle_duplicate+0x286>
ffffffff80001cd1:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001cd5:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff80001cd8:	83 e0 08             	and    $0x8,%eax
ffffffff80001cdb:	83 f8 00             	cmp    $0x0,%eax
ffffffff80001cde:	75 20                	jne    ffffffff80001d00 <handle_duplicate+0x120>
ffffffff80001ce0:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001ce4:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001ceb:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001cef:	e8 8c fe ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001cf4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001cfb:	e9 66 01 00 00       	jmp    ffffffff80001e66 <handle_duplicate+0x286>
ffffffff80001d00:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001d04:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff80001d07:	23 45 e8             	and    -0x18(%rbp),%eax
ffffffff80001d0a:	3b 45 e8             	cmp    -0x18(%rbp),%eax
ffffffff80001d0d:	74 20                	je     ffffffff80001d2f <handle_duplicate+0x14f>
ffffffff80001d0f:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001d13:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001d1a:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001d1e:	e8 5d fe ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001d23:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001d2a:	e9 37 01 00 00       	jmp    ffffffff80001e66 <handle_duplicate+0x286>
ffffffff80001d2f:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001d33:	48 8b 00             	mov    (%rax),%rax
ffffffff80001d36:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80001d3a:	66 c7 45 c6 01 00    	movw   $0x1,-0x3a(%rbp)
ffffffff80001d40:	0f b7 45 c6          	movzwl -0x3a(%rbp),%eax
ffffffff80001d44:	3d 00 04 00 00       	cmp    $0x400,%eax
ffffffff80001d49:	0f 8d fc 00 00 00    	jge    ffffffff80001e4b <handle_duplicate+0x26b>
ffffffff80001d4f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001d53:	0f b7 4d c6          	movzwl -0x3a(%rbp),%ecx
ffffffff80001d57:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001d5b:	48 01 c8             	add    %rcx,%rax
ffffffff80001d5e:	f6 40 0e 01          	testb  $0x1,0xe(%rax)
ffffffff80001d62:	0f 85 d0 00 00 00    	jne    ffffffff80001e38 <handle_duplicate+0x258>
ffffffff80001d68:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff80001d6c:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001d70:	0f b7 55 c6          	movzwl -0x3a(%rbp),%edx
ffffffff80001d74:	48 c1 e2 04          	shl    $0x4,%rdx
ffffffff80001d78:	48 01 d0             	add    %rdx,%rax
ffffffff80001d7b:	48 89 08             	mov    %rcx,(%rax)
ffffffff80001d7e:	8b 4d e8             	mov    -0x18(%rbp),%ecx
ffffffff80001d81:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001d85:	0f b7 55 c6          	movzwl -0x3a(%rbp),%edx
ffffffff80001d89:	48 c1 e2 04          	shl    $0x4,%rdx
ffffffff80001d8d:	48 01 d0             	add    %rdx,%rax
ffffffff80001d90:	89 48 08             	mov    %ecx,0x8(%rax)
ffffffff80001d93:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001d97:	0f b7 4d c6          	movzwl -0x3a(%rbp),%ecx
ffffffff80001d9b:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001d9f:	48 01 c8             	add    %rcx,%rax
ffffffff80001da2:	c6 40 0e 01          	movb   $0x1,0xe(%rax)
ffffffff80001da6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001daa:	0f b7 4d c6          	movzwl -0x3a(%rbp),%ecx
ffffffff80001dae:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001db2:	48 01 c8             	add    %rcx,%rax
ffffffff80001db5:	66 8b 48 0c          	mov    0xc(%rax),%cx
ffffffff80001db9:	66 83 c1 01          	add    $0x1,%cx
ffffffff80001dbd:	66 89 48 0c          	mov    %cx,0xc(%rax)
ffffffff80001dc1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001dc5:	0f b7 4d c6          	movzwl -0x3a(%rbp),%ecx
ffffffff80001dc9:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001dcd:	48 01 c8             	add    %rcx,%rax
ffffffff80001dd0:	0f b7 40 0c          	movzwl 0xc(%rax),%eax
ffffffff80001dd4:	83 f8 00             	cmp    $0x0,%eax
ffffffff80001dd7:	75 15                	jne    ffffffff80001dee <handle_duplicate+0x20e>
ffffffff80001dd9:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001ddd:	0f b7 4d c6          	movzwl -0x3a(%rbp),%ecx
ffffffff80001de1:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001de5:	48 01 c8             	add    %rcx,%rax
ffffffff80001de8:	66 c7 40 0c 01 00    	movw   $0x1,0xc(%rax)
ffffffff80001dee:	66 8b 4d c6          	mov    -0x3a(%rbp),%cx
ffffffff80001df2:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001df6:	0f b7 55 c6          	movzwl -0x3a(%rbp),%edx
ffffffff80001dfa:	48 c1 e2 04          	shl    $0x4,%rdx
ffffffff80001dfe:	48 01 d0             	add    %rdx,%rax
ffffffff80001e01:	66 8b 40 0c          	mov    0xc(%rax),%ax
ffffffff80001e05:	0f b7 f9             	movzwl %cx,%edi
ffffffff80001e08:	0f b7 f0             	movzwl %ax,%esi
ffffffff80001e0b:	e8 a0 fd ff ff       	call   ffffffff80001bb0 <make_handle>
ffffffff80001e10:	89 45 c0             	mov    %eax,-0x40(%rbp)
ffffffff80001e13:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff80001e17:	e8 84 f9 ff ff       	call   ffffffff800017a0 <kobject_retain>
ffffffff80001e1c:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001e20:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001e27:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001e2b:	e8 50 fd ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001e30:	8b 45 c0             	mov    -0x40(%rbp),%eax
ffffffff80001e33:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff80001e36:	eb 2e                	jmp    ffffffff80001e66 <handle_duplicate+0x286>
ffffffff80001e38:	eb 00                	jmp    ffffffff80001e3a <handle_duplicate+0x25a>
ffffffff80001e3a:	66 8b 45 c6          	mov    -0x3a(%rbp),%ax
ffffffff80001e3e:	66 83 c0 01          	add    $0x1,%ax
ffffffff80001e42:	66 89 45 c6          	mov    %ax,-0x3a(%rbp)
ffffffff80001e46:	e9 f5 fe ff ff       	jmp    ffffffff80001d40 <handle_duplicate+0x160>
ffffffff80001e4b:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001e4f:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001e56:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001e5a:	e8 21 fd ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001e5f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80001e66:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80001e69:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80001e6d:	5d                   	pop    %rbp
ffffffff80001e6e:	c3                   	ret
ffffffff80001e6f:	90                   	nop

ffffffff80001e70 <get_index>:
ffffffff80001e70:	55                   	push   %rbp
ffffffff80001e71:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001e74:	48 83 ec 04          	sub    $0x4,%rsp
ffffffff80001e78:	89 7d fc             	mov    %edi,-0x4(%rbp)
ffffffff80001e7b:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80001e7e:	25 ff ff 00 00       	and    $0xffff,%eax
ffffffff80001e83:	48 83 c4 04          	add    $0x4,%rsp
ffffffff80001e87:	5d                   	pop    %rbp
ffffffff80001e88:	c3                   	ret
ffffffff80001e89:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80001e90 <get_generation>:
ffffffff80001e90:	55                   	push   %rbp
ffffffff80001e91:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001e94:	48 83 ec 04          	sub    $0x4,%rsp
ffffffff80001e98:	89 7d fc             	mov    %edi,-0x4(%rbp)
ffffffff80001e9b:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80001e9e:	c1 e8 10             	shr    $0x10,%eax
ffffffff80001ea1:	25 ff ff 00 00       	and    $0xffff,%eax
ffffffff80001ea6:	48 83 c4 04          	add    $0x4,%rsp
ffffffff80001eaa:	5d                   	pop    %rbp
ffffffff80001eab:	c3                   	ret
ffffffff80001eac:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80001eb0 <handle_lookup>:
ffffffff80001eb0:	55                   	push   %rbp
ffffffff80001eb1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80001eb4:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80001eb8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80001ebc:	89 75 ec             	mov    %esi,-0x14(%rbp)
ffffffff80001ebf:	89 55 e8             	mov    %edx,-0x18(%rbp)
ffffffff80001ec2:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80001ec7:	74 06                	je     ffffffff80001ecf <handle_lookup+0x1f>
ffffffff80001ec9:	83 7d ec 00          	cmpl   $0x0,-0x14(%rbp)
ffffffff80001ecd:	75 0d                	jne    ffffffff80001edc <handle_lookup+0x2c>
ffffffff80001ecf:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80001ed6:	00 
ffffffff80001ed7:	e9 64 01 00 00       	jmp    ffffffff80002040 <handle_lookup+0x190>
ffffffff80001edc:	8b 7d ec             	mov    -0x14(%rbp),%edi
ffffffff80001edf:	e8 8c ff ff ff       	call   ffffffff80001e70 <get_index>
ffffffff80001ee4:	66 89 45 e6          	mov    %ax,-0x1a(%rbp)
ffffffff80001ee8:	8b 7d ec             	mov    -0x14(%rbp),%edi
ffffffff80001eeb:	e8 a0 ff ff ff       	call   ffffffff80001e90 <get_generation>
ffffffff80001ef0:	66 89 45 e4          	mov    %ax,-0x1c(%rbp)
ffffffff80001ef4:	0f b7 45 e6          	movzwl -0x1a(%rbp),%eax
ffffffff80001ef8:	83 f8 00             	cmp    $0x0,%eax
ffffffff80001efb:	74 0b                	je     ffffffff80001f08 <handle_lookup+0x58>
ffffffff80001efd:	0f b7 45 e6          	movzwl -0x1a(%rbp),%eax
ffffffff80001f01:	3d 00 04 00 00       	cmp    $0x400,%eax
ffffffff80001f06:	7c 0d                	jl     ffffffff80001f15 <handle_lookup+0x65>
ffffffff80001f08:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80001f0f:	00 
ffffffff80001f10:	e9 2b 01 00 00       	jmp    ffffffff80002040 <handle_lookup+0x190>
ffffffff80001f15:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001f19:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001f20:	e8 2b fc ff ff       	call   ffffffff80001b50 <spinlock_acquire_irqsave>
ffffffff80001f25:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80001f29:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80001f2d:	0f b7 4d e6          	movzwl -0x1a(%rbp),%ecx
ffffffff80001f31:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80001f35:	48 01 c8             	add    %rcx,%rax
ffffffff80001f38:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80001f3c:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001f40:	f6 40 0e 01          	testb  $0x1,0xe(%rax)
ffffffff80001f44:	74 10                	je     ffffffff80001f56 <handle_lookup+0xa6>
ffffffff80001f46:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001f4a:	0f b7 40 0c          	movzwl 0xc(%rax),%eax
ffffffff80001f4e:	0f b7 4d e4          	movzwl -0x1c(%rbp),%ecx
ffffffff80001f52:	39 c8                	cmp    %ecx,%eax
ffffffff80001f54:	74 2d                	je     ffffffff80001f83 <handle_lookup+0xd3>
ffffffff80001f56:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001f5a:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001f61:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001f65:	e8 16 fc ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001f6a:	48 c7 c7 4b b4 00 80 	mov    $0xffffffff8000b44b,%rdi
ffffffff80001f71:	e8 fa f0 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80001f76:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80001f7d:	00 
ffffffff80001f7e:	e9 bd 00 00 00       	jmp    ffffffff80002040 <handle_lookup+0x190>
ffffffff80001f83:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001f87:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff80001f8a:	23 45 e8             	and    -0x18(%rbp),%eax
ffffffff80001f8d:	3b 45 e8             	cmp    -0x18(%rbp),%eax
ffffffff80001f90:	74 5a                	je     ffffffff80001fec <handle_lookup+0x13c>
ffffffff80001f92:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80001f96:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80001f9d:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80001fa1:	e8 da fb ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80001fa6:	48 c7 c7 e5 b8 00 80 	mov    $0xffffffff8000b8e5,%rdi
ffffffff80001fad:	e8 be f0 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80001fb2:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001fb6:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff80001fb9:	89 c7                	mov    %eax,%edi
ffffffff80001fbb:	e8 e0 ef ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80001fc0:	48 c7 c7 ca b4 00 80 	mov    $0xffffffff8000b4ca,%rdi
ffffffff80001fc7:	e8 a4 f0 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80001fcc:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80001fcf:	89 c7                	mov    %eax,%edi
ffffffff80001fd1:	e8 ca ef ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80001fd6:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff80001fdd:	e8 8e f0 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80001fe2:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80001fe9:	00 
ffffffff80001fea:	eb 54                	jmp    ffffffff80002040 <handle_lookup+0x190>
ffffffff80001fec:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80001ff0:	48 8b 00             	mov    (%rax),%rax
ffffffff80001ff3:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80001ff7:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff80001ffb:	e8 e0 f7 ff ff       	call   ffffffff800017e0 <kobject_try_retain>
ffffffff80002000:	a8 01                	test   $0x1,%al
ffffffff80002002:	75 02                	jne    ffffffff80002006 <handle_lookup+0x156>
ffffffff80002004:	eb 1e                	jmp    ffffffff80002024 <handle_lookup+0x174>
ffffffff80002006:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000200a:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80002011:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80002015:	e8 66 fb ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff8000201a:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff8000201e:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80002022:	eb 1c                	jmp    ffffffff80002040 <handle_lookup+0x190>
ffffffff80002024:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80002028:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff8000202f:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80002033:	e8 48 fb ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80002038:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000203f:	00 
ffffffff80002040:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002044:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80002048:	5d                   	pop    %rbp
ffffffff80002049:	c3                   	ret
ffffffff8000204a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

ffffffff80002050 <handle_close>:
ffffffff80002050:	55                   	push   %rbp
ffffffff80002051:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002054:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80002058:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000205c:	89 75 ec             	mov    %esi,-0x14(%rbp)
ffffffff8000205f:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80002064:	74 06                	je     ffffffff8000206c <handle_close+0x1c>
ffffffff80002066:	83 7d ec 00          	cmpl   $0x0,-0x14(%rbp)
ffffffff8000206a:	75 09                	jne    ffffffff80002075 <handle_close+0x25>
ffffffff8000206c:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff80002070:	e9 f8 00 00 00       	jmp    ffffffff8000216d <handle_close+0x11d>
ffffffff80002075:	8b 7d ec             	mov    -0x14(%rbp),%edi
ffffffff80002078:	e8 f3 fd ff ff       	call   ffffffff80001e70 <get_index>
ffffffff8000207d:	66 89 45 ea          	mov    %ax,-0x16(%rbp)
ffffffff80002081:	8b 7d ec             	mov    -0x14(%rbp),%edi
ffffffff80002084:	e8 07 fe ff ff       	call   ffffffff80001e90 <get_generation>
ffffffff80002089:	66 89 45 e8          	mov    %ax,-0x18(%rbp)
ffffffff8000208d:	0f b7 45 ea          	movzwl -0x16(%rbp),%eax
ffffffff80002091:	83 f8 00             	cmp    $0x0,%eax
ffffffff80002094:	74 0b                	je     ffffffff800020a1 <handle_close+0x51>
ffffffff80002096:	0f b7 45 ea          	movzwl -0x16(%rbp),%eax
ffffffff8000209a:	3d 00 04 00 00       	cmp    $0x400,%eax
ffffffff8000209f:	7c 09                	jl     ffffffff800020aa <handle_close+0x5a>
ffffffff800020a1:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff800020a5:	e9 c3 00 00 00       	jmp    ffffffff8000216d <handle_close+0x11d>
ffffffff800020aa:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800020ae:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff800020b5:	e8 96 fa ff ff       	call   ffffffff80001b50 <spinlock_acquire_irqsave>
ffffffff800020ba:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800020be:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800020c2:	0f b7 4d ea          	movzwl -0x16(%rbp),%ecx
ffffffff800020c6:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff800020ca:	48 01 c8             	add    %rcx,%rax
ffffffff800020cd:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800020d1:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800020d5:	f6 40 0e 01          	testb  $0x1,0xe(%rax)
ffffffff800020d9:	74 10                	je     ffffffff800020eb <handle_close+0x9b>
ffffffff800020db:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800020df:	0f b7 40 0c          	movzwl 0xc(%rax),%eax
ffffffff800020e3:	0f b7 4d e8          	movzwl -0x18(%rbp),%ecx
ffffffff800020e7:	39 c8                	cmp    %ecx,%eax
ffffffff800020e9:	74 1a                	je     ffffffff80002105 <handle_close+0xb5>
ffffffff800020eb:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800020ef:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff800020f6:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff800020fa:	e8 81 fa ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff800020ff:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff80002103:	eb 68                	jmp    ffffffff8000216d <handle_close+0x11d>
ffffffff80002105:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002109:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff8000210c:	83 e0 20             	and    $0x20,%eax
ffffffff8000210f:	83 f8 00             	cmp    $0x0,%eax
ffffffff80002112:	75 1a                	jne    ffffffff8000212e <handle_close+0xde>
ffffffff80002114:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80002118:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff8000211f:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff80002123:	e8 58 fa ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80002128:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff8000212c:	eb 3f                	jmp    ffffffff8000216d <handle_close+0x11d>
ffffffff8000212e:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002132:	48 8b 00             	mov    (%rax),%rax
ffffffff80002135:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80002139:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000213d:	c6 40 0e 00          	movb   $0x0,0xe(%rax)
ffffffff80002141:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002145:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
ffffffff8000214c:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80002150:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80002157:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff8000215b:	e8 20 fa ff ff       	call   ffffffff80001b80 <spinlock_release_irqrestore>
ffffffff80002160:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff80002164:	e8 f7 f6 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80002169:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
ffffffff8000216d:	8a 45 ff             	mov    -0x1(%rbp),%al
ffffffff80002170:	24 01                	and    $0x1,%al
ffffffff80002172:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80002176:	5d                   	pop    %rbp
ffffffff80002177:	c3                   	ret
ffffffff80002178:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000217f:	00 

ffffffff80002180 <atomic_store_u32>:
ffffffff80002180:	55                   	push   %rbp
ffffffff80002181:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002184:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002188:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000218c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000218f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002193:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff80002196:	89 4d f0             	mov    %ecx,-0x10(%rbp)
ffffffff80002199:	8b 4d f0             	mov    -0x10(%rbp),%ecx
ffffffff8000219c:	89 08                	mov    %ecx,(%rax)
ffffffff8000219e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800021a2:	5d                   	pop    %rbp
ffffffff800021a3:	c3                   	ret
ffffffff800021a4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800021ab:	00 00 00 00 00 

ffffffff800021b0 <spinlock_irq_save>:
ffffffff800021b0:	55                   	push   %rbp
ffffffff800021b1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800021b4:	50                   	push   %rax
ffffffff800021b5:	9c                   	pushf
ffffffff800021b6:	58                   	pop    %rax
ffffffff800021b7:	fa                   	cli
ffffffff800021b8:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800021bc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800021c0:	48 83 c4 08          	add    $0x8,%rsp
ffffffff800021c4:	5d                   	pop    %rbp
ffffffff800021c5:	c3                   	ret
ffffffff800021c6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff800021cd:	00 00 00 

ffffffff800021d0 <spinlock_acquire>:
ffffffff800021d0:	55                   	push   %rbp
ffffffff800021d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800021d4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800021d8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800021dc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800021e0:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff800021e5:	e8 26 00 00 00       	call   ffffffff80002210 <atomic_fetch_add_u32>
ffffffff800021ea:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff800021ed:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800021f1:	48 83 c7 04          	add    $0x4,%rdi
ffffffff800021f5:	e8 46 00 00 00       	call   ffffffff80002240 <atomic_load_u32>
ffffffff800021fa:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff800021fd:	74 07                	je     ffffffff80002206 <spinlock_acquire+0x36>
ffffffff800021ff:	e8 5c 00 00 00       	call   ffffffff80002260 <cpu_relax>
ffffffff80002204:	eb e7                	jmp    ffffffff800021ed <spinlock_acquire+0x1d>
ffffffff80002206:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000220a:	5d                   	pop    %rbp
ffffffff8000220b:	c3                   	ret
ffffffff8000220c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80002210 <atomic_fetch_add_u32>:
ffffffff80002210:	55                   	push   %rbp
ffffffff80002211:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002214:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80002218:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000221c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000221f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80002223:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80002226:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80002229:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff8000222c:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80002230:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80002233:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80002236:	48 83 c4 18          	add    $0x18,%rsp
ffffffff8000223a:	5d                   	pop    %rbp
ffffffff8000223b:	c3                   	ret
ffffffff8000223c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80002240 <atomic_load_u32>:
ffffffff80002240:	55                   	push   %rbp
ffffffff80002241:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002244:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002248:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000224c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002250:	8b 00                	mov    (%rax),%eax
ffffffff80002252:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80002255:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80002258:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000225c:	5d                   	pop    %rbp
ffffffff8000225d:	c3                   	ret
ffffffff8000225e:	66 90                	xchg   %ax,%ax

ffffffff80002260 <cpu_relax>:
ffffffff80002260:	55                   	push   %rbp
ffffffff80002261:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002264:	f3 90                	pause
ffffffff80002266:	5d                   	pop    %rbp
ffffffff80002267:	c3                   	ret
ffffffff80002268:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000226f:	00 

ffffffff80002270 <spinlock_release>:
ffffffff80002270:	55                   	push   %rbp
ffffffff80002271:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002274:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002278:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000227c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002280:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80002284:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80002289:	e8 82 ff ff ff       	call   ffffffff80002210 <atomic_fetch_add_u32>
ffffffff8000228e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80002292:	5d                   	pop    %rbp
ffffffff80002293:	c3                   	ret
ffffffff80002294:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000229b:	00 00 00 00 00 

ffffffff800022a0 <spinlock_irq_restore>:
ffffffff800022a0:	55                   	push   %rbp
ffffffff800022a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800022a4:	50                   	push   %rax
ffffffff800022a5:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800022a9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800022ad:	50                   	push   %rax
ffffffff800022ae:	9d                   	popf
ffffffff800022af:	48 83 c4 08          	add    $0x8,%rsp
ffffffff800022b3:	5d                   	pop    %rbp
ffffffff800022b4:	c3                   	ret
ffffffff800022b5:	cc                   	int3
ffffffff800022b6:	cc                   	int3
ffffffff800022b7:	cc                   	int3
ffffffff800022b8:	cc                   	int3
ffffffff800022b9:	cc                   	int3
ffffffff800022ba:	cc                   	int3
ffffffff800022bb:	cc                   	int3
ffffffff800022bc:	cc                   	int3
ffffffff800022bd:	cc                   	int3
ffffffff800022be:	cc                   	int3
ffffffff800022bf:	cc                   	int3

ffffffff800022c0 <err_to_string>:
ffffffff800022c0:	55                   	push   %rbp
ffffffff800022c1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800022c4:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff800022c8:	89 7d f4             	mov    %edi,-0xc(%rbp)
ffffffff800022cb:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800022ce:	83 c0 0a             	add    $0xa,%eax
ffffffff800022d1:	89 c1                	mov    %eax,%ecx
ffffffff800022d3:	48 89 4d e8          	mov    %rcx,-0x18(%rbp)
ffffffff800022d7:	83 e8 0a             	sub    $0xa,%eax
ffffffff800022da:	77 7c                	ja     ffffffff80002358 <err_to_string+0x98>
ffffffff800022dc:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800022e0:	48 8b 04 c5 e0 c0 00 	mov    -0x7fff3f20(,%rax,8),%rax
ffffffff800022e7:	80 
ffffffff800022e8:	ff e0                	jmp    *%rax
ffffffff800022ea:	48 c7 45 f8 89 b8 00 	movq   $0xffffffff8000b889,-0x8(%rbp)
ffffffff800022f1:	80 
ffffffff800022f2:	eb 6c                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff800022f4:	48 c7 45 f8 90 b8 00 	movq   $0xffffffff8000b890,-0x8(%rbp)
ffffffff800022fb:	80 
ffffffff800022fc:	eb 62                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff800022fe:	48 c7 45 f8 e2 b1 00 	movq   $0xffffffff8000b1e2,-0x8(%rbp)
ffffffff80002305:	80 
ffffffff80002306:	eb 58                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff80002308:	48 c7 45 f8 4f b0 00 	movq   $0xffffffff8000b04f,-0x8(%rbp)
ffffffff8000230f:	80 
ffffffff80002310:	eb 4e                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff80002312:	48 c7 45 f8 d5 b0 00 	movq   $0xffffffff8000b0d5,-0x8(%rbp)
ffffffff80002319:	80 
ffffffff8000231a:	eb 44                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff8000231c:	48 c7 45 f8 52 b5 00 	movq   $0xffffffff8000b552,-0x8(%rbp)
ffffffff80002323:	80 
ffffffff80002324:	eb 3a                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff80002326:	48 c7 45 f8 1d c0 00 	movq   $0xffffffff8000c01d,-0x8(%rbp)
ffffffff8000232d:	80 
ffffffff8000232e:	eb 30                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff80002330:	48 c7 45 f8 82 b6 00 	movq   $0xffffffff8000b682,-0x8(%rbp)
ffffffff80002337:	80 
ffffffff80002338:	eb 26                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff8000233a:	48 c7 45 f8 82 bd 00 	movq   $0xffffffff8000bd82,-0x8(%rbp)
ffffffff80002341:	80 
ffffffff80002342:	eb 1c                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff80002344:	48 c7 45 f8 e3 b0 00 	movq   $0xffffffff8000b0e3,-0x8(%rbp)
ffffffff8000234b:	80 
ffffffff8000234c:	eb 12                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff8000234e:	48 c7 45 f8 a1 b8 00 	movq   $0xffffffff8000b8a1,-0x8(%rbp)
ffffffff80002355:	80 
ffffffff80002356:	eb 08                	jmp    ffffffff80002360 <err_to_string+0xa0>
ffffffff80002358:	48 c7 45 f8 ae b8 00 	movq   $0xffffffff8000b8ae,-0x8(%rbp)
ffffffff8000235f:	80 
ffffffff80002360:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002364:	48 83 c4 18          	add    $0x18,%rsp
ffffffff80002368:	5d                   	pop    %rbp
ffffffff80002369:	c3                   	ret
ffffffff8000236a:	cc                   	int3
ffffffff8000236b:	cc                   	int3
ffffffff8000236c:	cc                   	int3
ffffffff8000236d:	cc                   	int3
ffffffff8000236e:	cc                   	int3
ffffffff8000236f:	cc                   	int3

ffffffff80002370 <kernel_panic>:
ffffffff80002370:	55                   	push   %rbp
ffffffff80002371:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002374:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80002378:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000237c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80002380:	89 55 ec             	mov    %edx,-0x14(%rbp)
ffffffff80002383:	fa                   	cli
ffffffff80002384:	48 c7 c7 03 b8 00 80 	mov    $0xffffffff8000b803,%rdi
ffffffff8000238b:	e8 e0 ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80002390:	48 c7 c7 83 ba 00 80 	mov    $0xffffffff8000ba83,%rdi
ffffffff80002397:	e8 d4 ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000239c:	48 c7 c7 65 b5 00 80 	mov    $0xffffffff8000b565,%rdi
ffffffff800023a3:	e8 c8 ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800023a8:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff800023ad:	74 21                	je     ffffffff800023d0 <kernel_panic+0x60>
ffffffff800023af:	48 c7 c7 40 bc 00 80 	mov    $0xffffffff8000bc40,%rdi
ffffffff800023b6:	e8 b5 ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800023bb:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800023bf:	e8 ac ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800023c4:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff800023cb:	e8 a0 ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800023d0:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800023d5:	74 42                	je     ffffffff80002419 <kernel_panic+0xa9>
ffffffff800023d7:	48 c7 c7 5d b0 00 80 	mov    $0xffffffff8000b05d,%rdi
ffffffff800023de:	e8 8d ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800023e3:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800023e7:	e8 84 ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800023ec:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff800023f3:	e8 78 ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800023f8:	48 c7 c7 8b bd 00 80 	mov    $0xffffffff8000bd8b,%rdi
ffffffff800023ff:	e8 6c ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80002404:	48 63 7d ec          	movslq -0x14(%rbp),%rdi
ffffffff80002408:	e8 33 00 00 00       	call   ffffffff80002440 <print_uint64_hex>
ffffffff8000240d:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff80002414:	e8 57 ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80002419:	48 c7 c7 65 b5 00 80 	mov    $0xffffffff8000b565,%rdi
ffffffff80002420:	e8 4b ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80002425:	48 c7 c7 59 c0 00 80 	mov    $0xffffffff8000c059,%rdi
ffffffff8000242c:	e8 3f ec ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80002431:	fa                   	cli
ffffffff80002432:	f4                   	hlt
ffffffff80002433:	eb fc                	jmp    ffffffff80002431 <kernel_panic+0xc1>
ffffffff80002435:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000243c:	00 00 00 00 

ffffffff80002440 <print_uint64_hex>:
ffffffff80002440:	55                   	push   %rbp
ffffffff80002441:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002444:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80002448:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000244c:	c6 45 e0 30          	movb   $0x30,-0x20(%rbp)
ffffffff80002450:	c6 45 e1 78          	movb   $0x78,-0x1f(%rbp)
ffffffff80002454:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
ffffffff8000245b:	83 7d dc 10          	cmpl   $0x10,-0x24(%rbp)
ffffffff8000245f:	7d 5b                	jge    ffffffff800024bc <print_uint64_hex+0x7c>
ffffffff80002461:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002465:	8b 55 dc             	mov    -0x24(%rbp),%edx
ffffffff80002468:	c1 e2 02             	shl    $0x2,%edx
ffffffff8000246b:	b9 3c 00 00 00       	mov    $0x3c,%ecx
ffffffff80002470:	29 d1                	sub    %edx,%ecx
ffffffff80002472:	89 c9                	mov    %ecx,%ecx
ffffffff80002474:	48 d3 e8             	shr    %cl,%rax
ffffffff80002477:	48 83 e0 0f          	and    $0xf,%rax
ffffffff8000247b:	88 45 db             	mov    %al,-0x25(%rbp)
ffffffff8000247e:	0f b6 45 db          	movzbl -0x25(%rbp),%eax
ffffffff80002482:	83 f8 0a             	cmp    $0xa,%eax
ffffffff80002485:	7d 0c                	jge    ffffffff80002493 <print_uint64_hex+0x53>
ffffffff80002487:	0f b6 45 db          	movzbl -0x25(%rbp),%eax
ffffffff8000248b:	83 c0 30             	add    $0x30,%eax
ffffffff8000248e:	89 45 d4             	mov    %eax,-0x2c(%rbp)
ffffffff80002491:	eb 0d                	jmp    ffffffff800024a0 <print_uint64_hex+0x60>
ffffffff80002493:	0f b6 45 db          	movzbl -0x25(%rbp),%eax
ffffffff80002497:	83 e8 0a             	sub    $0xa,%eax
ffffffff8000249a:	83 c0 41             	add    $0x41,%eax
ffffffff8000249d:	89 45 d4             	mov    %eax,-0x2c(%rbp)
ffffffff800024a0:	8b 45 d4             	mov    -0x2c(%rbp),%eax
ffffffff800024a3:	88 c1                	mov    %al,%cl
ffffffff800024a5:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800024a8:	83 c0 02             	add    $0x2,%eax
ffffffff800024ab:	48 98                	cltq
ffffffff800024ad:	88 4c 05 e0          	mov    %cl,-0x20(%rbp,%rax,1)
ffffffff800024b1:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800024b4:	83 c0 01             	add    $0x1,%eax
ffffffff800024b7:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff800024ba:	eb 9f                	jmp    ffffffff8000245b <print_uint64_hex+0x1b>
ffffffff800024bc:	c6 45 f2 00          	movb   $0x0,-0xe(%rbp)
ffffffff800024c0:	48 8d 7d e0          	lea    -0x20(%rbp),%rdi
ffffffff800024c4:	e8 a7 eb ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800024c9:	48 83 c4 30          	add    $0x30,%rsp
ffffffff800024cd:	5d                   	pop    %rbp
ffffffff800024ce:	c3                   	ret
ffffffff800024cf:	cc                   	int3

ffffffff800024d0 <process_subsystem_init>:
ffffffff800024d0:	55                   	push   %rbp
ffffffff800024d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800024d4:	48 83 ec 04          	sub    $0x4,%rsp
ffffffff800024d8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff800024df:	83 7d fc 40          	cmpl   $0x40,-0x4(%rbp)
ffffffff800024e3:	7d 25                	jge    ffffffff8000250a <process_subsystem_init+0x3a>
ffffffff800024e5:	48 63 45 fc          	movslq -0x4(%rbp),%rax
ffffffff800024e9:	48 69 c0 50 40 00 00 	imul   $0x4050,%rax,%rax
ffffffff800024f0:	48 8d 80 f0 e1 00 80 	lea    -0x7fff1e10(%rax),%rax
ffffffff800024f7:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
ffffffff800024fe:	00 
ffffffff800024ff:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80002502:	83 c0 01             	add    $0x1,%eax
ffffffff80002505:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff80002508:	eb d5                	jmp    ffffffff800024df <process_subsystem_init+0xf>
ffffffff8000250a:	48 83 c4 04          	add    $0x4,%rsp
ffffffff8000250e:	5d                   	pop    %rbp
ffffffff8000250f:	c3                   	ret

ffffffff80002510 <process_create>:
ffffffff80002510:	55                   	push   %rbp
ffffffff80002511:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002514:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80002518:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000251c:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff80002523:	e8 58 01 00 00       	call   ffffffff80002680 <rwlock_write_acquire_irqsave>
ffffffff80002528:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000252c:	48 c7 45 e0 00 00 00 	movq   $0x0,-0x20(%rbp)
ffffffff80002533:	00 
ffffffff80002534:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
ffffffff8000253b:	83 7d dc 40          	cmpl   $0x40,-0x24(%rbp)
ffffffff8000253f:	7d 5a                	jge    ffffffff8000259b <process_create+0x8b>
ffffffff80002541:	48 63 45 dc          	movslq -0x24(%rbp),%rax
ffffffff80002545:	48 69 c0 50 40 00 00 	imul   $0x4050,%rax,%rax
ffffffff8000254c:	48 8d 80 f0 e1 00 80 	lea    -0x7fff1e10(%rax),%rax
ffffffff80002553:	48 83 78 10 00       	cmpq   $0x0,0x10(%rax)
ffffffff80002558:	75 34                	jne    ffffffff8000258e <process_create+0x7e>
ffffffff8000255a:	48 63 45 dc          	movslq -0x24(%rbp),%rax
ffffffff8000255e:	48 69 c0 50 40 00 00 	imul   $0x4050,%rax,%rax
ffffffff80002565:	48 8d 80 f0 e1 00 80 	lea    -0x7fff1e10(%rax),%rax
ffffffff8000256c:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80002570:	48 8b 0d 01 ab 00 00 	mov    0xab01(%rip),%rcx        # ffffffff8000d078 <next_pid>
ffffffff80002577:	48 89 c8             	mov    %rcx,%rax
ffffffff8000257a:	48 ff c0             	inc    %rax
ffffffff8000257d:	48 89 05 f4 aa 00 00 	mov    %rax,0xaaf4(%rip)        # ffffffff8000d078 <next_pid>
ffffffff80002584:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002588:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff8000258c:	eb 0d                	jmp    ffffffff8000259b <process_create+0x8b>
ffffffff8000258e:	eb 00                	jmp    ffffffff80002590 <process_create+0x80>
ffffffff80002590:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80002593:	83 c0 01             	add    $0x1,%eax
ffffffff80002596:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff80002599:	eb a0                	jmp    ffffffff8000253b <process_create+0x2b>
ffffffff8000259b:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff800025a0:	75 1d                	jne    ffffffff800025bf <process_create+0xaf>
ffffffff800025a2:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff800025a6:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff800025ad:	e8 fe 00 00 00       	call   ffffffff800026b0 <rwlock_write_release_irqrestore>
ffffffff800025b2:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800025b9:	00 
ffffffff800025ba:	e9 ad 00 00 00       	jmp    ffffffff8000266c <process_create+0x15c>
ffffffff800025bf:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800025c4:	74 09                	je     ffffffff800025cf <process_create+0xbf>
ffffffff800025c6:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800025ca:	e8 d1 f1 ff ff       	call   ffffffff800017a0 <kobject_retain>
ffffffff800025cf:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff800025d3:	48 c7 c2 e0 26 00 80 	mov    $0xffffffff800026e0,%rdx
ffffffff800025da:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff800025df:	e8 6c f1 ff ff       	call   ffffffff80001750 <kobject_init>
ffffffff800025e4:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff800025e8:	48 83 c7 28          	add    $0x28,%rdi
ffffffff800025ec:	e8 3f 01 00 00       	call   ffffffff80002730 <spinlock_init>
ffffffff800025f1:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800025f5:	c7 40 30 00 00 00 00 	movl   $0x0,0x30(%rax)
ffffffff800025fc:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80002600:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002604:	48 89 48 38          	mov    %rcx,0x38(%rax)
ffffffff80002608:	e8 63 5e 00 00       	call   ffffffff80008470 <vmm_create_space>
ffffffff8000260d:	48 89 c1             	mov    %rax,%rcx
ffffffff80002610:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002614:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff80002618:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000261c:	48 83 78 20 00       	cmpq   $0x0,0x20(%rax)
ffffffff80002621:	74 15                	je     ffffffff80002638 <process_create+0x128>
ffffffff80002623:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002627:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff8000262b:	48 8b 08             	mov    (%rax),%rcx
ffffffff8000262e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002632:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80002636:	eb 0f                	jmp    ffffffff80002647 <process_create+0x137>
ffffffff80002638:	48 8b 0d 69 bb 00 00 	mov    0xbb69(%rip),%rcx        # ffffffff8000e1a8 <os_cr3>
ffffffff8000263f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002643:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80002647:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff8000264b:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000264f:	e8 6c f2 ff ff       	call   ffffffff800018c0 <handle_table_init>
ffffffff80002654:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80002658:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff8000265f:	e8 4c 00 00 00       	call   ffffffff800026b0 <rwlock_write_release_irqrestore>
ffffffff80002664:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002668:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000266c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002670:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80002674:	5d                   	pop    %rbp
ffffffff80002675:	c3                   	ret
ffffffff80002676:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff8000267d:	00 00 00 

ffffffff80002680 <rwlock_write_acquire_irqsave>:
ffffffff80002680:	55                   	push   %rbp
ffffffff80002681:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002684:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002688:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000268c:	e8 0f 08 00 00       	call   ffffffff80002ea0 <spinlock_irq_save>
ffffffff80002691:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80002695:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002699:	e8 22 08 00 00       	call   ffffffff80002ec0 <rwlock_write_acquire>
ffffffff8000269e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800026a2:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800026a6:	5d                   	pop    %rbp
ffffffff800026a7:	c3                   	ret
ffffffff800026a8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800026af:	00 

ffffffff800026b0 <rwlock_write_release_irqrestore>:
ffffffff800026b0:	55                   	push   %rbp
ffffffff800026b1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800026b4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800026b8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800026bc:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff800026c0:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800026c4:	e8 27 09 00 00       	call   ffffffff80002ff0 <rwlock_write_release>
ffffffff800026c9:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800026cd:	e8 4e 09 00 00       	call   ffffffff80003020 <spinlock_irq_restore>
ffffffff800026d2:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800026d6:	5d                   	pop    %rbp
ffffffff800026d7:	c3                   	ret
ffffffff800026d8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800026df:	00 

ffffffff800026e0 <process_destroy_callback>:
ffffffff800026e0:	55                   	push   %rbp
ffffffff800026e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800026e4:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff800026e8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800026ec:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800026f0:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800026f4:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff800026fb:	e8 80 ff ff ff       	call   ffffffff80002680 <rwlock_write_acquire_irqsave>
ffffffff80002700:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80002704:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002708:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
ffffffff8000270f:	00 
ffffffff80002710:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80002714:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff8000271b:	e8 90 ff ff ff       	call   ffffffff800026b0 <rwlock_write_release_irqrestore>
ffffffff80002720:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80002724:	5d                   	pop    %rbp
ffffffff80002725:	c3                   	ret
ffffffff80002726:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff8000272d:	00 00 00 

ffffffff80002730 <spinlock_init>:
ffffffff80002730:	55                   	push   %rbp
ffffffff80002731:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002734:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002738:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000273c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002740:	31 c0                	xor    %eax,%eax
ffffffff80002742:	31 f6                	xor    %esi,%esi
ffffffff80002744:	e8 f7 08 00 00       	call   ffffffff80003040 <atomic_store_u32>
ffffffff80002749:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000274d:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80002751:	31 c0                	xor    %eax,%eax
ffffffff80002753:	31 f6                	xor    %esi,%esi
ffffffff80002755:	e8 e6 08 00 00       	call   ffffffff80003040 <atomic_store_u32>
ffffffff8000275a:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000275e:	5d                   	pop    %rbp
ffffffff8000275f:	c3                   	ret

ffffffff80002760 <process_lookup_by_pid>:
ffffffff80002760:	55                   	push   %rbp
ffffffff80002761:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002764:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80002768:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000276c:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80002771:	75 0d                	jne    ffffffff80002780 <process_lookup_by_pid+0x20>
ffffffff80002773:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000277a:	00 
ffffffff8000277b:	e9 9f 00 00 00       	jmp    ffffffff8000281f <process_lookup_by_pid+0xbf>
ffffffff80002780:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff80002787:	e8 a4 00 00 00       	call   ffffffff80002830 <rwlock_read_acquire_irqsave>
ffffffff8000278c:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80002790:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%rbp)
ffffffff80002797:	83 7d e4 40          	cmpl   $0x40,-0x1c(%rbp)
ffffffff8000279b:	7d 6a                	jge    ffffffff80002807 <process_lookup_by_pid+0xa7>
ffffffff8000279d:	48 63 45 e4          	movslq -0x1c(%rbp),%rax
ffffffff800027a1:	48 69 c0 50 40 00 00 	imul   $0x4050,%rax,%rax
ffffffff800027a8:	48 8d 80 f0 e1 00 80 	lea    -0x7fff1e10(%rax),%rax
ffffffff800027af:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff800027b3:	48 3b 45 f0          	cmp    -0x10(%rbp),%rax
ffffffff800027b7:	75 41                	jne    ffffffff800027fa <process_lookup_by_pid+0x9a>
ffffffff800027b9:	48 63 45 e4          	movslq -0x1c(%rbp),%rax
ffffffff800027bd:	48 69 c0 50 40 00 00 	imul   $0x4050,%rax,%rax
ffffffff800027c4:	48 8d 80 f0 e1 00 80 	lea    -0x7fff1e10(%rax),%rax
ffffffff800027cb:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800027cf:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff800027d3:	e8 08 f0 ff ff       	call   ffffffff800017e0 <kobject_try_retain>
ffffffff800027d8:	a8 01                	test   $0x1,%al
ffffffff800027da:	75 02                	jne    ffffffff800027de <process_lookup_by_pid+0x7e>
ffffffff800027dc:	eb 1a                	jmp    ffffffff800027f8 <process_lookup_by_pid+0x98>
ffffffff800027de:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff800027e2:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff800027e9:	e8 72 00 00 00       	call   ffffffff80002860 <rwlock_read_release_irqrestore>
ffffffff800027ee:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800027f2:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800027f6:	eb 27                	jmp    ffffffff8000281f <process_lookup_by_pid+0xbf>
ffffffff800027f8:	eb 00                	jmp    ffffffff800027fa <process_lookup_by_pid+0x9a>
ffffffff800027fa:	eb 00                	jmp    ffffffff800027fc <process_lookup_by_pid+0x9c>
ffffffff800027fc:	8b 45 e4             	mov    -0x1c(%rbp),%eax
ffffffff800027ff:	83 c0 01             	add    $0x1,%eax
ffffffff80002802:	89 45 e4             	mov    %eax,-0x1c(%rbp)
ffffffff80002805:	eb 90                	jmp    ffffffff80002797 <process_lookup_by_pid+0x37>
ffffffff80002807:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000280b:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff80002812:	e8 49 00 00 00       	call   ffffffff80002860 <rwlock_read_release_irqrestore>
ffffffff80002817:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000281e:	00 
ffffffff8000281f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002823:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80002827:	5d                   	pop    %rbp
ffffffff80002828:	c3                   	ret
ffffffff80002829:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80002830 <rwlock_read_acquire_irqsave>:
ffffffff80002830:	55                   	push   %rbp
ffffffff80002831:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002834:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002838:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000283c:	e8 5f 06 00 00       	call   ffffffff80002ea0 <spinlock_irq_save>
ffffffff80002841:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80002845:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002849:	e8 22 08 00 00       	call   ffffffff80003070 <rwlock_read_acquire>
ffffffff8000284e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002852:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80002856:	5d                   	pop    %rbp
ffffffff80002857:	c3                   	ret
ffffffff80002858:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000285f:	00 

ffffffff80002860 <rwlock_read_release_irqrestore>:
ffffffff80002860:	55                   	push   %rbp
ffffffff80002861:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002864:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002868:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000286c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80002870:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002874:	e8 87 08 00 00       	call   ffffffff80003100 <rwlock_read_release>
ffffffff80002879:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000287d:	e8 9e 07 00 00       	call   ffffffff80003020 <spinlock_irq_restore>
ffffffff80002882:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80002886:	5d                   	pop    %rbp
ffffffff80002887:	c3                   	ret
ffffffff80002888:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000288f:	00 

ffffffff80002890 <process_exit>:
ffffffff80002890:	55                   	push   %rbp
ffffffff80002891:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002894:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80002898:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000289c:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff800028a1:	75 05                	jne    ffffffff800028a8 <process_exit+0x18>
ffffffff800028a3:	e9 cd 01 00 00       	jmp    ffffffff80002a75 <process_exit+0x1e5>
ffffffff800028a8:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800028ac:	48 83 c7 28          	add    $0x28,%rdi
ffffffff800028b0:	e8 cb 01 00 00       	call   ffffffff80002a80 <spinlock_acquire_irqsave>
ffffffff800028b5:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800028b9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800028bd:	83 78 30 03          	cmpl   $0x3,0x30(%rax)
ffffffff800028c1:	75 16                	jne    ffffffff800028d9 <process_exit+0x49>
ffffffff800028c3:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800028c7:	48 83 c7 28          	add    $0x28,%rdi
ffffffff800028cb:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff800028cf:	e8 dc 01 00 00       	call   ffffffff80002ab0 <spinlock_release_irqrestore>
ffffffff800028d4:	e9 9c 01 00 00       	jmp    ffffffff80002a75 <process_exit+0x1e5>
ffffffff800028d9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800028dd:	c7 40 30 03 00 00 00 	movl   $0x3,0x30(%rax)
ffffffff800028e4:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800028e8:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff800028ec:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800028f0:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800028f4:	48 c7 40 38 00 00 00 	movq   $0x0,0x38(%rax)
ffffffff800028fb:	00 
ffffffff800028fc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002900:	48 83 c7 28          	add    $0x28,%rdi
ffffffff80002904:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff80002908:	e8 a3 01 00 00       	call   ffffffff80002ab0 <spinlock_release_irqrestore>
ffffffff8000290d:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002911:	48 83 c7 40          	add    $0x40,%rdi
ffffffff80002915:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff8000291c:	e8 5f 01 00 00       	call   ffffffff80002a80 <spinlock_acquire_irqsave>
ffffffff80002921:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80002925:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002929:	c6 80 48 40 00 00 01 	movb   $0x1,0x4048(%rax)
ffffffff80002930:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002934:	48 83 c7 40          	add    $0x40,%rdi
ffffffff80002938:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff8000293f:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff80002943:	e8 68 01 00 00       	call   ffffffff80002ab0 <spinlock_release_irqrestore>
ffffffff80002948:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%rbp)
ffffffff8000294f:	81 7d dc 00 04 00 00 	cmpl   $0x400,-0x24(%rbp)
ffffffff80002956:	0f 83 e5 00 00 00    	jae    ffffffff80002a41 <process_exit+0x1b1>
ffffffff8000295c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002960:	48 83 c7 40          	add    $0x40,%rdi
ffffffff80002964:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff8000296b:	e8 10 01 00 00       	call   ffffffff80002a80 <spinlock_acquire_irqsave>
ffffffff80002970:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80002974:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002978:	48 83 c0 40          	add    $0x40,%rax
ffffffff8000297c:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff8000297f:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff80002983:	48 01 c8             	add    %rcx,%rax
ffffffff80002986:	8a 40 0e             	mov    0xe(%rax),%al
ffffffff80002989:	24 01                	and    $0x1,%al
ffffffff8000298b:	88 45 cf             	mov    %al,-0x31(%rbp)
ffffffff8000298e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002992:	48 83 c0 40          	add    $0x40,%rax
ffffffff80002996:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff80002999:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff8000299d:	48 01 c8             	add    %rcx,%rax
ffffffff800029a0:	66 8b 40 0c          	mov    0xc(%rax),%ax
ffffffff800029a4:	66 89 45 cc          	mov    %ax,-0x34(%rbp)
ffffffff800029a8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800029ac:	48 83 c0 40          	add    $0x40,%rax
ffffffff800029b0:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff800029b3:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff800029b7:	48 01 c8             	add    %rcx,%rax
ffffffff800029ba:	48 8b 00             	mov    (%rax),%rax
ffffffff800029bd:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff800029c1:	f6 45 cf 01          	testb  $0x1,-0x31(%rbp)
ffffffff800029c5:	74 52                	je     ffffffff80002a19 <process_exit+0x189>
ffffffff800029c7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800029cb:	48 83 c0 40          	add    $0x40,%rax
ffffffff800029cf:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff800029d2:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff800029d6:	48 01 c8             	add    %rcx,%rax
ffffffff800029d9:	c6 40 0e 00          	movb   $0x0,0xe(%rax)
ffffffff800029dd:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800029e1:	48 83 c0 40          	add    $0x40,%rax
ffffffff800029e5:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff800029e8:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff800029ec:	48 01 c8             	add    %rcx,%rax
ffffffff800029ef:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
ffffffff800029f6:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800029fa:	48 83 c7 40          	add    $0x40,%rdi
ffffffff800029fe:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80002a05:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80002a09:	e8 a2 00 00 00       	call   ffffffff80002ab0 <spinlock_release_irqrestore>
ffffffff80002a0e:	48 8b 7d c0          	mov    -0x40(%rbp),%rdi
ffffffff80002a12:	e8 49 ee ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80002a17:	eb 18                	jmp    ffffffff80002a31 <process_exit+0x1a1>
ffffffff80002a19:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002a1d:	48 83 c7 40          	add    $0x40,%rdi
ffffffff80002a21:	48 81 c7 00 40 00 00 	add    $0x4000,%rdi
ffffffff80002a28:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80002a2c:	e8 7f 00 00 00       	call   ffffffff80002ab0 <spinlock_release_irqrestore>
ffffffff80002a31:	eb 00                	jmp    ffffffff80002a33 <process_exit+0x1a3>
ffffffff80002a33:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80002a36:	83 c0 01             	add    $0x1,%eax
ffffffff80002a39:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff80002a3c:	e9 0e ff ff ff       	jmp    ffffffff8000294f <process_exit+0xbf>
ffffffff80002a41:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80002a46:	74 09                	je     ffffffff80002a51 <process_exit+0x1c1>
ffffffff80002a48:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80002a4c:	e8 0f ee ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80002a51:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002a55:	48 83 78 20 00       	cmpq   $0x0,0x20(%rax)
ffffffff80002a5a:	74 19                	je     ffffffff80002a75 <process_exit+0x1e5>
ffffffff80002a5c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002a60:	48 8b 78 20          	mov    0x20(%rax),%rdi
ffffffff80002a64:	e8 a7 5a 00 00       	call   ffffffff80008510 <vmm_destroy_space>
ffffffff80002a69:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002a6d:	48 c7 40 20 00 00 00 	movq   $0x0,0x20(%rax)
ffffffff80002a74:	00 
ffffffff80002a75:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80002a79:	5d                   	pop    %rbp
ffffffff80002a7a:	c3                   	ret
ffffffff80002a7b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

ffffffff80002a80 <spinlock_acquire_irqsave>:
ffffffff80002a80:	55                   	push   %rbp
ffffffff80002a81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002a84:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002a88:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80002a8c:	e8 0f 04 00 00       	call   ffffffff80002ea0 <spinlock_irq_save>
ffffffff80002a91:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80002a95:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002a99:	e8 92 06 00 00       	call   ffffffff80003130 <spinlock_acquire>
ffffffff80002a9e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002aa2:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80002aa6:	5d                   	pop    %rbp
ffffffff80002aa7:	c3                   	ret
ffffffff80002aa8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff80002aaf:	00 

ffffffff80002ab0 <spinlock_release_irqrestore>:
ffffffff80002ab0:	55                   	push   %rbp
ffffffff80002ab1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002ab4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002ab8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80002abc:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80002ac0:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002ac4:	e8 a7 06 00 00       	call   ffffffff80003170 <spinlock_release>
ffffffff80002ac9:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80002acd:	e8 4e 05 00 00       	call   ffffffff80003020 <spinlock_irq_restore>
ffffffff80002ad2:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80002ad6:	5d                   	pop    %rbp
ffffffff80002ad7:	c3                   	ret
ffffffff80002ad8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff80002adf:	00 

ffffffff80002ae0 <process_get_pid>:
ffffffff80002ae0:	55                   	push   %rbp
ffffffff80002ae1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002ae4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002ae8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80002aec:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80002af1:	75 0a                	jne    ffffffff80002afd <process_get_pid+0x1d>
ffffffff80002af3:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80002afa:	00 
ffffffff80002afb:	eb 0c                	jmp    ffffffff80002b09 <process_get_pid+0x29>
ffffffff80002afd:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002b01:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80002b05:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80002b09:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002b0d:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80002b11:	5d                   	pop    %rbp
ffffffff80002b12:	c3                   	ret
ffffffff80002b13:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80002b1a:	84 00 00 00 00 00 

ffffffff80002b20 <process_oom_kill_largest>:
ffffffff80002b20:	55                   	push   %rbp
ffffffff80002b21:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002b24:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80002b28:	48 c7 c7 31 b9 00 80 	mov    $0xffffffff8000b931,%rdi
ffffffff80002b2f:	e8 fc d8 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002b34:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff80002b3b:	e8 40 fb ff ff       	call   ffffffff80002680 <rwlock_write_acquire_irqsave>
ffffffff80002b40:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80002b44:	48 c7 45 f0 00 00 00 	movq   $0x0,-0x10(%rbp)
ffffffff80002b4b:	00 
ffffffff80002b4c:	48 c7 45 e8 00 00 00 	movq   $0x0,-0x18(%rbp)
ffffffff80002b53:	00 
ffffffff80002b54:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%rbp)
ffffffff80002b5b:	83 7d e4 40          	cmpl   $0x40,-0x1c(%rbp)
ffffffff80002b5f:	0f 8d 99 00 00 00    	jge    ffffffff80002bfe <process_oom_kill_largest+0xde>
ffffffff80002b65:	48 63 45 e4          	movslq -0x1c(%rbp),%rax
ffffffff80002b69:	48 69 c0 50 40 00 00 	imul   $0x4050,%rax,%rax
ffffffff80002b70:	48 8d 80 f0 e1 00 80 	lea    -0x7fff1e10(%rax),%rax
ffffffff80002b77:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80002b7b:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002b7f:	48 83 78 10 00       	cmpq   $0x0,0x10(%rax)
ffffffff80002b84:	74 68                	je     ffffffff80002bee <process_oom_kill_largest+0xce>
ffffffff80002b86:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002b8a:	83 78 30 03          	cmpl   $0x3,0x30(%rax)
ffffffff80002b8e:	74 5e                	je     ffffffff80002bee <process_oom_kill_largest+0xce>
ffffffff80002b90:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002b94:	48 83 78 20 00       	cmpq   $0x0,0x20(%rax)
ffffffff80002b99:	74 53                	je     ffffffff80002bee <process_oom_kill_largest+0xce>
ffffffff80002b9b:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80002b9f:	e8 bc 1b 00 00       	call   ffffffff80004760 <process_has_active_threads>
ffffffff80002ba4:	a8 01                	test   $0x1,%al
ffffffff80002ba6:	75 02                	jne    ffffffff80002baa <process_oom_kill_largest+0x8a>
ffffffff80002ba8:	eb 02                	jmp    ffffffff80002bac <process_oom_kill_largest+0x8c>
ffffffff80002baa:	eb 44                	jmp    ffffffff80002bf0 <process_oom_kill_largest+0xd0>
ffffffff80002bac:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002bb0:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80002bb4:	48 8b 0d ed b5 00 00 	mov    0xb5ed(%rip),%rcx        # ffffffff8000e1a8 <os_cr3>
ffffffff80002bbb:	48 39 c8             	cmp    %rcx,%rax
ffffffff80002bbe:	75 02                	jne    ffffffff80002bc2 <process_oom_kill_largest+0xa2>
ffffffff80002bc0:	eb 2e                	jmp    ffffffff80002bf0 <process_oom_kill_largest+0xd0>
ffffffff80002bc2:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002bc6:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80002bca:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80002bce:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80002bd2:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80002bd6:	48 3b 45 e8          	cmp    -0x18(%rbp),%rax
ffffffff80002bda:	76 10                	jbe    ffffffff80002bec <process_oom_kill_largest+0xcc>
ffffffff80002bdc:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80002be0:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80002be4:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80002be8:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80002bec:	eb 00                	jmp    ffffffff80002bee <process_oom_kill_largest+0xce>
ffffffff80002bee:	eb 00                	jmp    ffffffff80002bf0 <process_oom_kill_largest+0xd0>
ffffffff80002bf0:	8b 45 e4             	mov    -0x1c(%rbp),%eax
ffffffff80002bf3:	83 c0 01             	add    $0x1,%eax
ffffffff80002bf6:	89 45 e4             	mov    %eax,-0x1c(%rbp)
ffffffff80002bf9:	e9 5d ff ff ff       	jmp    ffffffff80002b5b <process_oom_kill_largest+0x3b>
ffffffff80002bfe:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80002c03:	74 09                	je     ffffffff80002c0e <process_oom_kill_largest+0xee>
ffffffff80002c05:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80002c09:	e8 92 eb ff ff       	call   ffffffff800017a0 <kobject_retain>
ffffffff80002c0e:	48 8b 75 f8          	mov    -0x8(%rbp),%rsi
ffffffff80002c12:	48 c7 c7 f0 f5 10 80 	mov    $0xffffffff8010f5f0,%rdi
ffffffff80002c19:	e8 92 fa ff ff       	call   ffffffff800026b0 <rwlock_write_release_irqrestore>
ffffffff80002c1e:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80002c23:	74 4e                	je     ffffffff80002c73 <process_oom_kill_largest+0x153>
ffffffff80002c25:	48 c7 c7 95 b2 00 80 	mov    $0xffffffff8000b295,%rdi
ffffffff80002c2c:	e8 ff d7 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002c31:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002c35:	48 8b 78 10          	mov    0x10(%rax),%rdi
ffffffff80002c39:	e8 62 e3 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80002c3e:	48 c7 c7 29 b6 00 80 	mov    $0xffffffff8000b629,%rdi
ffffffff80002c45:	e8 e6 d7 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002c4a:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80002c4e:	e8 4d e3 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80002c53:	48 c7 c7 81 b4 00 80 	mov    $0xffffffff8000b481,%rdi
ffffffff80002c5a:	e8 d1 d7 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002c5f:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80002c63:	e8 28 fc ff ff       	call   ffffffff80002890 <process_exit>
ffffffff80002c68:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80002c6c:	e8 ef eb ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80002c71:	eb 0c                	jmp    ffffffff80002c7f <process_oom_kill_largest+0x15f>
ffffffff80002c73:	48 c7 c7 91 ba 00 80 	mov    $0xffffffff8000ba91,%rdi
ffffffff80002c7a:	e8 b1 d7 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002c7f:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80002c83:	5d                   	pop    %rbp
ffffffff80002c84:	c3                   	ret
ffffffff80002c85:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80002c8c:	00 00 00 00 

ffffffff80002c90 <test_oom_victim>:
ffffffff80002c90:	55                   	push   %rbp
ffffffff80002c91:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002c94:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80002c98:	48 c7 c7 34 b6 00 80 	mov    $0xffffffff8000b634,%rdi
ffffffff80002c9f:	e8 8c d7 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002ca4:	31 c0                	xor    %eax,%eax
ffffffff80002ca6:	31 c0                	xor    %eax,%eax
ffffffff80002ca8:	89 c7                	mov    %eax,%edi
ffffffff80002caa:	e8 61 f8 ff ff       	call   ffffffff80002510 <process_create>
ffffffff80002caf:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80002cb3:	31 c0                	xor    %eax,%eax
ffffffff80002cb5:	31 c0                	xor    %eax,%eax
ffffffff80002cb7:	89 c7                	mov    %eax,%edi
ffffffff80002cb9:	e8 52 f8 ff ff       	call   ffffffff80002510 <process_create>
ffffffff80002cbe:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80002cc2:	bf 00 20 00 00       	mov    $0x2000,%edi
ffffffff80002cc7:	e8 24 52 00 00       	call   ffffffff80007ef0 <vmo_create_anon>
ffffffff80002ccc:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80002cd0:	e8 ab 2e 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80002cd5:	48 89 c1             	mov    %rax,%rcx
ffffffff80002cd8:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80002cdc:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80002ce0:	48 89 08             	mov    %rcx,(%rax)
ffffffff80002ce3:	e8 98 2e 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80002ce8:	48 89 c1             	mov    %rax,%rcx
ffffffff80002ceb:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80002cef:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80002cf3:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff80002cf7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002cfb:	48 8b 78 20          	mov    0x20(%rax),%rdi
ffffffff80002cff:	4c 8b 45 e8          	mov    -0x18(%rbp),%r8
ffffffff80002d03:	31 c0                	xor    %eax,%eax
ffffffff80002d05:	31 c0                	xor    %eax,%eax
ffffffff80002d07:	41 89 c1             	mov    %eax,%r9d
ffffffff80002d0a:	be 00 00 00 01       	mov    $0x1000000,%esi
ffffffff80002d0f:	ba 00 20 00 00       	mov    $0x2000,%edx
ffffffff80002d14:	b9 03 00 00 00       	mov    $0x3,%ecx
ffffffff80002d19:	e8 82 5a 00 00       	call   ffffffff800087a0 <vmm_map>
ffffffff80002d1e:	bf 00 40 00 00       	mov    $0x4000,%edi
ffffffff80002d23:	e8 c8 51 00 00       	call   ffffffff80007ef0 <vmo_create_anon>
ffffffff80002d28:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80002d2c:	e8 4f 2e 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80002d31:	48 89 c1             	mov    %rax,%rcx
ffffffff80002d34:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002d38:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80002d3c:	48 89 08             	mov    %rcx,(%rax)
ffffffff80002d3f:	e8 3c 2e 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80002d44:	48 89 c1             	mov    %rax,%rcx
ffffffff80002d47:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002d4b:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80002d4f:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff80002d53:	e8 28 2e 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80002d58:	48 89 c1             	mov    %rax,%rcx
ffffffff80002d5b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002d5f:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80002d63:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff80002d67:	e8 14 2e 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80002d6c:	48 89 c1             	mov    %rax,%rcx
ffffffff80002d6f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80002d73:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80002d77:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80002d7b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002d7f:	48 8b 78 20          	mov    0x20(%rax),%rdi
ffffffff80002d83:	4c 8b 45 e0          	mov    -0x20(%rbp),%r8
ffffffff80002d87:	31 c0                	xor    %eax,%eax
ffffffff80002d89:	31 c0                	xor    %eax,%eax
ffffffff80002d8b:	41 89 c1             	mov    %eax,%r9d
ffffffff80002d8e:	be 00 00 00 02       	mov    $0x2000000,%esi
ffffffff80002d93:	ba 00 40 00 00       	mov    $0x4000,%edx
ffffffff80002d98:	b9 03 00 00 00       	mov    $0x3,%ecx
ffffffff80002d9d:	e8 fe 59 00 00       	call   ffffffff800087a0 <vmm_map>
ffffffff80002da2:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002da6:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80002daa:	48 83 78 18 02       	cmpq   $0x2,0x18(%rax)
ffffffff80002daf:	75 0f                	jne    ffffffff80002dc0 <test_oom_victim+0x130>
ffffffff80002db1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002db5:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80002db9:	48 83 78 18 04       	cmpq   $0x4,0x18(%rax)
ffffffff80002dbe:	74 11                	je     ffffffff80002dd1 <test_oom_victim+0x141>
ffffffff80002dc0:	48 c7 c7 4a bc 00 80 	mov    $0xffffffff8000bc4a,%rdi
ffffffff80002dc7:	e8 64 d6 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002dcc:	e9 c3 00 00 00       	jmp    ffffffff80002e94 <test_oom_victim+0x204>
ffffffff80002dd1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002dd5:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80002dd9:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80002ddd:	48 c7 c7 c1 b3 00 80 	mov    $0xffffffff8000b3c1,%rdi
ffffffff80002de4:	e8 47 d6 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002de9:	48 c7 45 d0 00 00 00 	movq   $0x0,-0x30(%rbp)
ffffffff80002df0:	00 
ffffffff80002df1:	48 c7 45 c8 00 00 00 	movq   $0x0,-0x38(%rbp)
ffffffff80002df8:	00 
ffffffff80002df9:	e8 82 2d 00 00       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80002dfe:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80002e02:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff80002e07:	75 02                	jne    ffffffff80002e0b <test_oom_victim+0x17b>
ffffffff80002e09:	eb 26                	jmp    ffffffff80002e31 <test_oom_victim+0x1a1>
ffffffff80002e0b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002e0f:	83 78 30 03          	cmpl   $0x3,0x30(%rax)
ffffffff80002e13:	75 0e                	jne    ffffffff80002e23 <test_oom_victim+0x193>
ffffffff80002e15:	48 c7 c7 7d bc 00 80 	mov    $0xffffffff8000bc7d,%rdi
ffffffff80002e1c:	e8 0f d6 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002e21:	eb 0e                	jmp    ffffffff80002e31 <test_oom_victim+0x1a1>
ffffffff80002e23:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80002e27:	48 83 c0 01          	add    $0x1,%rax
ffffffff80002e2b:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80002e2f:	eb c8                	jmp    ffffffff80002df9 <test_oom_victim+0x169>
ffffffff80002e31:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002e35:	83 78 30 03          	cmpl   $0x3,0x30(%rax)
ffffffff80002e39:	74 0e                	je     ffffffff80002e49 <test_oom_victim+0x1b9>
ffffffff80002e3b:	48 c7 c7 ed b9 00 80 	mov    $0xffffffff8000b9ed,%rdi
ffffffff80002e42:	e8 e9 d5 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002e47:	eb 4b                	jmp    ffffffff80002e94 <test_oom_victim+0x204>
ffffffff80002e49:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002e4d:	83 78 30 03          	cmpl   $0x3,0x30(%rax)
ffffffff80002e51:	75 0e                	jne    ffffffff80002e61 <test_oom_victim+0x1d1>
ffffffff80002e53:	48 c7 c7 92 bd 00 80 	mov    $0xffffffff8000bd92,%rdi
ffffffff80002e5a:	e8 d1 d5 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002e5f:	eb 33                	jmp    ffffffff80002e94 <test_oom_victim+0x204>
ffffffff80002e61:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff80002e66:	74 0e                	je     ffffffff80002e76 <test_oom_victim+0x1e6>
ffffffff80002e68:	48 c7 c7 d2 ba 00 80 	mov    $0xffffffff8000bad2,%rdi
ffffffff80002e6f:	e8 bc d5 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002e74:	eb 0e                	jmp    ffffffff80002e84 <test_oom_victim+0x1f4>
ffffffff80002e76:	48 c7 c7 ca bd 00 80 	mov    $0xffffffff8000bdca,%rdi
ffffffff80002e7d:	e8 ae d5 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002e82:	eb 10                	jmp    ffffffff80002e94 <test_oom_victim+0x204>
ffffffff80002e84:	48 c7 c7 20 ba 00 80 	mov    $0xffffffff8000ba20,%rdi
ffffffff80002e8b:	e8 a0 d5 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80002e90:	fa                   	cli
ffffffff80002e91:	f4                   	hlt
ffffffff80002e92:	eb fc                	jmp    ffffffff80002e90 <test_oom_victim+0x200>
ffffffff80002e94:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80002e98:	5d                   	pop    %rbp
ffffffff80002e99:	c3                   	ret
ffffffff80002e9a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

ffffffff80002ea0 <spinlock_irq_save>:
ffffffff80002ea0:	55                   	push   %rbp
ffffffff80002ea1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002ea4:	50                   	push   %rax
ffffffff80002ea5:	9c                   	pushf
ffffffff80002ea6:	58                   	pop    %rax
ffffffff80002ea7:	fa                   	cli
ffffffff80002ea8:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80002eac:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80002eb0:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80002eb4:	5d                   	pop    %rbp
ffffffff80002eb5:	c3                   	ret
ffffffff80002eb6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80002ebd:	00 00 00 

ffffffff80002ec0 <rwlock_write_acquire>:
ffffffff80002ec0:	55                   	push   %rbp
ffffffff80002ec1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002ec4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002ec8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80002ecc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002ed0:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80002ed5:	e8 46 00 00 00       	call   ffffffff80002f20 <atomic_fetch_add_u32>
ffffffff80002eda:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
ffffffff80002ee1:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002ee5:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80002ee9:	48 8d 75 f4          	lea    -0xc(%rbp),%rsi
ffffffff80002eed:	ba ff ff ff ff       	mov    $0xffffffff,%edx
ffffffff80002ef2:	e8 59 00 00 00       	call   ffffffff80002f50 <atomic_compare_exchange_u32>
ffffffff80002ef7:	a8 01                	test   $0x1,%al
ffffffff80002ef9:	75 02                	jne    ffffffff80002efd <rwlock_write_acquire+0x3d>
ffffffff80002efb:	eb 02                	jmp    ffffffff80002eff <rwlock_write_acquire+0x3f>
ffffffff80002efd:	eb 07                	jmp    ffffffff80002f06 <rwlock_write_acquire+0x46>
ffffffff80002eff:	e8 ac 00 00 00       	call   ffffffff80002fb0 <cpu_relax>
ffffffff80002f04:	eb d4                	jmp    ffffffff80002eda <rwlock_write_acquire+0x1a>
ffffffff80002f06:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80002f0a:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80002f0f:	e8 ac 00 00 00       	call   ffffffff80002fc0 <atomic_fetch_sub_u32>
ffffffff80002f14:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80002f18:	5d                   	pop    %rbp
ffffffff80002f19:	c3                   	ret
ffffffff80002f1a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

ffffffff80002f20 <atomic_fetch_add_u32>:
ffffffff80002f20:	55                   	push   %rbp
ffffffff80002f21:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002f24:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80002f28:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80002f2c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff80002f2f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80002f33:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80002f36:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80002f39:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff80002f3c:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80002f40:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80002f43:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80002f46:	48 83 c4 18          	add    $0x18,%rsp
ffffffff80002f4a:	5d                   	pop    %rbp
ffffffff80002f4b:	c3                   	ret
ffffffff80002f4c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80002f50 <atomic_compare_exchange_u32>:
ffffffff80002f50:	55                   	push   %rbp
ffffffff80002f51:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002f54:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80002f58:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80002f5c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80002f60:	89 55 ec             	mov    %edx,-0x14(%rbp)
ffffffff80002f63:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80002f67:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80002f6b:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80002f6f:	8b 55 ec             	mov    -0x14(%rbp),%edx
ffffffff80002f72:	89 55 e8             	mov    %edx,-0x18(%rbp)
ffffffff80002f75:	8b 00                	mov    (%rax),%eax
ffffffff80002f77:	8b 55 e8             	mov    -0x18(%rbp),%edx
ffffffff80002f7a:	f0 0f b1 11          	lock cmpxchg %edx,(%rcx)
ffffffff80002f7e:	89 c1                	mov    %eax,%ecx
ffffffff80002f80:	0f 94 c0             	sete   %al
ffffffff80002f83:	88 45 df             	mov    %al,-0x21(%rbp)
ffffffff80002f86:	89 4d e0             	mov    %ecx,-0x20(%rbp)
ffffffff80002f89:	a8 01                	test   $0x1,%al
ffffffff80002f8b:	75 09                	jne    ffffffff80002f96 <atomic_compare_exchange_u32+0x46>
ffffffff80002f8d:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80002f91:	8b 4d e0             	mov    -0x20(%rbp),%ecx
ffffffff80002f94:	89 08                	mov    %ecx,(%rax)
ffffffff80002f96:	8a 45 df             	mov    -0x21(%rbp),%al
ffffffff80002f99:	24 01                	and    $0x1,%al
ffffffff80002f9b:	88 45 e7             	mov    %al,-0x19(%rbp)
ffffffff80002f9e:	8a 45 e7             	mov    -0x19(%rbp),%al
ffffffff80002fa1:	24 01                	and    $0x1,%al
ffffffff80002fa3:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80002fa7:	5d                   	pop    %rbp
ffffffff80002fa8:	c3                   	ret
ffffffff80002fa9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80002fb0 <cpu_relax>:
ffffffff80002fb0:	55                   	push   %rbp
ffffffff80002fb1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002fb4:	f3 90                	pause
ffffffff80002fb6:	5d                   	pop    %rbp
ffffffff80002fb7:	c3                   	ret
ffffffff80002fb8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff80002fbf:	00 

ffffffff80002fc0 <atomic_fetch_sub_u32>:
ffffffff80002fc0:	55                   	push   %rbp
ffffffff80002fc1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002fc4:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80002fc8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80002fcc:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff80002fcf:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80002fd3:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80002fd6:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80002fd9:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff80002fdc:	f7 d8                	neg    %eax
ffffffff80002fde:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80002fe2:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80002fe5:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80002fe8:	48 83 c4 18          	add    $0x18,%rsp
ffffffff80002fec:	5d                   	pop    %rbp
ffffffff80002fed:	c3                   	ret
ffffffff80002fee:	66 90                	xchg   %ax,%ax

ffffffff80002ff0 <rwlock_write_release>:
ffffffff80002ff0:	55                   	push   %rbp
ffffffff80002ff1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80002ff4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80002ff8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80002ffc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003000:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80003004:	31 c0                	xor    %eax,%eax
ffffffff80003006:	31 f6                	xor    %esi,%esi
ffffffff80003008:	e8 33 00 00 00       	call   ffffffff80003040 <atomic_store_u32>
ffffffff8000300d:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80003011:	5d                   	pop    %rbp
ffffffff80003012:	c3                   	ret
ffffffff80003013:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000301a:	84 00 00 00 00 00 

ffffffff80003020 <spinlock_irq_restore>:
ffffffff80003020:	55                   	push   %rbp
ffffffff80003021:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003024:	50                   	push   %rax
ffffffff80003025:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80003029:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000302d:	50                   	push   %rax
ffffffff8000302e:	9d                   	popf
ffffffff8000302f:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80003033:	5d                   	pop    %rbp
ffffffff80003034:	c3                   	ret
ffffffff80003035:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000303c:	00 00 00 00 

ffffffff80003040 <atomic_store_u32>:
ffffffff80003040:	55                   	push   %rbp
ffffffff80003041:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003044:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003048:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000304c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000304f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003053:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff80003056:	89 4d f0             	mov    %ecx,-0x10(%rbp)
ffffffff80003059:	8b 4d f0             	mov    -0x10(%rbp),%ecx
ffffffff8000305c:	89 08                	mov    %ecx,(%rax)
ffffffff8000305e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80003062:	5d                   	pop    %rbp
ffffffff80003063:	c3                   	ret
ffffffff80003064:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000306b:	00 00 00 00 00 

ffffffff80003070 <rwlock_read_acquire>:
ffffffff80003070:	55                   	push   %rbp
ffffffff80003071:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003074:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003078:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000307c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003080:	e8 5b 00 00 00       	call   ffffffff800030e0 <atomic_load_u32>
ffffffff80003085:	83 f8 00             	cmp    $0x0,%eax
ffffffff80003088:	76 07                	jbe    ffffffff80003091 <rwlock_read_acquire+0x21>
ffffffff8000308a:	e8 21 ff ff ff       	call   ffffffff80002fb0 <cpu_relax>
ffffffff8000308f:	eb eb                	jmp    ffffffff8000307c <rwlock_read_acquire+0xc>
ffffffff80003091:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003095:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80003099:	e8 42 00 00 00       	call   ffffffff800030e0 <atomic_load_u32>
ffffffff8000309e:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff800030a1:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%rbp)
ffffffff800030a5:	74 21                	je     ffffffff800030c8 <rwlock_read_acquire+0x58>
ffffffff800030a7:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800030ab:	48 83 c7 04          	add    $0x4,%rdi
ffffffff800030af:	8b 55 f4             	mov    -0xc(%rbp),%edx
ffffffff800030b2:	83 c2 01             	add    $0x1,%edx
ffffffff800030b5:	48 8d 75 f4          	lea    -0xc(%rbp),%rsi
ffffffff800030b9:	e8 92 fe ff ff       	call   ffffffff80002f50 <atomic_compare_exchange_u32>
ffffffff800030be:	a8 01                	test   $0x1,%al
ffffffff800030c0:	75 02                	jne    ffffffff800030c4 <rwlock_read_acquire+0x54>
ffffffff800030c2:	eb 02                	jmp    ffffffff800030c6 <rwlock_read_acquire+0x56>
ffffffff800030c4:	eb 09                	jmp    ffffffff800030cf <rwlock_read_acquire+0x5f>
ffffffff800030c6:	eb 00                	jmp    ffffffff800030c8 <rwlock_read_acquire+0x58>
ffffffff800030c8:	e8 e3 fe ff ff       	call   ffffffff80002fb0 <cpu_relax>
ffffffff800030cd:	eb ad                	jmp    ffffffff8000307c <rwlock_read_acquire+0xc>
ffffffff800030cf:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800030d3:	5d                   	pop    %rbp
ffffffff800030d4:	c3                   	ret
ffffffff800030d5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800030dc:	00 00 00 00 

ffffffff800030e0 <atomic_load_u32>:
ffffffff800030e0:	55                   	push   %rbp
ffffffff800030e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800030e4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800030e8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800030ec:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800030f0:	8b 00                	mov    (%rax),%eax
ffffffff800030f2:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff800030f5:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800030f8:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800030fc:	5d                   	pop    %rbp
ffffffff800030fd:	c3                   	ret
ffffffff800030fe:	66 90                	xchg   %ax,%ax

ffffffff80003100 <rwlock_read_release>:
ffffffff80003100:	55                   	push   %rbp
ffffffff80003101:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003104:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003108:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000310c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003110:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80003114:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80003119:	e8 a2 fe ff ff       	call   ffffffff80002fc0 <atomic_fetch_sub_u32>
ffffffff8000311e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80003122:	5d                   	pop    %rbp
ffffffff80003123:	c3                   	ret
ffffffff80003124:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000312b:	00 00 00 00 00 

ffffffff80003130 <spinlock_acquire>:
ffffffff80003130:	55                   	push   %rbp
ffffffff80003131:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003134:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003138:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000313c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003140:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80003145:	e8 d6 fd ff ff       	call   ffffffff80002f20 <atomic_fetch_add_u32>
ffffffff8000314a:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff8000314d:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003151:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80003155:	e8 86 ff ff ff       	call   ffffffff800030e0 <atomic_load_u32>
ffffffff8000315a:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff8000315d:	74 07                	je     ffffffff80003166 <spinlock_acquire+0x36>
ffffffff8000315f:	e8 4c fe ff ff       	call   ffffffff80002fb0 <cpu_relax>
ffffffff80003164:	eb e7                	jmp    ffffffff8000314d <spinlock_acquire+0x1d>
ffffffff80003166:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000316a:	5d                   	pop    %rbp
ffffffff8000316b:	c3                   	ret
ffffffff8000316c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80003170 <spinlock_release>:
ffffffff80003170:	55                   	push   %rbp
ffffffff80003171:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003174:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003178:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000317c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003180:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80003184:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80003189:	e8 92 fd ff ff       	call   ffffffff80002f20 <atomic_fetch_add_u32>
ffffffff8000318e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80003192:	5d                   	pop    %rbp
ffffffff80003193:	c3                   	ret
ffffffff80003194:	cc                   	int3
ffffffff80003195:	cc                   	int3
ffffffff80003196:	cc                   	int3
ffffffff80003197:	cc                   	int3
ffffffff80003198:	cc                   	int3
ffffffff80003199:	cc                   	int3
ffffffff8000319a:	cc                   	int3
ffffffff8000319b:	cc                   	int3
ffffffff8000319c:	cc                   	int3
ffffffff8000319d:	cc                   	int3
ffffffff8000319e:	cc                   	int3
ffffffff8000319f:	cc                   	int3

ffffffff800031a0 <scheduler_get_min_vruntime>:
ffffffff800031a0:	55                   	push   %rbp
ffffffff800031a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800031a4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800031a8:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff800031af:	e8 2c 00 00 00       	call   ffffffff800031e0 <spinlock_acquire_irqsave>
ffffffff800031b4:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800031b8:	48 8b 05 41 c4 10 00 	mov    0x10c441(%rip),%rax        # ffffffff8010f600 <global_min_vruntime>
ffffffff800031bf:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800031c3:	48 8b 75 f8          	mov    -0x8(%rbp),%rsi
ffffffff800031c7:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff800031ce:	e8 3d 00 00 00       	call   ffffffff80003210 <spinlock_release_irqrestore>
ffffffff800031d3:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800031d7:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800031db:	5d                   	pop    %rbp
ffffffff800031dc:	c3                   	ret
ffffffff800031dd:	0f 1f 00             	nopl   (%rax)

ffffffff800031e0 <spinlock_acquire_irqsave>:
ffffffff800031e0:	55                   	push   %rbp
ffffffff800031e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800031e4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800031e8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800031ec:	e8 4f 06 00 00       	call   ffffffff80003840 <spinlock_irq_save>
ffffffff800031f1:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800031f5:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800031f9:	e8 62 06 00 00       	call   ffffffff80003860 <spinlock_acquire>
ffffffff800031fe:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80003202:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80003206:	5d                   	pop    %rbp
ffffffff80003207:	c3                   	ret
ffffffff80003208:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000320f:	00 

ffffffff80003210 <spinlock_release_irqrestore>:
ffffffff80003210:	55                   	push   %rbp
ffffffff80003211:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003214:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003218:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000321c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80003220:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003224:	e8 d7 06 00 00       	call   ffffffff80003900 <spinlock_release>
ffffffff80003229:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000322d:	e8 fe 06 00 00       	call   ffffffff80003930 <spinlock_irq_restore>
ffffffff80003232:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80003236:	5d                   	pop    %rbp
ffffffff80003237:	c3                   	ret
ffffffff80003238:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000323f:	00 

ffffffff80003240 <scheduler_enqueue>:
ffffffff80003240:	55                   	push   %rbp
ffffffff80003241:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003244:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80003248:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000324c:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80003251:	75 05                	jne    ffffffff80003258 <scheduler_enqueue+0x18>
ffffffff80003253:	e9 65 02 00 00       	jmp    ffffffff800034bd <scheduler_enqueue+0x27d>
ffffffff80003258:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff8000325f:	e8 7c ff ff ff       	call   ffffffff800031e0 <spinlock_acquire_irqsave>
ffffffff80003264:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80003268:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000326c:	83 78 28 03          	cmpl   $0x3,0x28(%rax)
ffffffff80003270:	74 0a                	je     ffffffff8000327c <scheduler_enqueue+0x3c>
ffffffff80003272:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003276:	83 78 28 02          	cmpl   $0x2,0x28(%rax)
ffffffff8000327a:	75 15                	jne    ffffffff80003291 <scheduler_enqueue+0x51>
ffffffff8000327c:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff80003280:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff80003287:	e8 84 ff ff ff       	call   ffffffff80003210 <spinlock_release_irqrestore>
ffffffff8000328c:	e9 2c 02 00 00       	jmp    ffffffff800034bd <scheduler_enqueue+0x27d>
ffffffff80003291:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003295:	c7 40 28 04 00 00 00 	movl   $0x4,0x28(%rax)
ffffffff8000329c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800032a0:	48 c7 80 50 02 00 00 	movq   $0x0,0x250(%rax)
ffffffff800032a7:	00 00 00 00 
ffffffff800032ab:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800032af:	83 b8 58 02 00 00 00 	cmpl   $0x0,0x258(%rax)
ffffffff800032b6:	0f 85 ad 01 00 00    	jne    ffffffff80003469 <scheduler_enqueue+0x229>
ffffffff800032bc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800032c0:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff800032c7:	48 8b 0d 32 c3 10 00 	mov    0x10c332(%rip),%rcx        # ffffffff8010f600 <global_min_vruntime>
ffffffff800032ce:	48 39 c8             	cmp    %rcx,%rax
ffffffff800032d1:	0f 83 97 00 00 00    	jae    ffffffff8000336e <scheduler_enqueue+0x12e>
ffffffff800032d7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800032db:	48 83 b8 60 02 00 00 	cmpq   $0x0,0x260(%rax)
ffffffff800032e2:	00 
ffffffff800032e3:	74 11                	je     ffffffff800032f6 <scheduler_enqueue+0xb6>
ffffffff800032e5:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800032e9:	48 8b 80 60 02 00 00 	mov    0x260(%rax),%rax
ffffffff800032f0:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800032f4:	eb 0b                	jmp    ffffffff80003301 <scheduler_enqueue+0xc1>
ffffffff800032f6:	b8 01 00 00 00       	mov    $0x1,%eax
ffffffff800032fb:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800032ff:	eb 00                	jmp    ffffffff80003301 <scheduler_enqueue+0xc1>
ffffffff80003301:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80003305:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80003309:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff8000330d:	31 c0                	xor    %eax,%eax
ffffffff8000330f:	89 c2                	mov    %eax,%edx
ffffffff80003311:	b8 40 42 0f 00       	mov    $0xf4240,%eax
ffffffff80003316:	48 f7 f1             	div    %rcx
ffffffff80003319:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000331d:	48 8b 05 dc c2 10 00 	mov    0x10c2dc(%rip),%rax        # ffffffff8010f600 <global_min_vruntime>
ffffffff80003324:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
ffffffff80003328:	76 33                	jbe    ffffffff8000335d <scheduler_enqueue+0x11d>
ffffffff8000332a:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000332e:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff80003335:	48 8b 0d c4 c2 10 00 	mov    0x10c2c4(%rip),%rcx        # ffffffff8010f600 <global_min_vruntime>
ffffffff8000333c:	48 2b 4d e0          	sub    -0x20(%rbp),%rcx
ffffffff80003340:	48 39 c8             	cmp    %rcx,%rax
ffffffff80003343:	73 16                	jae    ffffffff8000335b <scheduler_enqueue+0x11b>
ffffffff80003345:	48 8b 0d b4 c2 10 00 	mov    0x10c2b4(%rip),%rcx        # ffffffff8010f600 <global_min_vruntime>
ffffffff8000334c:	48 2b 4d e0          	sub    -0x20(%rbp),%rcx
ffffffff80003350:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003354:	48 89 88 68 02 00 00 	mov    %rcx,0x268(%rax)
ffffffff8000335b:	eb 0f                	jmp    ffffffff8000336c <scheduler_enqueue+0x12c>
ffffffff8000335d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003361:	48 c7 80 68 02 00 00 	movq   $0x0,0x268(%rax)
ffffffff80003368:	00 00 00 00 
ffffffff8000336c:	eb 00                	jmp    ffffffff8000336e <scheduler_enqueue+0x12e>
ffffffff8000336e:	48 8b 05 93 c2 10 00 	mov    0x10c293(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff80003375:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80003379:	74 1b                	je     ffffffff80003396 <scheduler_enqueue+0x156>
ffffffff8000337b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000337f:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff80003386:	48 8b 0d 7b c2 10 00 	mov    0x10c27b(%rip),%rcx        # ffffffff8010f608 <normal_run_queue_head>
ffffffff8000338d:	48 3b 81 68 02 00 00 	cmp    0x268(%rcx),%rax
ffffffff80003394:	73 22                	jae    ffffffff800033b8 <scheduler_enqueue+0x178>
ffffffff80003396:	48 8b 0d 6b c2 10 00 	mov    0x10c26b(%rip),%rcx        # ffffffff8010f608 <normal_run_queue_head>
ffffffff8000339d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800033a1:	48 89 88 50 02 00 00 	mov    %rcx,0x250(%rax)
ffffffff800033a8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800033ac:	48 89 05 55 c2 10 00 	mov    %rax,0x10c255(%rip)        # ffffffff8010f608 <normal_run_queue_head>
ffffffff800033b3:	e9 80 00 00 00       	jmp    ffffffff80003438 <scheduler_enqueue+0x1f8>
ffffffff800033b8:	48 8b 05 49 c2 10 00 	mov    0x10c249(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff800033bf:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800033c3:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff800033c7:	31 c0                	xor    %eax,%eax
ffffffff800033c9:	48 83 b9 50 02 00 00 	cmpq   $0x0,0x250(%rcx)
ffffffff800033d0:	00 
ffffffff800033d1:	88 45 cf             	mov    %al,-0x31(%rbp)
ffffffff800033d4:	74 23                	je     ffffffff800033f9 <scheduler_enqueue+0x1b9>
ffffffff800033d6:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800033da:	48 8b 80 50 02 00 00 	mov    0x250(%rax),%rax
ffffffff800033e1:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff800033e8:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff800033ec:	48 3b 81 68 02 00 00 	cmp    0x268(%rcx),%rax
ffffffff800033f3:	0f 96 c0             	setbe  %al
ffffffff800033f6:	88 45 cf             	mov    %al,-0x31(%rbp)
ffffffff800033f9:	8a 45 cf             	mov    -0x31(%rbp),%al
ffffffff800033fc:	a8 01                	test   $0x1,%al
ffffffff800033fe:	75 02                	jne    ffffffff80003402 <scheduler_enqueue+0x1c2>
ffffffff80003400:	eb 11                	jmp    ffffffff80003413 <scheduler_enqueue+0x1d3>
ffffffff80003402:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80003406:	48 8b 80 50 02 00 00 	mov    0x250(%rax),%rax
ffffffff8000340d:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80003411:	eb b0                	jmp    ffffffff800033c3 <scheduler_enqueue+0x183>
ffffffff80003413:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80003417:	48 8b 88 50 02 00 00 	mov    0x250(%rax),%rcx
ffffffff8000341e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003422:	48 89 88 50 02 00 00 	mov    %rcx,0x250(%rax)
ffffffff80003429:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff8000342d:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80003431:	48 89 88 50 02 00 00 	mov    %rcx,0x250(%rax)
ffffffff80003438:	48 8b 05 c9 c1 10 00 	mov    0x10c1c9(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff8000343f:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff80003446:	48 8b 0d b3 c1 10 00 	mov    0x10c1b3(%rip),%rcx        # ffffffff8010f600 <global_min_vruntime>
ffffffff8000344d:	48 39 c8             	cmp    %rcx,%rax
ffffffff80003450:	76 15                	jbe    ffffffff80003467 <scheduler_enqueue+0x227>
ffffffff80003452:	48 8b 05 af c1 10 00 	mov    0x10c1af(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff80003459:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff80003460:	48 89 05 99 c1 10 00 	mov    %rax,0x10c199(%rip)        # ffffffff8010f600 <global_min_vruntime>
ffffffff80003467:	eb 44                	jmp    ffffffff800034ad <scheduler_enqueue+0x26d>
ffffffff80003469:	48 8b 05 a0 c1 10 00 	mov    0x10c1a0(%rip),%rax        # ffffffff8010f610 <background_run_queue_head>
ffffffff80003470:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80003474:	75 18                	jne    ffffffff8000348e <scheduler_enqueue+0x24e>
ffffffff80003476:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000347a:	48 89 05 8f c1 10 00 	mov    %rax,0x10c18f(%rip)        # ffffffff8010f610 <background_run_queue_head>
ffffffff80003481:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003485:	48 89 05 8c c1 10 00 	mov    %rax,0x10c18c(%rip)        # ffffffff8010f618 <background_run_queue_tail>
ffffffff8000348c:	eb 1d                	jmp    ffffffff800034ab <scheduler_enqueue+0x26b>
ffffffff8000348e:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80003492:	48 8b 05 7f c1 10 00 	mov    0x10c17f(%rip),%rax        # ffffffff8010f618 <background_run_queue_tail>
ffffffff80003499:	48 89 88 50 02 00 00 	mov    %rcx,0x250(%rax)
ffffffff800034a0:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800034a4:	48 89 05 6d c1 10 00 	mov    %rax,0x10c16d(%rip)        # ffffffff8010f618 <background_run_queue_tail>
ffffffff800034ab:	eb 00                	jmp    ffffffff800034ad <scheduler_enqueue+0x26d>
ffffffff800034ad:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff800034b1:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff800034b8:	e8 53 fd ff ff       	call   ffffffff80003210 <spinlock_release_irqrestore>
ffffffff800034bd:	48 83 c4 40          	add    $0x40,%rsp
ffffffff800034c1:	5d                   	pop    %rbp
ffffffff800034c2:	c3                   	ret
ffffffff800034c3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800034ca:	84 00 00 00 00 00 

ffffffff800034d0 <scheduler_dequeue>:
ffffffff800034d0:	55                   	push   %rbp
ffffffff800034d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800034d4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800034d8:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff800034df:	e8 fc fc ff ff       	call   ffffffff800031e0 <spinlock_acquire_irqsave>
ffffffff800034e4:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800034e8:	48 c7 45 f0 00 00 00 	movq   $0x0,-0x10(%rbp)
ffffffff800034ef:	00 
ffffffff800034f0:	48 8b 05 11 c1 10 00 	mov    0x10c111(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff800034f7:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800034fb:	74 5b                	je     ffffffff80003558 <scheduler_dequeue+0x88>
ffffffff800034fd:	48 8b 05 04 c1 10 00 	mov    0x10c104(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff80003504:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80003508:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000350c:	48 8b 80 50 02 00 00 	mov    0x250(%rax),%rax
ffffffff80003513:	48 89 05 ee c0 10 00 	mov    %rax,0x10c0ee(%rip)        # ffffffff8010f608 <normal_run_queue_head>
ffffffff8000351a:	48 8b 05 e7 c0 10 00 	mov    0x10c0e7(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff80003521:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80003525:	74 2f                	je     ffffffff80003556 <scheduler_dequeue+0x86>
ffffffff80003527:	48 8b 05 da c0 10 00 	mov    0x10c0da(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff8000352e:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff80003535:	48 8b 0d c4 c0 10 00 	mov    0x10c0c4(%rip),%rcx        # ffffffff8010f600 <global_min_vruntime>
ffffffff8000353c:	48 39 c8             	cmp    %rcx,%rax
ffffffff8000353f:	76 15                	jbe    ffffffff80003556 <scheduler_dequeue+0x86>
ffffffff80003541:	48 8b 05 c0 c0 10 00 	mov    0x10c0c0(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff80003548:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff8000354f:	48 89 05 aa c0 10 00 	mov    %rax,0x10c0aa(%rip)        # ffffffff8010f600 <global_min_vruntime>
ffffffff80003556:	eb 46                	jmp    ffffffff8000359e <scheduler_dequeue+0xce>
ffffffff80003558:	48 8b 05 b1 c0 10 00 	mov    0x10c0b1(%rip),%rax        # ffffffff8010f610 <background_run_queue_head>
ffffffff8000355f:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80003563:	74 37                	je     ffffffff8000359c <scheduler_dequeue+0xcc>
ffffffff80003565:	48 8b 05 a4 c0 10 00 	mov    0x10c0a4(%rip),%rax        # ffffffff8010f610 <background_run_queue_head>
ffffffff8000356c:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80003570:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80003574:	48 8b 80 50 02 00 00 	mov    0x250(%rax),%rax
ffffffff8000357b:	48 89 05 8e c0 10 00 	mov    %rax,0x10c08e(%rip)        # ffffffff8010f610 <background_run_queue_head>
ffffffff80003582:	48 8b 05 87 c0 10 00 	mov    0x10c087(%rip),%rax        # ffffffff8010f610 <background_run_queue_head>
ffffffff80003589:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff8000358d:	75 0b                	jne    ffffffff8000359a <scheduler_dequeue+0xca>
ffffffff8000358f:	48 c7 05 7e c0 10 00 	movq   $0x0,0x10c07e(%rip)        # ffffffff8010f618 <background_run_queue_tail>
ffffffff80003596:	00 00 00 00 
ffffffff8000359a:	eb 00                	jmp    ffffffff8000359c <scheduler_dequeue+0xcc>
ffffffff8000359c:	eb 00                	jmp    ffffffff8000359e <scheduler_dequeue+0xce>
ffffffff8000359e:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800035a3:	74 1a                	je     ffffffff800035bf <scheduler_dequeue+0xef>
ffffffff800035a5:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800035a9:	48 c7 80 50 02 00 00 	movq   $0x0,0x250(%rax)
ffffffff800035b0:	00 00 00 00 
ffffffff800035b4:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800035b8:	c7 40 28 01 00 00 00 	movl   $0x1,0x28(%rax)
ffffffff800035bf:	48 8b 75 f8          	mov    -0x8(%rbp),%rsi
ffffffff800035c3:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff800035ca:	e8 41 fc ff ff       	call   ffffffff80003210 <spinlock_release_irqrestore>
ffffffff800035cf:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800035d3:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800035d7:	5d                   	pop    %rbp
ffffffff800035d8:	c3                   	ret
ffffffff800035d9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff800035e0 <scheduler_yield>:
ffffffff800035e0:	55                   	push   %rbp
ffffffff800035e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800035e4:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff800035e8:	40 88 f8             	mov    %dil,%al
ffffffff800035eb:	24 01                	and    $0x1,%al
ffffffff800035ed:	88 45 ff             	mov    %al,-0x1(%rbp)
ffffffff800035f0:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff800035f7:	e8 e4 fb ff ff       	call   ffffffff800031e0 <spinlock_acquire_irqsave>
ffffffff800035fc:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80003600:	e8 fb 10 00 00       	call   ffffffff80004700 <thread_get_current>
ffffffff80003605:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80003609:	f6 45 ff 01          	testb  $0x1,-0x1(%rbp)
ffffffff8000360d:	74 77                	je     ffffffff80003686 <scheduler_yield+0xa6>
ffffffff8000360f:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80003614:	74 70                	je     ffffffff80003686 <scheduler_yield+0xa6>
ffffffff80003616:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000361a:	83 78 28 01          	cmpl   $0x1,0x28(%rax)
ffffffff8000361e:	75 66                	jne    ffffffff80003686 <scheduler_yield+0xa6>
ffffffff80003620:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80003624:	83 b8 58 02 00 00 00 	cmpl   $0x0,0x258(%rax)
ffffffff8000362b:	75 59                	jne    ffffffff80003686 <scheduler_yield+0xa6>
ffffffff8000362d:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80003631:	48 83 b8 60 02 00 00 	cmpq   $0x0,0x260(%rax)
ffffffff80003638:	00 
ffffffff80003639:	74 11                	je     ffffffff8000364c <scheduler_yield+0x6c>
ffffffff8000363b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000363f:	48 8b 80 60 02 00 00 	mov    0x260(%rax),%rax
ffffffff80003646:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff8000364a:	eb 0b                	jmp    ffffffff80003657 <scheduler_yield+0x77>
ffffffff8000364c:	b8 01 00 00 00       	mov    $0x1,%eax
ffffffff80003651:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80003655:	eb 00                	jmp    ffffffff80003657 <scheduler_yield+0x77>
ffffffff80003657:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff8000365b:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000365f:	b8 40 42 0f 00       	mov    $0xf4240,%eax
ffffffff80003664:	31 c9                	xor    %ecx,%ecx
ffffffff80003666:	89 ca                	mov    %ecx,%edx
ffffffff80003668:	48 f7 75 e0          	divq   -0x20(%rbp)
ffffffff8000366c:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80003670:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff80003674:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80003678:	48 03 88 68 02 00 00 	add    0x268(%rax),%rcx
ffffffff8000367f:	48 89 88 68 02 00 00 	mov    %rcx,0x268(%rax)
ffffffff80003686:	48 c7 45 d0 00 00 00 	movq   $0x0,-0x30(%rbp)
ffffffff8000368d:	00 
ffffffff8000368e:	48 8b 05 73 bf 10 00 	mov    0x10bf73(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff80003695:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80003699:	74 5b                	je     ffffffff800036f6 <scheduler_yield+0x116>
ffffffff8000369b:	48 8b 05 66 bf 10 00 	mov    0x10bf66(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff800036a2:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800036a6:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff800036aa:	48 8b 80 50 02 00 00 	mov    0x250(%rax),%rax
ffffffff800036b1:	48 89 05 50 bf 10 00 	mov    %rax,0x10bf50(%rip)        # ffffffff8010f608 <normal_run_queue_head>
ffffffff800036b8:	48 8b 05 49 bf 10 00 	mov    0x10bf49(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff800036bf:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800036c3:	74 2f                	je     ffffffff800036f4 <scheduler_yield+0x114>
ffffffff800036c5:	48 8b 05 3c bf 10 00 	mov    0x10bf3c(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff800036cc:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff800036d3:	48 8b 0d 26 bf 10 00 	mov    0x10bf26(%rip),%rcx        # ffffffff8010f600 <global_min_vruntime>
ffffffff800036da:	48 39 c8             	cmp    %rcx,%rax
ffffffff800036dd:	76 15                	jbe    ffffffff800036f4 <scheduler_yield+0x114>
ffffffff800036df:	48 8b 05 22 bf 10 00 	mov    0x10bf22(%rip),%rax        # ffffffff8010f608 <normal_run_queue_head>
ffffffff800036e6:	48 8b 80 68 02 00 00 	mov    0x268(%rax),%rax
ffffffff800036ed:	48 89 05 0c bf 10 00 	mov    %rax,0x10bf0c(%rip)        # ffffffff8010f600 <global_min_vruntime>
ffffffff800036f4:	eb 46                	jmp    ffffffff8000373c <scheduler_yield+0x15c>
ffffffff800036f6:	48 8b 05 13 bf 10 00 	mov    0x10bf13(%rip),%rax        # ffffffff8010f610 <background_run_queue_head>
ffffffff800036fd:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80003701:	74 37                	je     ffffffff8000373a <scheduler_yield+0x15a>
ffffffff80003703:	48 8b 05 06 bf 10 00 	mov    0x10bf06(%rip),%rax        # ffffffff8010f610 <background_run_queue_head>
ffffffff8000370a:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff8000370e:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80003712:	48 8b 80 50 02 00 00 	mov    0x250(%rax),%rax
ffffffff80003719:	48 89 05 f0 be 10 00 	mov    %rax,0x10bef0(%rip)        # ffffffff8010f610 <background_run_queue_head>
ffffffff80003720:	48 8b 05 e9 be 10 00 	mov    0x10bee9(%rip),%rax        # ffffffff8010f610 <background_run_queue_head>
ffffffff80003727:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff8000372b:	75 0b                	jne    ffffffff80003738 <scheduler_yield+0x158>
ffffffff8000372d:	48 c7 05 e0 be 10 00 	movq   $0x0,0x10bee0(%rip)        # ffffffff8010f618 <background_run_queue_tail>
ffffffff80003734:	00 00 00 00 
ffffffff80003738:	eb 00                	jmp    ffffffff8000373a <scheduler_yield+0x15a>
ffffffff8000373a:	eb 00                	jmp    ffffffff8000373c <scheduler_yield+0x15c>
ffffffff8000373c:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff80003741:	75 6a                	jne    ffffffff800037ad <scheduler_yield+0x1cd>
ffffffff80003743:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80003748:	74 51                	je     ffffffff8000379b <scheduler_yield+0x1bb>
ffffffff8000374a:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000374e:	83 78 28 03          	cmpl   $0x3,0x28(%rax)
ffffffff80003752:	75 47                	jne    ffffffff8000379b <scheduler_yield+0x1bb>
ffffffff80003754:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff80003759:	0f 32                	rdmsr
ffffffff8000375b:	89 45 cc             	mov    %eax,-0x34(%rbp)
ffffffff8000375e:	89 55 c8             	mov    %edx,-0x38(%rbp)
ffffffff80003761:	8b 45 c8             	mov    -0x38(%rbp),%eax
ffffffff80003764:	48 c1 e0 20          	shl    $0x20,%rax
ffffffff80003768:	8b 4d cc             	mov    -0x34(%rbp),%ecx
ffffffff8000376b:	48 09 c8             	or     %rcx,%rax
ffffffff8000376e:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80003772:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003776:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff8000377a:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff8000377e:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff80003785:	e8 86 fa ff ff       	call   ffffffff80003210 <spinlock_release_irqrestore>
ffffffff8000378a:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000378e:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80003792:	48 8b 70 28          	mov    0x28(%rax),%rsi
ffffffff80003796:	e8 c9 13 00 00       	call   ffffffff80004b64 <thread_reap_and_halt>
ffffffff8000379b:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff8000379f:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff800037a6:	e8 65 fa ff ff       	call   ffffffff80003210 <spinlock_release_irqrestore>
ffffffff800037ab:	eb 53                	jmp    ffffffff80003800 <scheduler_yield+0x220>
ffffffff800037ad:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff800037b1:	48 c7 80 50 02 00 00 	movq   $0x0,0x250(%rax)
ffffffff800037b8:	00 00 00 00 
ffffffff800037bc:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff800037c0:	c7 40 28 01 00 00 00 	movl   $0x1,0x28(%rax)
ffffffff800037c7:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff800037cc:	74 15                	je     ffffffff800037e3 <scheduler_yield+0x203>
ffffffff800037ce:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800037d2:	83 78 28 01          	cmpl   $0x1,0x28(%rax)
ffffffff800037d6:	75 0b                	jne    ffffffff800037e3 <scheduler_yield+0x203>
ffffffff800037d8:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800037dc:	c7 40 28 04 00 00 00 	movl   $0x4,0x28(%rax)
ffffffff800037e3:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff800037e7:	48 c7 c7 f8 f5 10 80 	mov    $0xffffffff8010f5f8,%rdi
ffffffff800037ee:	e8 1d fa ff ff       	call   ffffffff80003210 <spinlock_release_irqrestore>
ffffffff800037f3:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff800037f7:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff800037fb:	e8 c0 0d 00 00       	call   ffffffff800045c0 <thread_switch>
ffffffff80003800:	48 83 c4 50          	add    $0x50,%rsp
ffffffff80003804:	5d                   	pop    %rbp
ffffffff80003805:	c3                   	ret
ffffffff80003806:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff8000380d:	00 00 00 

ffffffff80003810 <timer_interrupt_handler>:
ffffffff80003810:	55                   	push   %rbp
ffffffff80003811:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003814:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003818:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000381c:	e8 1f d7 ff ff       	call   ffffffff80000f40 <lapic_send_eoi>
ffffffff80003821:	bf 01 00 00 00       	mov    $0x1,%edi
ffffffff80003826:	e8 b5 fd ff ff       	call   ffffffff800035e0 <scheduler_yield>
ffffffff8000382b:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000382f:	5d                   	pop    %rbp
ffffffff80003830:	c3                   	ret
ffffffff80003831:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80003838:	0f 1f 84 00 00 00 00 
ffffffff8000383f:	00 

ffffffff80003840 <spinlock_irq_save>:
ffffffff80003840:	55                   	push   %rbp
ffffffff80003841:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003844:	50                   	push   %rax
ffffffff80003845:	9c                   	pushf
ffffffff80003846:	58                   	pop    %rax
ffffffff80003847:	fa                   	cli
ffffffff80003848:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000384c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003850:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80003854:	5d                   	pop    %rbp
ffffffff80003855:	c3                   	ret
ffffffff80003856:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff8000385d:	00 00 00 

ffffffff80003860 <spinlock_acquire>:
ffffffff80003860:	55                   	push   %rbp
ffffffff80003861:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003864:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003868:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000386c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003870:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80003875:	e8 26 00 00 00       	call   ffffffff800038a0 <atomic_fetch_add_u32>
ffffffff8000387a:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff8000387d:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003881:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80003885:	e8 46 00 00 00       	call   ffffffff800038d0 <atomic_load_u32>
ffffffff8000388a:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff8000388d:	74 07                	je     ffffffff80003896 <spinlock_acquire+0x36>
ffffffff8000388f:	e8 5c 00 00 00       	call   ffffffff800038f0 <cpu_relax>
ffffffff80003894:	eb e7                	jmp    ffffffff8000387d <spinlock_acquire+0x1d>
ffffffff80003896:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000389a:	5d                   	pop    %rbp
ffffffff8000389b:	c3                   	ret
ffffffff8000389c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff800038a0 <atomic_fetch_add_u32>:
ffffffff800038a0:	55                   	push   %rbp
ffffffff800038a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800038a4:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff800038a8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800038ac:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff800038af:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff800038b3:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800038b6:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff800038b9:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff800038bc:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff800038c0:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff800038c3:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff800038c6:	48 83 c4 18          	add    $0x18,%rsp
ffffffff800038ca:	5d                   	pop    %rbp
ffffffff800038cb:	c3                   	ret
ffffffff800038cc:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff800038d0 <atomic_load_u32>:
ffffffff800038d0:	55                   	push   %rbp
ffffffff800038d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800038d4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800038d8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800038dc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800038e0:	8b 00                	mov    (%rax),%eax
ffffffff800038e2:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff800038e5:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800038e8:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800038ec:	5d                   	pop    %rbp
ffffffff800038ed:	c3                   	ret
ffffffff800038ee:	66 90                	xchg   %ax,%ax

ffffffff800038f0 <cpu_relax>:
ffffffff800038f0:	55                   	push   %rbp
ffffffff800038f1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800038f4:	f3 90                	pause
ffffffff800038f6:	5d                   	pop    %rbp
ffffffff800038f7:	c3                   	ret
ffffffff800038f8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800038ff:	00 

ffffffff80003900 <spinlock_release>:
ffffffff80003900:	55                   	push   %rbp
ffffffff80003901:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003904:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003908:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000390c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003910:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80003914:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80003919:	e8 82 ff ff ff       	call   ffffffff800038a0 <atomic_fetch_add_u32>
ffffffff8000391e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80003922:	5d                   	pop    %rbp
ffffffff80003923:	c3                   	ret
ffffffff80003924:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000392b:	00 00 00 00 00 

ffffffff80003930 <spinlock_irq_restore>:
ffffffff80003930:	55                   	push   %rbp
ffffffff80003931:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003934:	50                   	push   %rax
ffffffff80003935:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80003939:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000393d:	50                   	push   %rax
ffffffff8000393e:	9d                   	popf
ffffffff8000393f:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80003943:	5d                   	pop    %rbp
ffffffff80003944:	c3                   	ret
ffffffff80003945:	cc                   	int3
ffffffff80003946:	cc                   	int3
ffffffff80003947:	cc                   	int3
ffffffff80003948:	cc                   	int3
ffffffff80003949:	cc                   	int3
ffffffff8000394a:	cc                   	int3
ffffffff8000394b:	cc                   	int3
ffffffff8000394c:	cc                   	int3
ffffffff8000394d:	cc                   	int3
ffffffff8000394e:	cc                   	int3
ffffffff8000394f:	cc                   	int3

ffffffff80003950 <run_phase47_tests>:
ffffffff80003950:	55                   	push   %rbp
ffffffff80003951:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003954:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80003958:	48 c7 c7 a8 b2 00 80 	mov    $0xffffffff8000b2a8,%rdi
ffffffff8000395f:	e8 0c d7 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003964:	31 c0                	xor    %eax,%eax
ffffffff80003966:	31 c0                	xor    %eax,%eax
ffffffff80003968:	48 c7 c2 40 3a 00 80 	mov    $0xffffffff80003a40,%rdx
ffffffff8000396f:	31 f6                	xor    %esi,%esi
ffffffff80003971:	89 f1                	mov    %esi,%ecx
ffffffff80003973:	48 89 cf             	mov    %rcx,%rdi
ffffffff80003976:	e8 c5 04 00 00       	call   ffffffff80003e40 <thread_create>
ffffffff8000397b:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000397f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80003983:	48 c7 80 60 02 00 00 	movq   $0x400,0x260(%rax)
ffffffff8000398a:	00 04 00 00 
ffffffff8000398e:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80003992:	e8 a9 f8 ff ff       	call   ffffffff80003240 <scheduler_enqueue>
ffffffff80003997:	31 c0                	xor    %eax,%eax
ffffffff80003999:	31 c0                	xor    %eax,%eax
ffffffff8000399b:	48 c7 c2 30 3d 00 80 	mov    $0xffffffff80003d30,%rdx
ffffffff800039a2:	31 f6                	xor    %esi,%esi
ffffffff800039a4:	89 f1                	mov    %esi,%ecx
ffffffff800039a6:	48 89 cf             	mov    %rcx,%rdi
ffffffff800039a9:	e8 92 04 00 00       	call   ffffffff80003e40 <thread_create>
ffffffff800039ae:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800039b2:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800039b6:	48 c7 80 60 02 00 00 	movq   $0x400,0x260(%rax)
ffffffff800039bd:	00 04 00 00 
ffffffff800039c1:	31 c0                	xor    %eax,%eax
ffffffff800039c3:	31 c0                	xor    %eax,%eax
ffffffff800039c5:	48 c7 c2 70 3d 00 80 	mov    $0xffffffff80003d70,%rdx
ffffffff800039cc:	31 f6                	xor    %esi,%esi
ffffffff800039ce:	89 f1                	mov    %esi,%ecx
ffffffff800039d0:	48 89 cf             	mov    %rcx,%rdi
ffffffff800039d3:	e8 68 04 00 00       	call   ffffffff80003e40 <thread_create>
ffffffff800039d8:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800039dc:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800039e0:	48 c7 80 60 02 00 00 	movq   $0x800,0x260(%rax)
ffffffff800039e7:	00 08 00 00 
ffffffff800039eb:	31 c0                	xor    %eax,%eax
ffffffff800039ed:	31 c0                	xor    %eax,%eax
ffffffff800039ef:	48 c7 c2 b0 3d 00 80 	mov    $0xffffffff80003db0,%rdx
ffffffff800039f6:	31 f6                	xor    %esi,%esi
ffffffff800039f8:	89 f1                	mov    %esi,%ecx
ffffffff800039fa:	48 89 cf             	mov    %rcx,%rdi
ffffffff800039fd:	e8 3e 04 00 00       	call   ffffffff80003e40 <thread_create>
ffffffff80003a02:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80003a06:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80003a0a:	48 c7 80 60 02 00 00 	movq   $0x100,0x260(%rax)
ffffffff80003a11:	00 01 00 00 
ffffffff80003a15:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80003a19:	e8 22 f8 ff ff       	call   ffffffff80003240 <scheduler_enqueue>
ffffffff80003a1e:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80003a22:	e8 19 f8 ff ff       	call   ffffffff80003240 <scheduler_enqueue>
ffffffff80003a27:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80003a2b:	e8 10 f8 ff ff       	call   ffffffff80003240 <scheduler_enqueue>
ffffffff80003a30:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80003a34:	5d                   	pop    %rbp
ffffffff80003a35:	c3                   	ret
ffffffff80003a36:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80003a3d:	00 00 00 

ffffffff80003a40 <sched_monitor>:
ffffffff80003a40:	55                   	push   %rbp
ffffffff80003a41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003a44:	48 81 ec 30 01 00 00 	sub    $0x130,%rsp
ffffffff80003a4b:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80003a4f:	48 c7 45 f0 00 00 00 	movq   $0x0,-0x10(%rbp)
ffffffff80003a56:	00 
ffffffff80003a57:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80003a5b:	48 3d 40 42 0f 00    	cmp    $0xf4240,%rax
ffffffff80003a61:	73 30                	jae    ffffffff80003a93 <sched_monitor+0x53>
ffffffff80003a63:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80003a67:	b9 90 d0 03 00       	mov    $0x3d090,%ecx
ffffffff80003a6c:	31 d2                	xor    %edx,%edx
ffffffff80003a6e:	48 f7 f1             	div    %rcx
ffffffff80003a71:	48 83 fa 00          	cmp    $0x0,%rdx
ffffffff80003a75:	75 0c                	jne    ffffffff80003a83 <sched_monitor+0x43>
ffffffff80003a77:	48 c7 c7 ee bb 00 80 	mov    $0xffffffff8000bbee,%rdi
ffffffff80003a7e:	e8 ed d5 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003a83:	eb 00                	jmp    ffffffff80003a85 <sched_monitor+0x45>
ffffffff80003a85:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80003a89:	48 83 c0 01          	add    $0x1,%rax
ffffffff80003a8d:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80003a91:	eb c4                	jmp    ffffffff80003a57 <sched_monitor+0x17>
ffffffff80003a93:	c7 05 e3 95 00 00 00 	movl   $0x0,0x95e3(%rip)        # ffffffff8000d080 <test_running>
ffffffff80003a9a:	00 00 00 
ffffffff80003a9d:	48 c7 c7 18 b5 00 80 	mov    $0xffffffff8000b518,%rdi
ffffffff80003aa4:	e8 c7 d5 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003aa9:	0f 28 05 a0 86 00 00 	movaps 0x86a0(%rip),%xmm0        # ffffffff8000c150 <cpu_relax+0x1230>
ffffffff80003ab0:	0f 29 85 50 ff ff ff 	movaps %xmm0,-0xb0(%rbp)
ffffffff80003ab7:	c6 85 60 ff ff ff 00 	movb   $0x0,-0xa0(%rbp)
ffffffff80003abe:	48 8b 05 5b bb 10 00 	mov    0x10bb5b(%rip),%rax        # ffffffff8010f620 <thread_a_count>
ffffffff80003ac5:	48 89 85 48 ff ff ff 	mov    %rax,-0xb8(%rbp)
ffffffff80003acc:	c7 85 44 ff ff ff 0f 	movl   $0xf,-0xbc(%rbp)
ffffffff80003ad3:	00 00 00 
ffffffff80003ad6:	83 bd 44 ff ff ff 00 	cmpl   $0x0,-0xbc(%rbp)
ffffffff80003add:	7c 76                	jl     ffffffff80003b55 <sched_monitor+0x115>
ffffffff80003adf:	48 8b 85 48 ff ff ff 	mov    -0xb8(%rbp),%rax
ffffffff80003ae6:	48 83 e0 0f          	and    $0xf,%rax
ffffffff80003aea:	89 85 40 ff ff ff    	mov    %eax,-0xc0(%rbp)
ffffffff80003af0:	83 bd 40 ff ff ff 0a 	cmpl   $0xa,-0xc0(%rbp)
ffffffff80003af7:	7d 11                	jge    ffffffff80003b0a <sched_monitor+0xca>
ffffffff80003af9:	8b 85 40 ff ff ff    	mov    -0xc0(%rbp),%eax
ffffffff80003aff:	83 c0 30             	add    $0x30,%eax
ffffffff80003b02:	89 85 dc fe ff ff    	mov    %eax,-0x124(%rbp)
ffffffff80003b08:	eb 12                	jmp    ffffffff80003b1c <sched_monitor+0xdc>
ffffffff80003b0a:	8b 85 40 ff ff ff    	mov    -0xc0(%rbp),%eax
ffffffff80003b10:	83 e8 0a             	sub    $0xa,%eax
ffffffff80003b13:	83 c0 41             	add    $0x41,%eax
ffffffff80003b16:	89 85 dc fe ff ff    	mov    %eax,-0x124(%rbp)
ffffffff80003b1c:	8b 85 dc fe ff ff    	mov    -0x124(%rbp),%eax
ffffffff80003b22:	88 c1                	mov    %al,%cl
ffffffff80003b24:	48 63 85 44 ff ff ff 	movslq -0xbc(%rbp),%rax
ffffffff80003b2b:	88 8c 05 50 ff ff ff 	mov    %cl,-0xb0(%rbp,%rax,1)
ffffffff80003b32:	48 8b 85 48 ff ff ff 	mov    -0xb8(%rbp),%rax
ffffffff80003b39:	48 c1 e8 04          	shr    $0x4,%rax
ffffffff80003b3d:	48 89 85 48 ff ff ff 	mov    %rax,-0xb8(%rbp)
ffffffff80003b44:	8b 85 44 ff ff ff    	mov    -0xbc(%rbp),%eax
ffffffff80003b4a:	83 c0 ff             	add    $0xffffffff,%eax
ffffffff80003b4d:	89 85 44 ff ff ff    	mov    %eax,-0xbc(%rbp)
ffffffff80003b53:	eb 81                	jmp    ffffffff80003ad6 <sched_monitor+0x96>
ffffffff80003b55:	0f 28 05 f4 85 00 00 	movaps 0x85f4(%rip),%xmm0        # ffffffff8000c150 <cpu_relax+0x1230>
ffffffff80003b5c:	0f 29 85 20 ff ff ff 	movaps %xmm0,-0xe0(%rbp)
ffffffff80003b63:	c6 85 30 ff ff ff 00 	movb   $0x0,-0xd0(%rbp)
ffffffff80003b6a:	48 8b 05 b7 ba 10 00 	mov    0x10bab7(%rip),%rax        # ffffffff8010f628 <thread_b_count>
ffffffff80003b71:	48 89 85 18 ff ff ff 	mov    %rax,-0xe8(%rbp)
ffffffff80003b78:	c7 85 14 ff ff ff 0f 	movl   $0xf,-0xec(%rbp)
ffffffff80003b7f:	00 00 00 
ffffffff80003b82:	83 bd 14 ff ff ff 00 	cmpl   $0x0,-0xec(%rbp)
ffffffff80003b89:	7c 76                	jl     ffffffff80003c01 <sched_monitor+0x1c1>
ffffffff80003b8b:	48 8b 85 18 ff ff ff 	mov    -0xe8(%rbp),%rax
ffffffff80003b92:	48 83 e0 0f          	and    $0xf,%rax
ffffffff80003b96:	89 85 10 ff ff ff    	mov    %eax,-0xf0(%rbp)
ffffffff80003b9c:	83 bd 10 ff ff ff 0a 	cmpl   $0xa,-0xf0(%rbp)
ffffffff80003ba3:	7d 11                	jge    ffffffff80003bb6 <sched_monitor+0x176>
ffffffff80003ba5:	8b 85 10 ff ff ff    	mov    -0xf0(%rbp),%eax
ffffffff80003bab:	83 c0 30             	add    $0x30,%eax
ffffffff80003bae:	89 85 d8 fe ff ff    	mov    %eax,-0x128(%rbp)
ffffffff80003bb4:	eb 12                	jmp    ffffffff80003bc8 <sched_monitor+0x188>
ffffffff80003bb6:	8b 85 10 ff ff ff    	mov    -0xf0(%rbp),%eax
ffffffff80003bbc:	83 e8 0a             	sub    $0xa,%eax
ffffffff80003bbf:	83 c0 41             	add    $0x41,%eax
ffffffff80003bc2:	89 85 d8 fe ff ff    	mov    %eax,-0x128(%rbp)
ffffffff80003bc8:	8b 85 d8 fe ff ff    	mov    -0x128(%rbp),%eax
ffffffff80003bce:	88 c1                	mov    %al,%cl
ffffffff80003bd0:	48 63 85 14 ff ff ff 	movslq -0xec(%rbp),%rax
ffffffff80003bd7:	88 8c 05 20 ff ff ff 	mov    %cl,-0xe0(%rbp,%rax,1)
ffffffff80003bde:	48 8b 85 18 ff ff ff 	mov    -0xe8(%rbp),%rax
ffffffff80003be5:	48 c1 e8 04          	shr    $0x4,%rax
ffffffff80003be9:	48 89 85 18 ff ff ff 	mov    %rax,-0xe8(%rbp)
ffffffff80003bf0:	8b 85 14 ff ff ff    	mov    -0xec(%rbp),%eax
ffffffff80003bf6:	83 c0 ff             	add    $0xffffffff,%eax
ffffffff80003bf9:	89 85 14 ff ff ff    	mov    %eax,-0xec(%rbp)
ffffffff80003bff:	eb 81                	jmp    ffffffff80003b82 <sched_monitor+0x142>
ffffffff80003c01:	0f 28 05 48 85 00 00 	movaps 0x8548(%rip),%xmm0        # ffffffff8000c150 <cpu_relax+0x1230>
ffffffff80003c08:	0f 29 85 f0 fe ff ff 	movaps %xmm0,-0x110(%rbp)
ffffffff80003c0f:	c6 85 00 ff ff ff 00 	movb   $0x0,-0x100(%rbp)
ffffffff80003c16:	48 8b 05 13 ba 10 00 	mov    0x10ba13(%rip),%rax        # ffffffff8010f630 <thread_c_count>
ffffffff80003c1d:	48 89 85 e8 fe ff ff 	mov    %rax,-0x118(%rbp)
ffffffff80003c24:	c7 85 e4 fe ff ff 0f 	movl   $0xf,-0x11c(%rbp)
ffffffff80003c2b:	00 00 00 
ffffffff80003c2e:	83 bd e4 fe ff ff 00 	cmpl   $0x0,-0x11c(%rbp)
ffffffff80003c35:	7c 76                	jl     ffffffff80003cad <sched_monitor+0x26d>
ffffffff80003c37:	48 8b 85 e8 fe ff ff 	mov    -0x118(%rbp),%rax
ffffffff80003c3e:	48 83 e0 0f          	and    $0xf,%rax
ffffffff80003c42:	89 85 e0 fe ff ff    	mov    %eax,-0x120(%rbp)
ffffffff80003c48:	83 bd e0 fe ff ff 0a 	cmpl   $0xa,-0x120(%rbp)
ffffffff80003c4f:	7d 11                	jge    ffffffff80003c62 <sched_monitor+0x222>
ffffffff80003c51:	8b 85 e0 fe ff ff    	mov    -0x120(%rbp),%eax
ffffffff80003c57:	83 c0 30             	add    $0x30,%eax
ffffffff80003c5a:	89 85 d4 fe ff ff    	mov    %eax,-0x12c(%rbp)
ffffffff80003c60:	eb 12                	jmp    ffffffff80003c74 <sched_monitor+0x234>
ffffffff80003c62:	8b 85 e0 fe ff ff    	mov    -0x120(%rbp),%eax
ffffffff80003c68:	83 e8 0a             	sub    $0xa,%eax
ffffffff80003c6b:	83 c0 41             	add    $0x41,%eax
ffffffff80003c6e:	89 85 d4 fe ff ff    	mov    %eax,-0x12c(%rbp)
ffffffff80003c74:	8b 85 d4 fe ff ff    	mov    -0x12c(%rbp),%eax
ffffffff80003c7a:	88 c1                	mov    %al,%cl
ffffffff80003c7c:	48 63 85 e4 fe ff ff 	movslq -0x11c(%rbp),%rax
ffffffff80003c83:	88 8c 05 f0 fe ff ff 	mov    %cl,-0x110(%rbp,%rax,1)
ffffffff80003c8a:	48 8b 85 e8 fe ff ff 	mov    -0x118(%rbp),%rax
ffffffff80003c91:	48 c1 e8 04          	shr    $0x4,%rax
ffffffff80003c95:	48 89 85 e8 fe ff ff 	mov    %rax,-0x118(%rbp)
ffffffff80003c9c:	8b 85 e4 fe ff ff    	mov    -0x11c(%rbp),%eax
ffffffff80003ca2:	83 c0 ff             	add    $0xffffffff,%eax
ffffffff80003ca5:	89 85 e4 fe ff ff    	mov    %eax,-0x11c(%rbp)
ffffffff80003cab:	eb 81                	jmp    ffffffff80003c2e <sched_monitor+0x1ee>
ffffffff80003cad:	48 c7 c7 bc b8 00 80 	mov    $0xffffffff8000b8bc,%rdi
ffffffff80003cb4:	e8 b7 d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003cb9:	48 8d bd 50 ff ff ff 	lea    -0xb0(%rbp),%rdi
ffffffff80003cc0:	e8 ab d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003cc5:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff80003ccc:	e8 9f d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003cd1:	48 c7 c7 f9 bc 00 80 	mov    $0xffffffff8000bcf9,%rdi
ffffffff80003cd8:	e8 93 d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003cdd:	48 8d bd 20 ff ff ff 	lea    -0xe0(%rbp),%rdi
ffffffff80003ce4:	e8 87 d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003ce9:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff80003cf0:	e8 7b d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003cf5:	48 c7 c7 b0 bf 00 80 	mov    $0xffffffff8000bfb0,%rdi
ffffffff80003cfc:	e8 6f d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003d01:	48 8d bd f0 fe ff ff 	lea    -0x110(%rbp),%rdi
ffffffff80003d08:	e8 63 d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003d0d:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff80003d14:	e8 57 d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003d19:	48 c7 c7 06 be 00 80 	mov    $0xffffffff8000be06,%rdi
ffffffff80003d20:	e8 4b d3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80003d25:	31 c0                	xor    %eax,%eax
ffffffff80003d27:	31 ff                	xor    %edi,%edi
ffffffff80003d29:	e8 b2 f8 ff ff       	call   ffffffff800035e0 <scheduler_yield>
ffffffff80003d2e:	eb f5                	jmp    ffffffff80003d25 <sched_monitor+0x2e5>

ffffffff80003d30 <sched_test_a>:
ffffffff80003d30:	55                   	push   %rbp
ffffffff80003d31:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003d34:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003d38:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80003d3c:	8b 05 3e 93 00 00    	mov    0x933e(%rip),%eax        # ffffffff8000d080 <test_running>
ffffffff80003d42:	83 f8 00             	cmp    $0x0,%eax
ffffffff80003d45:	74 13                	je     ffffffff80003d5a <sched_test_a+0x2a>
ffffffff80003d47:	48 8b 05 d2 b8 10 00 	mov    0x10b8d2(%rip),%rax        # ffffffff8010f620 <thread_a_count>
ffffffff80003d4e:	48 ff c0             	inc    %rax
ffffffff80003d51:	48 89 05 c8 b8 10 00 	mov    %rax,0x10b8c8(%rip)        # ffffffff8010f620 <thread_a_count>
ffffffff80003d58:	eb e2                	jmp    ffffffff80003d3c <sched_test_a+0xc>
ffffffff80003d5a:	eb 00                	jmp    ffffffff80003d5c <sched_test_a+0x2c>
ffffffff80003d5c:	31 c0                	xor    %eax,%eax
ffffffff80003d5e:	31 ff                	xor    %edi,%edi
ffffffff80003d60:	e8 7b f8 ff ff       	call   ffffffff800035e0 <scheduler_yield>
ffffffff80003d65:	eb f5                	jmp    ffffffff80003d5c <sched_test_a+0x2c>
ffffffff80003d67:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
ffffffff80003d6e:	00 00 

ffffffff80003d70 <sched_test_b>:
ffffffff80003d70:	55                   	push   %rbp
ffffffff80003d71:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003d74:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003d78:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80003d7c:	8b 05 fe 92 00 00    	mov    0x92fe(%rip),%eax        # ffffffff8000d080 <test_running>
ffffffff80003d82:	83 f8 00             	cmp    $0x0,%eax
ffffffff80003d85:	74 13                	je     ffffffff80003d9a <sched_test_b+0x2a>
ffffffff80003d87:	48 8b 05 9a b8 10 00 	mov    0x10b89a(%rip),%rax        # ffffffff8010f628 <thread_b_count>
ffffffff80003d8e:	48 ff c0             	inc    %rax
ffffffff80003d91:	48 89 05 90 b8 10 00 	mov    %rax,0x10b890(%rip)        # ffffffff8010f628 <thread_b_count>
ffffffff80003d98:	eb e2                	jmp    ffffffff80003d7c <sched_test_b+0xc>
ffffffff80003d9a:	eb 00                	jmp    ffffffff80003d9c <sched_test_b+0x2c>
ffffffff80003d9c:	31 c0                	xor    %eax,%eax
ffffffff80003d9e:	31 ff                	xor    %edi,%edi
ffffffff80003da0:	e8 3b f8 ff ff       	call   ffffffff800035e0 <scheduler_yield>
ffffffff80003da5:	eb f5                	jmp    ffffffff80003d9c <sched_test_b+0x2c>
ffffffff80003da7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
ffffffff80003dae:	00 00 

ffffffff80003db0 <sched_test_c>:
ffffffff80003db0:	55                   	push   %rbp
ffffffff80003db1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003db4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80003db8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80003dbc:	8b 05 be 92 00 00    	mov    0x92be(%rip),%eax        # ffffffff8000d080 <test_running>
ffffffff80003dc2:	83 f8 00             	cmp    $0x0,%eax
ffffffff80003dc5:	74 13                	je     ffffffff80003dda <sched_test_c+0x2a>
ffffffff80003dc7:	48 8b 05 62 b8 10 00 	mov    0x10b862(%rip),%rax        # ffffffff8010f630 <thread_c_count>
ffffffff80003dce:	48 ff c0             	inc    %rax
ffffffff80003dd1:	48 89 05 58 b8 10 00 	mov    %rax,0x10b858(%rip)        # ffffffff8010f630 <thread_c_count>
ffffffff80003dd8:	eb e2                	jmp    ffffffff80003dbc <sched_test_c+0xc>
ffffffff80003dda:	eb 00                	jmp    ffffffff80003ddc <sched_test_c+0x2c>
ffffffff80003ddc:	31 c0                	xor    %eax,%eax
ffffffff80003dde:	31 ff                	xor    %edi,%edi
ffffffff80003de0:	e8 fb f7 ff ff       	call   ffffffff800035e0 <scheduler_yield>
ffffffff80003de5:	eb f5                	jmp    ffffffff80003ddc <sched_test_c+0x2c>
ffffffff80003de7:	cc                   	int3
ffffffff80003de8:	cc                   	int3
ffffffff80003de9:	cc                   	int3
ffffffff80003dea:	cc                   	int3
ffffffff80003deb:	cc                   	int3
ffffffff80003dec:	cc                   	int3
ffffffff80003ded:	cc                   	int3
ffffffff80003dee:	cc                   	int3
ffffffff80003def:	cc                   	int3

ffffffff80003df0 <thread_subsystem_init>:
ffffffff80003df0:	55                   	push   %rbp
ffffffff80003df1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003df4:	48 83 ec 04          	sub    $0x4,%rsp
ffffffff80003df8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80003dff:	81 7d fc 00 01 00 00 	cmpl   $0x100,-0x4(%rbp)
ffffffff80003e06:	7d 25                	jge    ffffffff80003e2d <thread_subsystem_init+0x3d>
ffffffff80003e08:	48 63 45 fc          	movslq -0x4(%rbp),%rax
ffffffff80003e0c:	48 69 c0 70 02 00 00 	imul   $0x270,%rax,%rax
ffffffff80003e13:	48 8d 80 40 f6 10 80 	lea    -0x7fef09c0(%rax),%rax
ffffffff80003e1a:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
ffffffff80003e21:	00 
ffffffff80003e22:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80003e25:	83 c0 01             	add    $0x1,%eax
ffffffff80003e28:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff80003e2b:	eb d2                	jmp    ffffffff80003dff <thread_subsystem_init+0xf>
ffffffff80003e2d:	48 83 c4 04          	add    $0x4,%rsp
ffffffff80003e31:	5d                   	pop    %rbp
ffffffff80003e32:	c3                   	ret
ffffffff80003e33:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80003e3a:	84 00 00 00 00 00 

ffffffff80003e40 <thread_create>:
ffffffff80003e40:	55                   	push   %rbp
ffffffff80003e41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80003e44:	48 83 ec 60          	sub    $0x60,%rsp
ffffffff80003e48:	40 88 f0             	mov    %sil,%al
ffffffff80003e4b:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80003e4f:	24 01                	and    $0x1,%al
ffffffff80003e51:	88 45 ef             	mov    %al,-0x11(%rbp)
ffffffff80003e54:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff80003e58:	48 89 4d d8          	mov    %rcx,-0x28(%rbp)
ffffffff80003e5c:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80003e61:	74 53                	je     ffffffff80003eb6 <thread_create+0x76>
ffffffff80003e63:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80003e67:	48 83 c7 28          	add    $0x28,%rdi
ffffffff80003e6b:	e8 d0 02 00 00       	call   ffffffff80004140 <spinlock_acquire_irqsave>
ffffffff80003e70:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80003e74:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80003e78:	83 78 30 03          	cmpl   $0x3,0x30(%rax)
ffffffff80003e7c:	75 1e                	jne    ffffffff80003e9c <thread_create+0x5c>
ffffffff80003e7e:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80003e82:	48 83 c7 28          	add    $0x28,%rdi
ffffffff80003e86:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80003e8a:	e8 e1 02 00 00       	call   ffffffff80004170 <spinlock_release_irqrestore>
ffffffff80003e8f:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80003e96:	00 
ffffffff80003e97:	e9 99 02 00 00       	jmp    ffffffff80004135 <thread_create+0x2f5>
ffffffff80003e9c:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80003ea0:	e8 fb d8 ff ff       	call   ffffffff800017a0 <kobject_retain>
ffffffff80003ea5:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80003ea9:	48 83 c7 28          	add    $0x28,%rdi
ffffffff80003ead:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80003eb1:	e8 ba 02 00 00       	call   ffffffff80004170 <spinlock_release_irqrestore>
ffffffff80003eb6:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff80003ebd:	e8 de 02 00 00       	call   ffffffff800041a0 <rwlock_write_acquire_irqsave>
ffffffff80003ec2:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80003ec6:	48 c7 45 c0 00 00 00 	movq   $0x0,-0x40(%rbp)
ffffffff80003ecd:	00 
ffffffff80003ece:	c7 45 bc ff ff ff ff 	movl   $0xffffffff,-0x44(%rbp)
ffffffff80003ed5:	c7 45 b8 00 00 00 00 	movl   $0x0,-0x48(%rbp)
ffffffff80003edc:	81 7d b8 00 01 00 00 	cmpl   $0x100,-0x48(%rbp)
ffffffff80003ee3:	0f 8d 93 00 00 00    	jge    ffffffff80003f7c <thread_create+0x13c>
ffffffff80003ee9:	48 63 45 b8          	movslq -0x48(%rbp),%rax
ffffffff80003eed:	48 69 c0 70 02 00 00 	imul   $0x270,%rax,%rax
ffffffff80003ef4:	48 8d 80 40 f6 10 80 	lea    -0x7fef09c0(%rax),%rax
ffffffff80003efb:	48 83 78 10 00       	cmpq   $0x0,0x10(%rax)
ffffffff80003f00:	75 6a                	jne    ffffffff80003f6c <thread_create+0x12c>
ffffffff80003f02:	48 63 45 b8          	movslq -0x48(%rbp),%rax
ffffffff80003f06:	48 69 c0 70 02 00 00 	imul   $0x270,%rax,%rax
ffffffff80003f0d:	48 8d 80 40 f6 10 80 	lea    -0x7fef09c0(%rax),%rax
ffffffff80003f14:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80003f18:	8b 45 b8             	mov    -0x48(%rbp),%eax
ffffffff80003f1b:	89 45 bc             	mov    %eax,-0x44(%rbp)
ffffffff80003f1e:	48 8b 0d 63 91 00 00 	mov    0x9163(%rip),%rcx        # ffffffff8000d088 <next_tid>
ffffffff80003f25:	48 89 c8             	mov    %rcx,%rax
ffffffff80003f28:	48 ff c0             	inc    %rax
ffffffff80003f2b:	48 89 05 56 91 00 00 	mov    %rax,0x9156(%rip)        # ffffffff8000d088 <next_tid>
ffffffff80003f32:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003f36:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff80003f3a:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003f3e:	c7 80 58 02 00 00 00 	movl   $0x0,0x258(%rax)
ffffffff80003f45:	00 00 00 
ffffffff80003f48:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003f4c:	48 c7 80 60 02 00 00 	movq   $0x400,0x260(%rax)
ffffffff80003f53:	00 04 00 00 
ffffffff80003f57:	e8 44 f2 ff ff       	call   ffffffff800031a0 <scheduler_get_min_vruntime>
ffffffff80003f5c:	48 89 c1             	mov    %rax,%rcx
ffffffff80003f5f:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003f63:	48 89 88 68 02 00 00 	mov    %rcx,0x268(%rax)
ffffffff80003f6a:	eb 10                	jmp    ffffffff80003f7c <thread_create+0x13c>
ffffffff80003f6c:	eb 00                	jmp    ffffffff80003f6e <thread_create+0x12e>
ffffffff80003f6e:	8b 45 b8             	mov    -0x48(%rbp),%eax
ffffffff80003f71:	83 c0 01             	add    $0x1,%eax
ffffffff80003f74:	89 45 b8             	mov    %eax,-0x48(%rbp)
ffffffff80003f77:	e9 60 ff ff ff       	jmp    ffffffff80003edc <thread_create+0x9c>
ffffffff80003f7c:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff80003f81:	75 2d                	jne    ffffffff80003fb0 <thread_create+0x170>
ffffffff80003f83:	48 8b 75 c8          	mov    -0x38(%rbp),%rsi
ffffffff80003f87:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff80003f8e:	e8 3d 02 00 00       	call   ffffffff800041d0 <rwlock_write_release_irqrestore>
ffffffff80003f93:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80003f98:	74 09                	je     ffffffff80003fa3 <thread_create+0x163>
ffffffff80003f9a:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80003f9e:	e8 bd d8 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80003fa3:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80003faa:	00 
ffffffff80003fab:	e9 85 01 00 00       	jmp    ffffffff80004135 <thread_create+0x2f5>
ffffffff80003fb0:	48 8b 7d c0          	mov    -0x40(%rbp),%rdi
ffffffff80003fb4:	48 c7 c2 00 42 00 80 	mov    $0xffffffff80004200,%rdx
ffffffff80003fbb:	be 02 00 00 00       	mov    $0x2,%esi
ffffffff80003fc0:	e8 8b d7 ff ff       	call   ffffffff80001750 <kobject_init>
ffffffff80003fc5:	48 8b 7d c0          	mov    -0x40(%rbp),%rdi
ffffffff80003fc9:	48 83 c7 20          	add    $0x20,%rdi
ffffffff80003fcd:	e8 9e 02 00 00       	call   ffffffff80004270 <spinlock_init>
ffffffff80003fd2:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003fd6:	c7 40 28 00 00 00 00 	movl   $0x0,0x28(%rax)
ffffffff80003fdd:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80003fe1:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003fe5:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80003fe9:	8a 4d ef             	mov    -0x11(%rbp),%cl
ffffffff80003fec:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003ff0:	80 e1 01             	and    $0x1,%cl
ffffffff80003ff3:	88 48 2c             	mov    %cl,0x2c(%rax)
ffffffff80003ff6:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80003ffa:	48 c7 40 30 00 00 00 	movq   $0x0,0x30(%rax)
ffffffff80004001:	00 
ffffffff80004002:	48 63 45 bc          	movslq -0x44(%rbp),%rax
ffffffff80004006:	48 c1 e0 0d          	shl    $0xd,%rax
ffffffff8000400a:	48 8d 88 50 66 13 80 	lea    -0x7fec99b0(%rax),%rcx
ffffffff80004011:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80004015:	48 89 48 38          	mov    %rcx,0x38(%rax)
ffffffff80004019:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%rbp)
ffffffff80004020:	81 7d b4 00 02 00 00 	cmpl   $0x200,-0x4c(%rbp)
ffffffff80004027:	7d 18                	jge    ffffffff80004041 <thread_create+0x201>
ffffffff80004029:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000402d:	48 63 4d b4          	movslq -0x4c(%rbp),%rcx
ffffffff80004031:	c6 44 08 50 00       	movb   $0x0,0x50(%rax,%rcx,1)
ffffffff80004036:	8b 45 b4             	mov    -0x4c(%rbp),%eax
ffffffff80004039:	83 c0 01             	add    $0x1,%eax
ffffffff8000403c:	89 45 b4             	mov    %eax,-0x4c(%rbp)
ffffffff8000403f:	eb df                	jmp    ffffffff80004020 <thread_create+0x1e0>
ffffffff80004041:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80004045:	66 c7 40 50 7f 03    	movw   $0x37f,0x50(%rax)
ffffffff8000404b:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000404f:	c7 40 68 80 1f 00 00 	movl   $0x1f80,0x68(%rax)
ffffffff80004056:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000405a:	c6 40 48 01          	movb   $0x1,0x48(%rax)
ffffffff8000405e:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80004062:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff80004066:	48 05 00 20 00 00    	add    $0x2000,%rax
ffffffff8000406c:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff80004070:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80004074:	48 89 c1             	mov    %rax,%rcx
ffffffff80004077:	48 83 c1 f8          	add    $0xfffffffffffffff8,%rcx
ffffffff8000407b:	48 89 4d a8          	mov    %rcx,-0x58(%rbp)
ffffffff8000407f:	48 c7 40 f8 4f 4b 00 	movq   $0xffffffff80004b4f,-0x8(%rax)
ffffffff80004086:	80 
ffffffff80004087:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000408b:	48 89 c1             	mov    %rax,%rcx
ffffffff8000408e:	48 83 c1 f8          	add    $0xfffffffffffffff8,%rcx
ffffffff80004092:	48 89 4d a8          	mov    %rcx,-0x58(%rbp)
ffffffff80004096:	48 c7 40 f8 00 00 00 	movq   $0x0,-0x8(%rax)
ffffffff8000409d:	00 
ffffffff8000409e:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff800040a2:	48 89 c1             	mov    %rax,%rcx
ffffffff800040a5:	48 83 c1 f8          	add    $0xfffffffffffffff8,%rcx
ffffffff800040a9:	48 89 4d a8          	mov    %rcx,-0x58(%rbp)
ffffffff800040ad:	48 c7 40 f8 00 00 00 	movq   $0x0,-0x8(%rax)
ffffffff800040b4:	00 
ffffffff800040b5:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff800040b9:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff800040bd:	48 89 c2             	mov    %rax,%rdx
ffffffff800040c0:	48 83 c2 f8          	add    $0xfffffffffffffff8,%rdx
ffffffff800040c4:	48 89 55 a8          	mov    %rdx,-0x58(%rbp)
ffffffff800040c8:	48 89 48 f8          	mov    %rcx,-0x8(%rax)
ffffffff800040cc:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff800040d0:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff800040d4:	48 89 c2             	mov    %rax,%rdx
ffffffff800040d7:	48 83 c2 f8          	add    $0xfffffffffffffff8,%rdx
ffffffff800040db:	48 89 55 a8          	mov    %rdx,-0x58(%rbp)
ffffffff800040df:	48 89 48 f8          	mov    %rcx,-0x8(%rax)
ffffffff800040e3:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff800040e7:	48 89 c1             	mov    %rax,%rcx
ffffffff800040ea:	48 83 c1 f8          	add    $0xfffffffffffffff8,%rcx
ffffffff800040ee:	48 89 4d a8          	mov    %rcx,-0x58(%rbp)
ffffffff800040f2:	48 c7 40 f8 00 00 00 	movq   $0x0,-0x8(%rax)
ffffffff800040f9:	00 
ffffffff800040fa:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff800040fe:	48 89 c1             	mov    %rax,%rcx
ffffffff80004101:	48 83 c1 f8          	add    $0xfffffffffffffff8,%rcx
ffffffff80004105:	48 89 4d a8          	mov    %rcx,-0x58(%rbp)
ffffffff80004109:	48 c7 40 f8 00 00 00 	movq   $0x0,-0x8(%rax)
ffffffff80004110:	00 
ffffffff80004111:	48 8b 4d a8          	mov    -0x58(%rbp),%rcx
ffffffff80004115:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80004119:	48 89 48 40          	mov    %rcx,0x40(%rax)
ffffffff8000411d:	48 8b 75 c8          	mov    -0x38(%rbp),%rsi
ffffffff80004121:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff80004128:	e8 a3 00 00 00       	call   ffffffff800041d0 <rwlock_write_release_irqrestore>
ffffffff8000412d:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80004131:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80004135:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004139:	48 83 c4 60          	add    $0x60,%rsp
ffffffff8000413d:	5d                   	pop    %rbp
ffffffff8000413e:	c3                   	ret
ffffffff8000413f:	90                   	nop

ffffffff80004140 <spinlock_acquire_irqsave>:
ffffffff80004140:	55                   	push   %rbp
ffffffff80004141:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004144:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004148:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000414c:	e8 df 06 00 00       	call   ffffffff80004830 <spinlock_irq_save>
ffffffff80004151:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80004155:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004159:	e8 f2 06 00 00       	call   ffffffff80004850 <spinlock_acquire>
ffffffff8000415e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004162:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004166:	5d                   	pop    %rbp
ffffffff80004167:	c3                   	ret
ffffffff80004168:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000416f:	00 

ffffffff80004170 <spinlock_release_irqrestore>:
ffffffff80004170:	55                   	push   %rbp
ffffffff80004171:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004174:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004178:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000417c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80004180:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004184:	e8 67 07 00 00       	call   ffffffff800048f0 <spinlock_release>
ffffffff80004189:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000418d:	e8 8e 07 00 00       	call   ffffffff80004920 <spinlock_irq_restore>
ffffffff80004192:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004196:	5d                   	pop    %rbp
ffffffff80004197:	c3                   	ret
ffffffff80004198:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000419f:	00 

ffffffff800041a0 <rwlock_write_acquire_irqsave>:
ffffffff800041a0:	55                   	push   %rbp
ffffffff800041a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800041a4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800041a8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800041ac:	e8 7f 06 00 00       	call   ffffffff80004830 <spinlock_irq_save>
ffffffff800041b1:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800041b5:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800041b9:	e8 82 07 00 00       	call   ffffffff80004940 <rwlock_write_acquire>
ffffffff800041be:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800041c2:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800041c6:	5d                   	pop    %rbp
ffffffff800041c7:	c3                   	ret
ffffffff800041c8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800041cf:	00 

ffffffff800041d0 <rwlock_write_release_irqrestore>:
ffffffff800041d0:	55                   	push   %rbp
ffffffff800041d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800041d4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800041d8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800041dc:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff800041e0:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800041e4:	e8 47 08 00 00       	call   ffffffff80004a30 <rwlock_write_release>
ffffffff800041e9:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800041ed:	e8 2e 07 00 00       	call   ffffffff80004920 <spinlock_irq_restore>
ffffffff800041f2:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800041f6:	5d                   	pop    %rbp
ffffffff800041f7:	c3                   	ret
ffffffff800041f8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800041ff:	00 

ffffffff80004200 <thread_destroy_callback>:
ffffffff80004200:	55                   	push   %rbp
ffffffff80004201:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004204:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80004208:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000420c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004210:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80004214:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004218:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff8000421d:	74 19                	je     ffffffff80004238 <thread_destroy_callback+0x38>
ffffffff8000421f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004223:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff80004227:	e8 34 d6 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000422c:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004230:	48 c7 40 18 00 00 00 	movq   $0x0,0x18(%rax)
ffffffff80004237:	00 
ffffffff80004238:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff8000423f:	e8 5c ff ff ff       	call   ffffffff800041a0 <rwlock_write_acquire_irqsave>
ffffffff80004244:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004248:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000424c:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
ffffffff80004253:	00 
ffffffff80004254:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80004258:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff8000425f:	e8 6c ff ff ff       	call   ffffffff800041d0 <rwlock_write_release_irqrestore>
ffffffff80004264:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80004268:	5d                   	pop    %rbp
ffffffff80004269:	c3                   	ret
ffffffff8000426a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

ffffffff80004270 <spinlock_init>:
ffffffff80004270:	55                   	push   %rbp
ffffffff80004271:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004274:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004278:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000427c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004280:	31 c0                	xor    %eax,%eax
ffffffff80004282:	31 f6                	xor    %esi,%esi
ffffffff80004284:	e8 d7 07 00 00       	call   ffffffff80004a60 <atomic_store_u32>
ffffffff80004289:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000428d:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80004291:	31 c0                	xor    %eax,%eax
ffffffff80004293:	31 f6                	xor    %esi,%esi
ffffffff80004295:	e8 c6 07 00 00       	call   ffffffff80004a60 <atomic_store_u32>
ffffffff8000429a:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000429e:	5d                   	pop    %rbp
ffffffff8000429f:	c3                   	ret

ffffffff800042a0 <thread_lookup_by_tid>:
ffffffff800042a0:	55                   	push   %rbp
ffffffff800042a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800042a4:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff800042a8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800042ac:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800042b1:	75 0d                	jne    ffffffff800042c0 <thread_lookup_by_tid+0x20>
ffffffff800042b3:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800042ba:	00 
ffffffff800042bb:	e9 a2 00 00 00       	jmp    ffffffff80004362 <thread_lookup_by_tid+0xc2>
ffffffff800042c0:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff800042c7:	e8 a4 00 00 00       	call   ffffffff80004370 <rwlock_read_acquire_irqsave>
ffffffff800042cc:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800042d0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%rbp)
ffffffff800042d7:	81 7d e4 00 01 00 00 	cmpl   $0x100,-0x1c(%rbp)
ffffffff800042de:	7d 6a                	jge    ffffffff8000434a <thread_lookup_by_tid+0xaa>
ffffffff800042e0:	48 63 45 e4          	movslq -0x1c(%rbp),%rax
ffffffff800042e4:	48 69 c0 70 02 00 00 	imul   $0x270,%rax,%rax
ffffffff800042eb:	48 8d 80 40 f6 10 80 	lea    -0x7fef09c0(%rax),%rax
ffffffff800042f2:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff800042f6:	48 3b 45 f0          	cmp    -0x10(%rbp),%rax
ffffffff800042fa:	75 41                	jne    ffffffff8000433d <thread_lookup_by_tid+0x9d>
ffffffff800042fc:	48 63 45 e4          	movslq -0x1c(%rbp),%rax
ffffffff80004300:	48 69 c0 70 02 00 00 	imul   $0x270,%rax,%rax
ffffffff80004307:	48 8d 80 40 f6 10 80 	lea    -0x7fef09c0(%rax),%rax
ffffffff8000430e:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80004312:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80004316:	e8 c5 d4 ff ff       	call   ffffffff800017e0 <kobject_try_retain>
ffffffff8000431b:	a8 01                	test   $0x1,%al
ffffffff8000431d:	75 02                	jne    ffffffff80004321 <thread_lookup_by_tid+0x81>
ffffffff8000431f:	eb 1a                	jmp    ffffffff8000433b <thread_lookup_by_tid+0x9b>
ffffffff80004321:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80004325:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff8000432c:	e8 6f 00 00 00       	call   ffffffff800043a0 <rwlock_read_release_irqrestore>
ffffffff80004331:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80004335:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80004339:	eb 27                	jmp    ffffffff80004362 <thread_lookup_by_tid+0xc2>
ffffffff8000433b:	eb 00                	jmp    ffffffff8000433d <thread_lookup_by_tid+0x9d>
ffffffff8000433d:	eb 00                	jmp    ffffffff8000433f <thread_lookup_by_tid+0x9f>
ffffffff8000433f:	8b 45 e4             	mov    -0x1c(%rbp),%eax
ffffffff80004342:	83 c0 01             	add    $0x1,%eax
ffffffff80004345:	89 45 e4             	mov    %eax,-0x1c(%rbp)
ffffffff80004348:	eb 8d                	jmp    ffffffff800042d7 <thread_lookup_by_tid+0x37>
ffffffff8000434a:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000434e:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff80004355:	e8 46 00 00 00       	call   ffffffff800043a0 <rwlock_read_release_irqrestore>
ffffffff8000435a:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80004361:	00 
ffffffff80004362:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004366:	48 83 c4 30          	add    $0x30,%rsp
ffffffff8000436a:	5d                   	pop    %rbp
ffffffff8000436b:	c3                   	ret
ffffffff8000436c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80004370 <rwlock_read_acquire_irqsave>:
ffffffff80004370:	55                   	push   %rbp
ffffffff80004371:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004374:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004378:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000437c:	e8 af 04 00 00       	call   ffffffff80004830 <spinlock_irq_save>
ffffffff80004381:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80004385:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004389:	e8 02 07 00 00       	call   ffffffff80004a90 <rwlock_read_acquire>
ffffffff8000438e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004392:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004396:	5d                   	pop    %rbp
ffffffff80004397:	c3                   	ret
ffffffff80004398:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000439f:	00 

ffffffff800043a0 <rwlock_read_release_irqrestore>:
ffffffff800043a0:	55                   	push   %rbp
ffffffff800043a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800043a4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800043a8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800043ac:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff800043b0:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800043b4:	e8 47 07 00 00       	call   ffffffff80004b00 <rwlock_read_release>
ffffffff800043b9:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800043bd:	e8 5e 05 00 00       	call   ffffffff80004920 <spinlock_irq_restore>
ffffffff800043c2:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800043c6:	5d                   	pop    %rbp
ffffffff800043c7:	c3                   	ret
ffffffff800043c8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800043cf:	00 

ffffffff800043d0 <thread_exit>:
ffffffff800043d0:	55                   	push   %rbp
ffffffff800043d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800043d4:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff800043d8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800043dc:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff800043e1:	75 02                	jne    ffffffff800043e5 <thread_exit+0x15>
ffffffff800043e3:	eb 72                	jmp    ffffffff80004457 <thread_exit+0x87>
ffffffff800043e5:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800043e9:	48 83 c7 20          	add    $0x20,%rdi
ffffffff800043ed:	e8 4e fd ff ff       	call   ffffffff80004140 <spinlock_acquire_irqsave>
ffffffff800043f2:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800043f6:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800043fa:	83 78 28 03          	cmpl   $0x3,0x28(%rax)
ffffffff800043fe:	75 13                	jne    ffffffff80004413 <thread_exit+0x43>
ffffffff80004400:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004404:	48 83 c7 20          	add    $0x20,%rdi
ffffffff80004408:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff8000440c:	e8 5f fd ff ff       	call   ffffffff80004170 <spinlock_release_irqrestore>
ffffffff80004411:	eb 44                	jmp    ffffffff80004457 <thread_exit+0x87>
ffffffff80004413:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004417:	c7 40 28 03 00 00 00 	movl   $0x3,0x28(%rax)
ffffffff8000441e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004422:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80004426:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000442a:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000442e:	48 c7 40 18 00 00 00 	movq   $0x0,0x18(%rax)
ffffffff80004435:	00 
ffffffff80004436:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000443a:	48 83 c7 20          	add    $0x20,%rdi
ffffffff8000443e:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff80004442:	e8 29 fd ff ff       	call   ffffffff80004170 <spinlock_release_irqrestore>
ffffffff80004447:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff8000444c:	74 09                	je     ffffffff80004457 <thread_exit+0x87>
ffffffff8000444e:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80004452:	e8 09 d4 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80004457:	48 83 c4 20          	add    $0x20,%rsp
ffffffff8000445b:	5d                   	pop    %rbp
ffffffff8000445c:	c3                   	ret
ffffffff8000445d:	0f 1f 00             	nopl   (%rax)

ffffffff80004460 <thread_get_tid>:
ffffffff80004460:	55                   	push   %rbp
ffffffff80004461:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004464:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004468:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000446c:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80004471:	75 0a                	jne    ffffffff8000447d <thread_get_tid+0x1d>
ffffffff80004473:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000447a:	00 
ffffffff8000447b:	eb 0c                	jmp    ffffffff80004489 <thread_get_tid+0x29>
ffffffff8000447d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004481:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80004485:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80004489:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000448d:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004491:	5d                   	pop    %rbp
ffffffff80004492:	c3                   	ret
ffffffff80004493:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000449a:	84 00 00 00 00 00 

ffffffff800044a0 <thread_return_handler>:
ffffffff800044a0:	55                   	push   %rbp
ffffffff800044a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800044a4:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff800044a8:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff800044ad:	0f 32                	rdmsr
ffffffff800044af:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff800044b2:	89 55 f8             	mov    %edx,-0x8(%rbp)
ffffffff800044b5:	8b 45 f8             	mov    -0x8(%rbp),%eax
ffffffff800044b8:	48 c1 e0 20          	shl    $0x20,%rax
ffffffff800044bc:	8b 4d fc             	mov    -0x4(%rbp),%ecx
ffffffff800044bf:	48 09 c8             	or     %rcx,%rax
ffffffff800044c2:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800044c6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800044ca:	8b 00                	mov    (%rax),%eax
ffffffff800044cc:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff800044cf:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800044d3:	48 83 c0 10          	add    $0x10,%rax
ffffffff800044d7:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800044db:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800044df:	48 8b 00             	mov    (%rax),%rax
ffffffff800044e2:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800044e6:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff800044ea:	e8 e1 fe ff ff       	call   ffffffff800043d0 <thread_exit>
ffffffff800044ef:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800044f3:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
ffffffff800044fa:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800044fe:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80004502:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80004506:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff8000450a:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff8000450e:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80004512:	48 8b 75 c8          	mov    -0x38(%rbp),%rsi
ffffffff80004516:	e8 49 06 00 00       	call   ffffffff80004b64 <thread_reap_and_halt>
ffffffff8000451b:	48 83 c4 40          	add    $0x40,%rsp
ffffffff8000451f:	5d                   	pop    %rbp
ffffffff80004520:	c3                   	ret
ffffffff80004521:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80004528:	0f 1f 84 00 00 00 00 
ffffffff8000452f:	00 

ffffffff80004530 <thread_deferred_enqueue>:
ffffffff80004530:	55                   	push   %rbp
ffffffff80004531:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004534:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80004538:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff8000453d:	0f 32                	rdmsr
ffffffff8000453f:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff80004542:	89 55 f8             	mov    %edx,-0x8(%rbp)
ffffffff80004545:	8b 45 f8             	mov    -0x8(%rbp),%eax
ffffffff80004548:	48 c1 e0 20          	shl    $0x20,%rax
ffffffff8000454c:	8b 4d fc             	mov    -0x4(%rbp),%ecx
ffffffff8000454f:	48 09 c8             	or     %rcx,%rax
ffffffff80004552:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80004556:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff8000455b:	75 02                	jne    ffffffff8000455f <thread_deferred_enqueue+0x2f>
ffffffff8000455d:	eb 53                	jmp    ffffffff800045b2 <thread_deferred_enqueue+0x82>
ffffffff8000455f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004563:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004567:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000456b:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff8000456f:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80004573:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80004578:	74 38                	je     ffffffff800045b2 <thread_deferred_enqueue+0x82>
ffffffff8000457a:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000457e:	48 c7 40 18 00 00 00 	movq   $0x0,0x18(%rax)
ffffffff80004585:	00 
ffffffff80004586:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000458a:	83 78 28 04          	cmpl   $0x4,0x28(%rax)
ffffffff8000458e:	75 0b                	jne    ffffffff8000459b <thread_deferred_enqueue+0x6b>
ffffffff80004590:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80004594:	e8 a7 ec ff ff       	call   ffffffff80003240 <scheduler_enqueue>
ffffffff80004599:	eb 15                	jmp    ffffffff800045b0 <thread_deferred_enqueue+0x80>
ffffffff8000459b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000459f:	83 78 28 03          	cmpl   $0x3,0x28(%rax)
ffffffff800045a3:	75 09                	jne    ffffffff800045ae <thread_deferred_enqueue+0x7e>
ffffffff800045a5:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff800045a9:	e8 b2 d2 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff800045ae:	eb 00                	jmp    ffffffff800045b0 <thread_deferred_enqueue+0x80>
ffffffff800045b0:	eb 00                	jmp    ffffffff800045b2 <thread_deferred_enqueue+0x82>
ffffffff800045b2:	48 83 c4 20          	add    $0x20,%rsp
ffffffff800045b6:	5d                   	pop    %rbp
ffffffff800045b7:	c3                   	ret
ffffffff800045b8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800045bf:	00 

ffffffff800045c0 <thread_switch>:
ffffffff800045c0:	55                   	push   %rbp
ffffffff800045c1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800045c4:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff800045c8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800045cc:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff800045d0:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800045d5:	74 0a                	je     ffffffff800045e1 <thread_switch+0x21>
ffffffff800045d7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800045db:	48 3b 45 f0          	cmp    -0x10(%rbp),%rax
ffffffff800045df:	75 05                	jne    ffffffff800045e6 <thread_switch+0x26>
ffffffff800045e1:	e9 11 01 00 00       	jmp    ffffffff800046f7 <thread_switch+0x137>
ffffffff800045e6:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff800045eb:	0f 32                	rdmsr
ffffffff800045ed:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff800045f0:	89 55 e8             	mov    %edx,-0x18(%rbp)
ffffffff800045f3:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff800045f6:	48 c1 e0 20          	shl    $0x20,%rax
ffffffff800045fa:	8b 4d ec             	mov    -0x14(%rbp),%ecx
ffffffff800045fd:	48 09 c8             	or     %rcx,%rax
ffffffff80004600:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80004604:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004608:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff8000460c:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80004610:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80004614:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff80004618:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff8000461c:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80004620:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80004624:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004628:	48 8b 48 38          	mov    0x38(%rax),%rcx
ffffffff8000462c:	48 81 c1 00 20 00 00 	add    $0x2000,%rcx
ffffffff80004633:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80004637:	48 89 48 7c          	mov    %rcx,0x7c(%rax)
ffffffff8000463b:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80004640:	74 0b                	je     ffffffff8000464d <thread_switch+0x8d>
ffffffff80004642:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004646:	48 83 c0 50          	add    $0x50,%rax
ffffffff8000464a:	0f ae 00             	fxsave (%rax)
ffffffff8000464d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004651:	48 83 c0 50          	add    $0x50,%rax
ffffffff80004655:	0f ae 08             	fxrstor (%rax)
ffffffff80004658:	48 c7 45 d0 00 00 00 	movq   $0x0,-0x30(%rbp)
ffffffff8000465f:	00 
ffffffff80004660:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004664:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff80004669:	74 50                	je     ffffffff800046bb <thread_switch+0xfb>
ffffffff8000466b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000466f:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80004673:	48 83 78 20 00       	cmpq   $0x0,0x20(%rax)
ffffffff80004678:	74 41                	je     ffffffff800046bb <thread_switch+0xfb>
ffffffff8000467a:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff8000467f:	74 25                	je     ffffffff800046a6 <thread_switch+0xe6>
ffffffff80004681:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004685:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff8000468a:	74 1a                	je     ffffffff800046a6 <thread_switch+0xe6>
ffffffff8000468c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004690:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80004694:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80004698:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff8000469c:	48 8b 49 18          	mov    0x18(%rcx),%rcx
ffffffff800046a0:	48 3b 41 20          	cmp    0x20(%rcx),%rax
ffffffff800046a4:	74 13                	je     ffffffff800046b9 <thread_switch+0xf9>
ffffffff800046a6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800046aa:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff800046ae:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff800046b2:	48 8b 00             	mov    (%rax),%rax
ffffffff800046b5:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800046b9:	eb 00                	jmp    ffffffff800046bb <thread_switch+0xfb>
ffffffff800046bb:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff800046c0:	74 1b                	je     ffffffff800046dd <thread_switch+0x11d>
ffffffff800046c2:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800046c6:	48 83 c7 40          	add    $0x40,%rdi
ffffffff800046ca:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800046ce:	48 8b 70 40          	mov    0x40(%rax),%rsi
ffffffff800046d2:	48 8b 55 d0          	mov    -0x30(%rbp),%rdx
ffffffff800046d6:	e8 49 04 00 00       	call   ffffffff80004b24 <arch_context_switch>
ffffffff800046db:	eb 15                	jmp    ffffffff800046f2 <thread_switch+0x132>
ffffffff800046dd:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800046e1:	48 8b 70 40          	mov    0x40(%rax),%rsi
ffffffff800046e5:	48 8b 55 d0          	mov    -0x30(%rbp),%rdx
ffffffff800046e9:	48 8d 7d c8          	lea    -0x38(%rbp),%rdi
ffffffff800046ed:	e8 32 04 00 00       	call   ffffffff80004b24 <arch_context_switch>
ffffffff800046f2:	e8 39 fe ff ff       	call   ffffffff80004530 <thread_deferred_enqueue>
ffffffff800046f7:	48 83 c4 40          	add    $0x40,%rsp
ffffffff800046fb:	5d                   	pop    %rbp
ffffffff800046fc:	c3                   	ret
ffffffff800046fd:	0f 1f 00             	nopl   (%rax)

ffffffff80004700 <thread_get_current>:
ffffffff80004700:	55                   	push   %rbp
ffffffff80004701:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004704:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80004708:	b9 01 01 00 c0       	mov    $0xc0000101,%ecx
ffffffff8000470d:	0f 32                	rdmsr
ffffffff8000470f:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80004712:	89 55 f0             	mov    %edx,-0x10(%rbp)
ffffffff80004715:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff80004718:	48 c1 e0 20          	shl    $0x20,%rax
ffffffff8000471c:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff8000471f:	48 09 c8             	or     %rcx,%rax
ffffffff80004722:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004726:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff8000472b:	75 0a                	jne    ffffffff80004737 <thread_get_current+0x37>
ffffffff8000472d:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80004734:	00 
ffffffff80004735:	eb 14                	jmp    ffffffff8000474b <thread_get_current+0x4b>
ffffffff80004737:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000473b:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000473f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004743:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80004747:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000474b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000474f:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80004753:	5d                   	pop    %rbp
ffffffff80004754:	c3                   	ret
ffffffff80004755:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000475c:	00 00 00 00 

ffffffff80004760 <process_has_active_threads>:
ffffffff80004760:	55                   	push   %rbp
ffffffff80004761:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004764:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80004768:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000476c:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80004771:	75 09                	jne    ffffffff8000477c <process_has_active_threads+0x1c>
ffffffff80004773:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff80004777:	e9 9e 00 00 00       	jmp    ffffffff8000481a <process_has_active_threads+0xba>
ffffffff8000477c:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff80004783:	e8 e8 fb ff ff       	call   ffffffff80004370 <rwlock_read_acquire_irqsave>
ffffffff80004788:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000478c:	c6 45 e7 00          	movb   $0x0,-0x19(%rbp)
ffffffff80004790:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%rbp)
ffffffff80004797:	81 7d e0 00 01 00 00 	cmpl   $0x100,-0x20(%rbp)
ffffffff8000479e:	7d 62                	jge    ffffffff80004802 <process_has_active_threads+0xa2>
ffffffff800047a0:	48 63 45 e0          	movslq -0x20(%rbp),%rax
ffffffff800047a4:	48 69 c0 70 02 00 00 	imul   $0x270,%rax,%rax
ffffffff800047ab:	48 8d 80 40 f6 10 80 	lea    -0x7fef09c0(%rax),%rax
ffffffff800047b2:	48 83 78 10 00       	cmpq   $0x0,0x10(%rax)
ffffffff800047b7:	74 3c                	je     ffffffff800047f5 <process_has_active_threads+0x95>
ffffffff800047b9:	48 63 45 e0          	movslq -0x20(%rbp),%rax
ffffffff800047bd:	48 69 c0 70 02 00 00 	imul   $0x270,%rax,%rax
ffffffff800047c4:	48 8d 80 40 f6 10 80 	lea    -0x7fef09c0(%rax),%rax
ffffffff800047cb:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff800047cf:	48 3b 45 f0          	cmp    -0x10(%rbp),%rax
ffffffff800047d3:	75 20                	jne    ffffffff800047f5 <process_has_active_threads+0x95>
ffffffff800047d5:	48 63 45 e0          	movslq -0x20(%rbp),%rax
ffffffff800047d9:	48 69 c0 70 02 00 00 	imul   $0x270,%rax,%rax
ffffffff800047e0:	48 8d 80 40 f6 10 80 	lea    -0x7fef09c0(%rax),%rax
ffffffff800047e7:	83 78 28 01          	cmpl   $0x1,0x28(%rax)
ffffffff800047eb:	75 06                	jne    ffffffff800047f3 <process_has_active_threads+0x93>
ffffffff800047ed:	c6 45 e7 01          	movb   $0x1,-0x19(%rbp)
ffffffff800047f1:	eb 0f                	jmp    ffffffff80004802 <process_has_active_threads+0xa2>
ffffffff800047f3:	eb 00                	jmp    ffffffff800047f5 <process_has_active_threads+0x95>
ffffffff800047f5:	eb 00                	jmp    ffffffff800047f7 <process_has_active_threads+0x97>
ffffffff800047f7:	8b 45 e0             	mov    -0x20(%rbp),%eax
ffffffff800047fa:	83 c0 01             	add    $0x1,%eax
ffffffff800047fd:	89 45 e0             	mov    %eax,-0x20(%rbp)
ffffffff80004800:	eb 95                	jmp    ffffffff80004797 <process_has_active_threads+0x37>
ffffffff80004802:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80004806:	48 c7 c7 40 66 13 80 	mov    $0xffffffff80136640,%rdi
ffffffff8000480d:	e8 8e fb ff ff       	call   ffffffff800043a0 <rwlock_read_release_irqrestore>
ffffffff80004812:	8a 45 e7             	mov    -0x19(%rbp),%al
ffffffff80004815:	24 01                	and    $0x1,%al
ffffffff80004817:	88 45 ff             	mov    %al,-0x1(%rbp)
ffffffff8000481a:	8a 45 ff             	mov    -0x1(%rbp),%al
ffffffff8000481d:	24 01                	and    $0x1,%al
ffffffff8000481f:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80004823:	5d                   	pop    %rbp
ffffffff80004824:	c3                   	ret
ffffffff80004825:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000482c:	00 00 00 00 

ffffffff80004830 <spinlock_irq_save>:
ffffffff80004830:	55                   	push   %rbp
ffffffff80004831:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004834:	50                   	push   %rax
ffffffff80004835:	9c                   	pushf
ffffffff80004836:	58                   	pop    %rax
ffffffff80004837:	fa                   	cli
ffffffff80004838:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000483c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004840:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80004844:	5d                   	pop    %rbp
ffffffff80004845:	c3                   	ret
ffffffff80004846:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff8000484d:	00 00 00 

ffffffff80004850 <spinlock_acquire>:
ffffffff80004850:	55                   	push   %rbp
ffffffff80004851:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004854:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004858:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000485c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004860:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80004865:	e8 26 00 00 00       	call   ffffffff80004890 <atomic_fetch_add_u32>
ffffffff8000486a:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff8000486d:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004871:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80004875:	e8 46 00 00 00       	call   ffffffff800048c0 <atomic_load_u32>
ffffffff8000487a:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff8000487d:	74 07                	je     ffffffff80004886 <spinlock_acquire+0x36>
ffffffff8000487f:	e8 5c 00 00 00       	call   ffffffff800048e0 <cpu_relax>
ffffffff80004884:	eb e7                	jmp    ffffffff8000486d <spinlock_acquire+0x1d>
ffffffff80004886:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000488a:	5d                   	pop    %rbp
ffffffff8000488b:	c3                   	ret
ffffffff8000488c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80004890 <atomic_fetch_add_u32>:
ffffffff80004890:	55                   	push   %rbp
ffffffff80004891:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004894:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80004898:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000489c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000489f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff800048a3:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800048a6:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff800048a9:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff800048ac:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff800048b0:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff800048b3:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff800048b6:	48 83 c4 18          	add    $0x18,%rsp
ffffffff800048ba:	5d                   	pop    %rbp
ffffffff800048bb:	c3                   	ret
ffffffff800048bc:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff800048c0 <atomic_load_u32>:
ffffffff800048c0:	55                   	push   %rbp
ffffffff800048c1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800048c4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800048c8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800048cc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800048d0:	8b 00                	mov    (%rax),%eax
ffffffff800048d2:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff800048d5:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800048d8:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800048dc:	5d                   	pop    %rbp
ffffffff800048dd:	c3                   	ret
ffffffff800048de:	66 90                	xchg   %ax,%ax

ffffffff800048e0 <cpu_relax>:
ffffffff800048e0:	55                   	push   %rbp
ffffffff800048e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800048e4:	f3 90                	pause
ffffffff800048e6:	5d                   	pop    %rbp
ffffffff800048e7:	c3                   	ret
ffffffff800048e8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800048ef:	00 

ffffffff800048f0 <spinlock_release>:
ffffffff800048f0:	55                   	push   %rbp
ffffffff800048f1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800048f4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800048f8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800048fc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004900:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80004904:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80004909:	e8 82 ff ff ff       	call   ffffffff80004890 <atomic_fetch_add_u32>
ffffffff8000490e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004912:	5d                   	pop    %rbp
ffffffff80004913:	c3                   	ret
ffffffff80004914:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000491b:	00 00 00 00 00 

ffffffff80004920 <spinlock_irq_restore>:
ffffffff80004920:	55                   	push   %rbp
ffffffff80004921:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004924:	50                   	push   %rax
ffffffff80004925:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80004929:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000492d:	50                   	push   %rax
ffffffff8000492e:	9d                   	popf
ffffffff8000492f:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80004933:	5d                   	pop    %rbp
ffffffff80004934:	c3                   	ret
ffffffff80004935:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000493c:	00 00 00 00 

ffffffff80004940 <rwlock_write_acquire>:
ffffffff80004940:	55                   	push   %rbp
ffffffff80004941:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004944:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004948:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000494c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004950:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80004955:	e8 36 ff ff ff       	call   ffffffff80004890 <atomic_fetch_add_u32>
ffffffff8000495a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
ffffffff80004961:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004965:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80004969:	48 8d 75 f4          	lea    -0xc(%rbp),%rsi
ffffffff8000496d:	ba ff ff ff ff       	mov    $0xffffffff,%edx
ffffffff80004972:	e8 29 00 00 00       	call   ffffffff800049a0 <atomic_compare_exchange_u32>
ffffffff80004977:	a8 01                	test   $0x1,%al
ffffffff80004979:	75 02                	jne    ffffffff8000497d <rwlock_write_acquire+0x3d>
ffffffff8000497b:	eb 02                	jmp    ffffffff8000497f <rwlock_write_acquire+0x3f>
ffffffff8000497d:	eb 07                	jmp    ffffffff80004986 <rwlock_write_acquire+0x46>
ffffffff8000497f:	e8 5c ff ff ff       	call   ffffffff800048e0 <cpu_relax>
ffffffff80004984:	eb d4                	jmp    ffffffff8000495a <rwlock_write_acquire+0x1a>
ffffffff80004986:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000498a:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff8000498f:	e8 6c 00 00 00       	call   ffffffff80004a00 <atomic_fetch_sub_u32>
ffffffff80004994:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004998:	5d                   	pop    %rbp
ffffffff80004999:	c3                   	ret
ffffffff8000499a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

ffffffff800049a0 <atomic_compare_exchange_u32>:
ffffffff800049a0:	55                   	push   %rbp
ffffffff800049a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800049a4:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff800049a8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800049ac:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff800049b0:	89 55 ec             	mov    %edx,-0x14(%rbp)
ffffffff800049b3:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff800049b7:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800049bb:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800049bf:	8b 55 ec             	mov    -0x14(%rbp),%edx
ffffffff800049c2:	89 55 e8             	mov    %edx,-0x18(%rbp)
ffffffff800049c5:	8b 00                	mov    (%rax),%eax
ffffffff800049c7:	8b 55 e8             	mov    -0x18(%rbp),%edx
ffffffff800049ca:	f0 0f b1 11          	lock cmpxchg %edx,(%rcx)
ffffffff800049ce:	89 c1                	mov    %eax,%ecx
ffffffff800049d0:	0f 94 c0             	sete   %al
ffffffff800049d3:	88 45 df             	mov    %al,-0x21(%rbp)
ffffffff800049d6:	89 4d e0             	mov    %ecx,-0x20(%rbp)
ffffffff800049d9:	a8 01                	test   $0x1,%al
ffffffff800049db:	75 09                	jne    ffffffff800049e6 <atomic_compare_exchange_u32+0x46>
ffffffff800049dd:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff800049e1:	8b 4d e0             	mov    -0x20(%rbp),%ecx
ffffffff800049e4:	89 08                	mov    %ecx,(%rax)
ffffffff800049e6:	8a 45 df             	mov    -0x21(%rbp),%al
ffffffff800049e9:	24 01                	and    $0x1,%al
ffffffff800049eb:	88 45 e7             	mov    %al,-0x19(%rbp)
ffffffff800049ee:	8a 45 e7             	mov    -0x19(%rbp),%al
ffffffff800049f1:	24 01                	and    $0x1,%al
ffffffff800049f3:	48 83 c4 30          	add    $0x30,%rsp
ffffffff800049f7:	5d                   	pop    %rbp
ffffffff800049f8:	c3                   	ret
ffffffff800049f9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80004a00 <atomic_fetch_sub_u32>:
ffffffff80004a00:	55                   	push   %rbp
ffffffff80004a01:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004a04:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80004a08:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80004a0c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff80004a0f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80004a13:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80004a16:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80004a19:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff80004a1c:	f7 d8                	neg    %eax
ffffffff80004a1e:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80004a22:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80004a25:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80004a28:	48 83 c4 18          	add    $0x18,%rsp
ffffffff80004a2c:	5d                   	pop    %rbp
ffffffff80004a2d:	c3                   	ret
ffffffff80004a2e:	66 90                	xchg   %ax,%ax

ffffffff80004a30 <rwlock_write_release>:
ffffffff80004a30:	55                   	push   %rbp
ffffffff80004a31:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004a34:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004a38:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80004a3c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004a40:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80004a44:	31 c0                	xor    %eax,%eax
ffffffff80004a46:	31 f6                	xor    %esi,%esi
ffffffff80004a48:	e8 13 00 00 00       	call   ffffffff80004a60 <atomic_store_u32>
ffffffff80004a4d:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004a51:	5d                   	pop    %rbp
ffffffff80004a52:	c3                   	ret
ffffffff80004a53:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80004a5a:	84 00 00 00 00 00 

ffffffff80004a60 <atomic_store_u32>:
ffffffff80004a60:	55                   	push   %rbp
ffffffff80004a61:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004a64:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004a68:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80004a6c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff80004a6f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004a73:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff80004a76:	89 4d f0             	mov    %ecx,-0x10(%rbp)
ffffffff80004a79:	8b 4d f0             	mov    -0x10(%rbp),%ecx
ffffffff80004a7c:	89 08                	mov    %ecx,(%rax)
ffffffff80004a7e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004a82:	5d                   	pop    %rbp
ffffffff80004a83:	c3                   	ret
ffffffff80004a84:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80004a8b:	00 00 00 00 00 

ffffffff80004a90 <rwlock_read_acquire>:
ffffffff80004a90:	55                   	push   %rbp
ffffffff80004a91:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004a94:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004a98:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80004a9c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004aa0:	e8 1b fe ff ff       	call   ffffffff800048c0 <atomic_load_u32>
ffffffff80004aa5:	83 f8 00             	cmp    $0x0,%eax
ffffffff80004aa8:	76 07                	jbe    ffffffff80004ab1 <rwlock_read_acquire+0x21>
ffffffff80004aaa:	e8 31 fe ff ff       	call   ffffffff800048e0 <cpu_relax>
ffffffff80004aaf:	eb eb                	jmp    ffffffff80004a9c <rwlock_read_acquire+0xc>
ffffffff80004ab1:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004ab5:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80004ab9:	e8 02 fe ff ff       	call   ffffffff800048c0 <atomic_load_u32>
ffffffff80004abe:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80004ac1:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%rbp)
ffffffff80004ac5:	74 21                	je     ffffffff80004ae8 <rwlock_read_acquire+0x58>
ffffffff80004ac7:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004acb:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80004acf:	8b 55 f4             	mov    -0xc(%rbp),%edx
ffffffff80004ad2:	83 c2 01             	add    $0x1,%edx
ffffffff80004ad5:	48 8d 75 f4          	lea    -0xc(%rbp),%rsi
ffffffff80004ad9:	e8 c2 fe ff ff       	call   ffffffff800049a0 <atomic_compare_exchange_u32>
ffffffff80004ade:	a8 01                	test   $0x1,%al
ffffffff80004ae0:	75 02                	jne    ffffffff80004ae4 <rwlock_read_acquire+0x54>
ffffffff80004ae2:	eb 02                	jmp    ffffffff80004ae6 <rwlock_read_acquire+0x56>
ffffffff80004ae4:	eb 09                	jmp    ffffffff80004aef <rwlock_read_acquire+0x5f>
ffffffff80004ae6:	eb 00                	jmp    ffffffff80004ae8 <rwlock_read_acquire+0x58>
ffffffff80004ae8:	e8 f3 fd ff ff       	call   ffffffff800048e0 <cpu_relax>
ffffffff80004aed:	eb ad                	jmp    ffffffff80004a9c <rwlock_read_acquire+0xc>
ffffffff80004aef:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004af3:	5d                   	pop    %rbp
ffffffff80004af4:	c3                   	ret
ffffffff80004af5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80004afc:	00 00 00 00 

ffffffff80004b00 <rwlock_read_release>:
ffffffff80004b00:	55                   	push   %rbp
ffffffff80004b01:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004b04:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004b08:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80004b0c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80004b10:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80004b14:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80004b19:	e8 e2 fe ff ff       	call   ffffffff80004a00 <atomic_fetch_sub_u32>
ffffffff80004b1e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004b22:	5d                   	pop    %rbp
ffffffff80004b23:	c3                   	ret

ffffffff80004b24 <arch_context_switch>:
ffffffff80004b24:	55                   	push   %rbp
ffffffff80004b25:	53                   	push   %rbx
ffffffff80004b26:	41 54                	push   %r12
ffffffff80004b28:	41 55                	push   %r13
ffffffff80004b2a:	41 56                	push   %r14
ffffffff80004b2c:	41 57                	push   %r15
ffffffff80004b2e:	48 89 27             	mov    %rsp,(%rdi)
ffffffff80004b31:	48 85 d2             	test   %rdx,%rdx
ffffffff80004b34:	74 0b                	je     ffffffff80004b41 <arch_context_switch+0x1d>
ffffffff80004b36:	0f 20 d8             	mov    %cr3,%rax
ffffffff80004b39:	48 39 c2             	cmp    %rax,%rdx
ffffffff80004b3c:	74 03                	je     ffffffff80004b41 <arch_context_switch+0x1d>
ffffffff80004b3e:	0f 22 da             	mov    %rdx,%cr3
ffffffff80004b41:	48 89 f4             	mov    %rsi,%rsp
ffffffff80004b44:	41 5f                	pop    %r15
ffffffff80004b46:	41 5e                	pop    %r14
ffffffff80004b48:	41 5d                	pop    %r13
ffffffff80004b4a:	41 5c                	pop    %r12
ffffffff80004b4c:	5b                   	pop    %rbx
ffffffff80004b4d:	5d                   	pop    %rbp
ffffffff80004b4e:	c3                   	ret

ffffffff80004b4f <thread_start_stub>:
ffffffff80004b4f:	e8 dc f9 ff ff       	call   ffffffff80004530 <thread_deferred_enqueue>
ffffffff80004b54:	4c 89 ef             	mov    %r13,%rdi
ffffffff80004b57:	fb                   	sti
ffffffff80004b58:	41 ff d4             	call   *%r12
ffffffff80004b5b:	e8 40 f9 ff ff       	call   ffffffff800044a0 <thread_return_handler>
ffffffff80004b60:	fa                   	cli
ffffffff80004b61:	f4                   	hlt
ffffffff80004b62:	eb fd                	jmp    ffffffff80004b61 <thread_start_stub+0x12>

ffffffff80004b64 <thread_reap_and_halt>:
ffffffff80004b64:	fa                   	cli
ffffffff80004b65:	48 89 f4             	mov    %rsi,%rsp
ffffffff80004b68:	e8 f3 cc ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80004b6d:	fb                   	sti
ffffffff80004b6e:	f4                   	hlt
ffffffff80004b6f:	eb fd                	jmp    ffffffff80004b6e <thread_reap_and_halt+0xa>
ffffffff80004b71:	cc                   	int3
ffffffff80004b72:	cc                   	int3
ffffffff80004b73:	cc                   	int3

ffffffff80004b74 <syscall_entry>:
ffffffff80004b74:	0f 01 f8             	swapgs
ffffffff80004b77:	65 48 89 24 25 20 00 	mov    %rsp,%gs:0x20
ffffffff80004b7e:	00 00 
ffffffff80004b80:	65 48 8b 24 25 10 00 	mov    %gs:0x10,%rsp
ffffffff80004b87:	00 00 
ffffffff80004b89:	48 8b 64 24 38       	mov    0x38(%rsp),%rsp
ffffffff80004b8e:	48 81 c4 00 20 00 00 	add    $0x2000,%rsp
ffffffff80004b95:	6a 1b                	push   $0x1b
ffffffff80004b97:	65 ff 34 25 20 00 00 	push   %gs:0x20
ffffffff80004b9e:	00 
ffffffff80004b9f:	41 53                	push   %r11
ffffffff80004ba1:	6a 23                	push   $0x23
ffffffff80004ba3:	51                   	push   %rcx
ffffffff80004ba4:	50                   	push   %rax
ffffffff80004ba5:	53                   	push   %rbx
ffffffff80004ba6:	51                   	push   %rcx
ffffffff80004ba7:	52                   	push   %rdx
ffffffff80004ba8:	56                   	push   %rsi
ffffffff80004ba9:	57                   	push   %rdi
ffffffff80004baa:	55                   	push   %rbp
ffffffff80004bab:	41 50                	push   %r8
ffffffff80004bad:	41 51                	push   %r9
ffffffff80004baf:	41 52                	push   %r10
ffffffff80004bb1:	41 53                	push   %r11
ffffffff80004bb3:	41 54                	push   %r12
ffffffff80004bb5:	41 55                	push   %r13
ffffffff80004bb7:	41 56                	push   %r14
ffffffff80004bb9:	41 57                	push   %r15
ffffffff80004bbb:	48 89 e7             	mov    %rsp,%rdi
ffffffff80004bbe:	e8 fd 01 00 00       	call   ffffffff80004dc0 <syscall_handler>
ffffffff80004bc3:	41 5f                	pop    %r15
ffffffff80004bc5:	41 5e                	pop    %r14
ffffffff80004bc7:	41 5d                	pop    %r13
ffffffff80004bc9:	41 5c                	pop    %r12
ffffffff80004bcb:	41 5b                	pop    %r11
ffffffff80004bcd:	41 5a                	pop    %r10
ffffffff80004bcf:	41 59                	pop    %r9
ffffffff80004bd1:	41 58                	pop    %r8
ffffffff80004bd3:	5d                   	pop    %rbp
ffffffff80004bd4:	5f                   	pop    %rdi
ffffffff80004bd5:	5e                   	pop    %rsi
ffffffff80004bd6:	5a                   	pop    %rdx
ffffffff80004bd7:	59                   	pop    %rcx
ffffffff80004bd8:	5b                   	pop    %rbx
ffffffff80004bd9:	58                   	pop    %rax
ffffffff80004bda:	59                   	pop    %rcx
ffffffff80004bdb:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80004bdf:	41 5b                	pop    %r11
ffffffff80004be1:	5c                   	pop    %rsp
ffffffff80004be2:	0f 01 f8             	swapgs
ffffffff80004be5:	48 0f 07             	sysretq
ffffffff80004be8:	cc                   	int3
ffffffff80004be9:	cc                   	int3
ffffffff80004bea:	cc                   	int3
ffffffff80004beb:	cc                   	int3
ffffffff80004bec:	cc                   	int3
ffffffff80004bed:	cc                   	int3
ffffffff80004bee:	cc                   	int3
ffffffff80004bef:	cc                   	int3

ffffffff80004bf0 <syscall_init_cpu>:
ffffffff80004bf0:	55                   	push   %rbp
ffffffff80004bf1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004bf4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80004bf8:	bf 80 00 00 c0       	mov    $0xc0000080,%edi
ffffffff80004bfd:	e8 6e 00 00 00       	call   ffffffff80004c70 <rdmsr>
ffffffff80004c02:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80004c06:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004c0a:	48 83 c8 01          	or     $0x1,%rax
ffffffff80004c0e:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80004c12:	48 8b 75 f8          	mov    -0x8(%rbp),%rsi
ffffffff80004c16:	bf 80 00 00 c0       	mov    $0xc0000080,%edi
ffffffff80004c1b:	e8 80 00 00 00       	call   ffffffff80004ca0 <wrmsr>
ffffffff80004c20:	48 b8 00 00 00 00 08 	movabs $0x10000800000000,%rax
ffffffff80004c27:	00 10 00 
ffffffff80004c2a:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80004c2e:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff80004c32:	bf 81 00 00 c0       	mov    $0xc0000081,%edi
ffffffff80004c37:	e8 64 00 00 00       	call   ffffffff80004ca0 <wrmsr>
ffffffff80004c3c:	bf 82 00 00 c0       	mov    $0xc0000082,%edi
ffffffff80004c41:	48 be 74 4b 00 80 ff 	movabs $0xffffffff80004b74,%rsi
ffffffff80004c48:	ff ff ff 
ffffffff80004c4b:	e8 50 00 00 00       	call   ffffffff80004ca0 <wrmsr>
ffffffff80004c50:	bf 84 00 00 c0       	mov    $0xc0000084,%edi
ffffffff80004c55:	be 00 77 04 00       	mov    $0x47700,%esi
ffffffff80004c5a:	e8 41 00 00 00       	call   ffffffff80004ca0 <wrmsr>
ffffffff80004c5f:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80004c63:	5d                   	pop    %rbp
ffffffff80004c64:	c3                   	ret
ffffffff80004c65:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80004c6c:	00 00 00 00 

ffffffff80004c70 <rdmsr>:
ffffffff80004c70:	55                   	push   %rbp
ffffffff80004c71:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004c74:	48 83 ec 0c          	sub    $0xc,%rsp
ffffffff80004c78:	89 7d fc             	mov    %edi,-0x4(%rbp)
ffffffff80004c7b:	8b 4d fc             	mov    -0x4(%rbp),%ecx
ffffffff80004c7e:	0f 32                	rdmsr
ffffffff80004c80:	89 45 f8             	mov    %eax,-0x8(%rbp)
ffffffff80004c83:	89 55 f4             	mov    %edx,-0xc(%rbp)
ffffffff80004c86:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80004c89:	48 c1 e0 20          	shl    $0x20,%rax
ffffffff80004c8d:	8b 4d f8             	mov    -0x8(%rbp),%ecx
ffffffff80004c90:	48 09 c8             	or     %rcx,%rax
ffffffff80004c93:	48 83 c4 0c          	add    $0xc,%rsp
ffffffff80004c97:	5d                   	pop    %rbp
ffffffff80004c98:	c3                   	ret
ffffffff80004c99:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80004ca0 <wrmsr>:
ffffffff80004ca0:	55                   	push   %rbp
ffffffff80004ca1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004ca4:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80004ca8:	89 7d fc             	mov    %edi,-0x4(%rbp)
ffffffff80004cab:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80004caf:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004cb3:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80004cb6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004cba:	48 c1 e8 20          	shr    $0x20,%rax
ffffffff80004cbe:	89 45 e8             	mov    %eax,-0x18(%rbp)
ffffffff80004cc1:	8b 4d fc             	mov    -0x4(%rbp),%ecx
ffffffff80004cc4:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80004cc7:	8b 55 e8             	mov    -0x18(%rbp),%edx
ffffffff80004cca:	0f 30                	wrmsr
ffffffff80004ccc:	48 83 c4 18          	add    $0x18,%rsp
ffffffff80004cd0:	5d                   	pop    %rbp
ffffffff80004cd1:	c3                   	ret
ffffffff80004cd2:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80004cd9:	1f 84 00 00 00 00 00 

ffffffff80004ce0 <validate_user_ptr>:
ffffffff80004ce0:	55                   	push   %rbp
ffffffff80004ce1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004ce4:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80004ce8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80004cec:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80004cf0:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80004cf5:	75 0c                	jne    ffffffff80004d03 <validate_user_ptr+0x23>
ffffffff80004cf7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%rbp)
ffffffff80004cfe:	e9 b1 00 00 00       	jmp    ffffffff80004db4 <validate_user_ptr+0xd4>
ffffffff80004d03:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004d07:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80004d0b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004d0f:	48 03 45 e8          	add    -0x18(%rbp),%rax
ffffffff80004d13:	48 83 e8 01          	sub    $0x1,%rax
ffffffff80004d17:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80004d1b:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80004d1f:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
ffffffff80004d23:	73 30                	jae    ffffffff80004d55 <validate_user_ptr+0x75>
ffffffff80004d25:	48 bf 87 b7 00 80 ff 	movabs $0xffffffff8000b787,%rdi
ffffffff80004d2c:	ff ff ff 
ffffffff80004d2f:	e8 3c c3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004d34:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80004d38:	e8 63 c2 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80004d3d:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff80004d44:	ff ff ff 
ffffffff80004d47:	e8 24 c3 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004d4c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80004d53:	eb 5f                	jmp    ffffffff80004db4 <validate_user_ptr+0xd4>
ffffffff80004d55:	48 b8 ff ff ff ff ff 	movabs $0x7fffffffffff,%rax
ffffffff80004d5c:	7f 00 00 
ffffffff80004d5f:	48 39 45 d8          	cmp    %rax,-0x28(%rbp)
ffffffff80004d63:	76 48                	jbe    ffffffff80004dad <validate_user_ptr+0xcd>
ffffffff80004d65:	48 bf 5a bb 00 80 ff 	movabs $0xffffffff8000bb5a,%rdi
ffffffff80004d6c:	ff ff ff 
ffffffff80004d6f:	e8 fc c2 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004d74:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80004d78:	e8 23 c2 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80004d7d:	48 bf 19 b9 00 80 ff 	movabs $0xffffffff8000b919,%rdi
ffffffff80004d84:	ff ff ff 
ffffffff80004d87:	e8 e4 c2 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004d8c:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80004d90:	e8 0b c2 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80004d95:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff80004d9c:	ff ff ff 
ffffffff80004d9f:	e8 cc c2 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004da4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80004dab:	eb 07                	jmp    ffffffff80004db4 <validate_user_ptr+0xd4>
ffffffff80004dad:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%rbp)
ffffffff80004db4:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80004db7:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80004dbb:	5d                   	pop    %rbp
ffffffff80004dbc:	c3                   	ret
ffffffff80004dbd:	0f 1f 00             	nopl   (%rax)

ffffffff80004dc0 <syscall_handler>:
ffffffff80004dc0:	55                   	push   %rbp
ffffffff80004dc1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80004dc4:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80004dc8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80004dcc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004dd0:	48 8b 40 70          	mov    0x70(%rax),%rax
ffffffff80004dd4:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80004dd8:	48 c7 45 e8 f7 ff ff 	movq   $0xfffffffffffffff7,-0x18(%rbp)
ffffffff80004ddf:	ff 
ffffffff80004de0:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80004de4:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80004de8:	48 2d 01 01 00 00    	sub    $0x101,%rax
ffffffff80004dee:	0f 84 97 00 00 00    	je     ffffffff80004e8b <syscall_handler+0xcb>
ffffffff80004df4:	eb 00                	jmp    ffffffff80004df6 <syscall_handler+0x36>
ffffffff80004df6:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004dfa:	48 2d 01 02 00 00    	sub    $0x201,%rax
ffffffff80004e00:	74 7b                	je     ffffffff80004e7d <syscall_handler+0xbd>
ffffffff80004e02:	eb 00                	jmp    ffffffff80004e04 <syscall_handler+0x44>
ffffffff80004e04:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004e08:	48 2d 01 03 00 00    	sub    $0x301,%rax
ffffffff80004e0e:	0f 84 cb 00 00 00    	je     ffffffff80004edf <syscall_handler+0x11f>
ffffffff80004e14:	eb 00                	jmp    ffffffff80004e16 <syscall_handler+0x56>
ffffffff80004e16:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004e1a:	48 2d 02 03 00 00    	sub    $0x302,%rax
ffffffff80004e20:	0f 84 d7 00 00 00    	je     ffffffff80004efd <syscall_handler+0x13d>
ffffffff80004e26:	eb 00                	jmp    ffffffff80004e28 <syscall_handler+0x68>
ffffffff80004e28:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004e2c:	48 2d 03 03 00 00    	sub    $0x303,%rax
ffffffff80004e32:	0f 84 4e 01 00 00    	je     ffffffff80004f86 <syscall_handler+0x1c6>
ffffffff80004e38:	eb 00                	jmp    ffffffff80004e3a <syscall_handler+0x7a>
ffffffff80004e3a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004e3e:	48 2d 01 06 00 00    	sub    $0x601,%rax
ffffffff80004e44:	74 79                	je     ffffffff80004ebf <syscall_handler+0xff>
ffffffff80004e46:	eb 00                	jmp    ffffffff80004e48 <syscall_handler+0x88>
ffffffff80004e48:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004e4c:	48 2d 02 06 00 00    	sub    $0x602,%rax
ffffffff80004e52:	0f 84 4c 01 00 00    	je     ffffffff80004fa4 <syscall_handler+0x1e4>
ffffffff80004e58:	eb 00                	jmp    ffffffff80004e5a <syscall_handler+0x9a>
ffffffff80004e5a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004e5e:	48 2d 03 06 00 00    	sub    $0x603,%rax
ffffffff80004e64:	0f 84 76 01 00 00    	je     ffffffff80004fe0 <syscall_handler+0x220>
ffffffff80004e6a:	eb 00                	jmp    ffffffff80004e6c <syscall_handler+0xac>
ffffffff80004e6c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80004e70:	48 2d 01 0b 00 00    	sub    $0xb01,%rax
ffffffff80004e76:	74 29                	je     ffffffff80004ea1 <syscall_handler+0xe1>
ffffffff80004e78:	e9 b8 01 00 00       	jmp    ffffffff80005035 <syscall_handler+0x275>
ffffffff80004e7d:	e8 3e 02 00 00       	call   ffffffff800050c0 <sys_yield>
ffffffff80004e82:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004e86:	e9 ca 01 00 00       	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80004e8b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004e8f:	48 8b 78 48          	mov    0x48(%rax),%rdi
ffffffff80004e93:	e8 38 02 00 00       	call   ffffffff800050d0 <sys_exit>
ffffffff80004e98:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004e9c:	e9 b4 01 00 00       	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80004ea1:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004ea5:	48 8b 78 48          	mov    0x48(%rax),%rdi
ffffffff80004ea9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004ead:	48 8b 70 50          	mov    0x50(%rax),%rsi
ffffffff80004eb1:	e8 5a 02 00 00       	call   ffffffff80005110 <sys_feature_check>
ffffffff80004eb6:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004eba:	e9 96 01 00 00       	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80004ebf:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004ec3:	48 8b 78 48          	mov    0x48(%rax),%rdi
ffffffff80004ec7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004ecb:	48 8b 70 50          	mov    0x50(%rax),%rsi
ffffffff80004ecf:	e8 2c 51 00 00       	call   ffffffff8000a000 <sys_ipc_create>
ffffffff80004ed4:	48 98                	cltq
ffffffff80004ed6:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004eda:	e9 76 01 00 00       	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80004edf:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004ee3:	48 8b 78 48          	mov    0x48(%rax),%rdi
ffffffff80004ee7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004eeb:	48 8b 70 50          	mov    0x50(%rax),%rsi
ffffffff80004eef:	e8 ac 02 00 00       	call   ffffffff800051a0 <sys_vmo_create>
ffffffff80004ef4:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004ef8:	e9 58 01 00 00       	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80004efd:	48 bf 21 be 00 80 ff 	movabs $0xffffffff8000be21,%rdi
ffffffff80004f04:	ff ff ff 
ffffffff80004f07:	e8 64 c1 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004f0c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f10:	48 8b 78 28          	mov    0x28(%rax),%rdi
ffffffff80004f14:	e8 87 c0 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80004f19:	48 bf 18 bb 00 80 ff 	movabs $0xffffffff8000bb18,%rdi
ffffffff80004f20:	ff ff ff 
ffffffff80004f23:	e8 48 c1 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004f28:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f2c:	48 8b 78 38          	mov    0x38(%rax),%rdi
ffffffff80004f30:	e8 6b c0 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80004f35:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff80004f3c:	ff ff ff 
ffffffff80004f3f:	e8 2c c1 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004f44:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f48:	48 8b 40 48          	mov    0x48(%rax),%rax
ffffffff80004f4c:	89 c7                	mov    %eax,%edi
ffffffff80004f4e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f52:	48 8b 70 50          	mov    0x50(%rax),%rsi
ffffffff80004f56:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f5a:	48 8b 50 58          	mov    0x58(%rax),%rdx
ffffffff80004f5e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f62:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80004f66:	89 c1                	mov    %eax,%ecx
ffffffff80004f68:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f6c:	4c 8b 40 38          	mov    0x38(%rax),%r8
ffffffff80004f70:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f74:	4c 8b 48 30          	mov    0x30(%rax),%r9
ffffffff80004f78:	e8 63 03 00 00       	call   ffffffff800052e0 <sys_vmo_map>
ffffffff80004f7d:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004f81:	e9 cf 00 00 00       	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80004f86:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f8a:	48 8b 78 48          	mov    0x48(%rax),%rdi
ffffffff80004f8e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004f92:	48 8b 70 50          	mov    0x50(%rax),%rsi
ffffffff80004f96:	e8 a5 06 00 00       	call   ffffffff80005640 <sys_vmm_unmap>
ffffffff80004f9b:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004f9f:	e9 b1 00 00 00       	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80004fa4:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004fa8:	48 8b 40 48          	mov    0x48(%rax),%rax
ffffffff80004fac:	89 c7                	mov    %eax,%edi
ffffffff80004fae:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004fb2:	48 8b 70 50          	mov    0x50(%rax),%rsi
ffffffff80004fb6:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004fba:	48 8b 40 58          	mov    0x58(%rax),%rax
ffffffff80004fbe:	89 c2                	mov    %eax,%edx
ffffffff80004fc0:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004fc4:	48 8b 48 28          	mov    0x28(%rax),%rcx
ffffffff80004fc8:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004fcc:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff80004fd0:	41 89 c0             	mov    %eax,%r8d
ffffffff80004fd3:	e8 f8 54 00 00       	call   ffffffff8000a4d0 <sys_ipc_send>
ffffffff80004fd8:	48 98                	cltq
ffffffff80004fda:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80004fde:	eb 75                	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80004fe0:	48 bf fc b3 00 80 ff 	movabs $0xffffffff8000b3fc,%rdi
ffffffff80004fe7:	ff ff ff 
ffffffff80004fea:	e8 81 c0 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80004fef:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004ff3:	48 8b 40 48          	mov    0x48(%rax),%rax
ffffffff80004ff7:	89 c7                	mov    %eax,%edi
ffffffff80004ff9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80004ffd:	48 8b 70 50          	mov    0x50(%rax),%rsi
ffffffff80005001:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005005:	48 8b 50 58          	mov    0x58(%rax),%rdx
ffffffff80005009:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000500d:	48 8b 48 28          	mov    0x28(%rax),%rcx
ffffffff80005011:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005015:	4c 8b 40 38          	mov    0x38(%rax),%r8
ffffffff80005019:	e8 92 59 00 00       	call   ffffffff8000a9b0 <sys_ipc_recv>
ffffffff8000501e:	48 98                	cltq
ffffffff80005020:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80005024:	48 bf 2f c0 00 80 ff 	movabs $0xffffffff8000c02f,%rdi
ffffffff8000502b:	ff ff ff 
ffffffff8000502e:	e8 3d c0 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005033:	eb 20                	jmp    ffffffff80005055 <syscall_handler+0x295>
ffffffff80005035:	48 bf a3 b7 00 80 ff 	movabs $0xffffffff8000b7a3,%rdi
ffffffff8000503c:	ff ff ff 
ffffffff8000503f:	e8 2c c0 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005044:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80005048:	e8 53 bf ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff8000504d:	48 c7 45 e8 f7 ff ff 	movq   $0xfffffffffffffff7,-0x18(%rbp)
ffffffff80005054:	ff 
ffffffff80005055:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff8000505a:	7d 46                	jge    ffffffff800050a2 <syscall_handler+0x2e2>
ffffffff8000505c:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80005061:	74 3f                	je     ffffffff800050a2 <syscall_handler+0x2e2>
ffffffff80005063:	48 bf f1 bb 00 80 ff 	movabs $0xffffffff8000bbf1,%rdi
ffffffff8000506a:	ff ff ff 
ffffffff8000506d:	e8 fe bf ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005072:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80005076:	e8 25 bf ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff8000507b:	48 bf 7b bb 00 80 ff 	movabs $0xffffffff8000bb7b,%rdi
ffffffff80005082:	ff ff ff 
ffffffff80005085:	e8 e6 bf ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000508a:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000508e:	e8 0d bf ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80005093:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff8000509a:	ff ff ff 
ffffffff8000509d:	e8 ce bf ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800050a2:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff800050a6:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800050aa:	48 89 48 70          	mov    %rcx,0x70(%rax)
ffffffff800050ae:	48 83 c4 20          	add    $0x20,%rsp
ffffffff800050b2:	5d                   	pop    %rbp
ffffffff800050b3:	c3                   	ret
ffffffff800050b4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800050bb:	00 00 00 00 00 

ffffffff800050c0 <sys_yield>:
ffffffff800050c0:	55                   	push   %rbp
ffffffff800050c1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800050c4:	31 ff                	xor    %edi,%edi
ffffffff800050c6:	e8 15 e5 ff ff       	call   ffffffff800035e0 <scheduler_yield>
ffffffff800050cb:	31 c0                	xor    %eax,%eax
ffffffff800050cd:	5d                   	pop    %rbp
ffffffff800050ce:	c3                   	ret
ffffffff800050cf:	90                   	nop

ffffffff800050d0 <sys_exit>:
ffffffff800050d0:	55                   	push   %rbp
ffffffff800050d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800050d4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800050d8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800050dc:	e8 1f f6 ff ff       	call   ffffffff80004700 <thread_get_current>
ffffffff800050e1:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800050e5:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800050ea:	74 10                	je     ffffffff800050fc <sys_exit+0x2c>
ffffffff800050ec:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800050f0:	e8 db f2 ff ff       	call   ffffffff800043d0 <thread_exit>
ffffffff800050f5:	31 ff                	xor    %edi,%edi
ffffffff800050f7:	e8 e4 e4 ff ff       	call   ffffffff800035e0 <scheduler_yield>
ffffffff800050fc:	48 c7 c0 f6 ff ff ff 	mov    $0xfffffffffffffff6,%rax
ffffffff80005103:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80005107:	5d                   	pop    %rbp
ffffffff80005108:	c3                   	ret
ffffffff80005109:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80005110 <sys_feature_check>:
ffffffff80005110:	55                   	push   %rbp
ffffffff80005111:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005114:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80005118:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000511c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80005120:	48 83 7d f0 01       	cmpq   $0x1,-0x10(%rbp)
ffffffff80005125:	75 5e                	jne    ffffffff80005185 <sys_feature_check+0x75>
ffffffff80005127:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000512b:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000512f:	48 2d 00 01 00 00    	sub    $0x100,%rax
ffffffff80005135:	74 3a                	je     ffffffff80005171 <sys_feature_check+0x61>
ffffffff80005137:	eb 00                	jmp    ffffffff80005139 <sys_feature_check+0x29>
ffffffff80005139:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000513d:	48 2d 00 02 00 00    	sub    $0x200,%rax
ffffffff80005143:	74 2c                	je     ffffffff80005171 <sys_feature_check+0x61>
ffffffff80005145:	eb 00                	jmp    ffffffff80005147 <sys_feature_check+0x37>
ffffffff80005147:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000514b:	48 2d 00 03 00 00    	sub    $0x300,%rax
ffffffff80005151:	74 1e                	je     ffffffff80005171 <sys_feature_check+0x61>
ffffffff80005153:	eb 00                	jmp    ffffffff80005155 <sys_feature_check+0x45>
ffffffff80005155:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80005159:	48 2d 00 06 00 00    	sub    $0x600,%rax
ffffffff8000515f:	74 10                	je     ffffffff80005171 <sys_feature_check+0x61>
ffffffff80005161:	eb 00                	jmp    ffffffff80005163 <sys_feature_check+0x53>
ffffffff80005163:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80005167:	48 2d 00 0b 00 00    	sub    $0xb00,%rax
ffffffff8000516d:	75 0c                	jne    ffffffff8000517b <sys_feature_check+0x6b>
ffffffff8000516f:	eb 00                	jmp    ffffffff80005171 <sys_feature_check+0x61>
ffffffff80005171:	48 c7 45 f8 01 00 00 	movq   $0x1,-0x8(%rbp)
ffffffff80005178:	00 
ffffffff80005179:	eb 12                	jmp    ffffffff8000518d <sys_feature_check+0x7d>
ffffffff8000517b:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80005182:	00 
ffffffff80005183:	eb 08                	jmp    ffffffff8000518d <sys_feature_check+0x7d>
ffffffff80005185:	48 c7 45 f8 f7 ff ff 	movq   $0xfffffffffffffff7,-0x8(%rbp)
ffffffff8000518c:	ff 
ffffffff8000518d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005191:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80005195:	5d                   	pop    %rbp
ffffffff80005196:	c3                   	ret
ffffffff80005197:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
ffffffff8000519e:	00 00 

ffffffff800051a0 <sys_vmo_create>:
ffffffff800051a0:	55                   	push   %rbp
ffffffff800051a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800051a4:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff800051a8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800051ac:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff800051b0:	48 bf f5 b0 00 80 ff 	movabs $0xffffffff8000b0f5,%rdi
ffffffff800051b7:	ff ff ff 
ffffffff800051ba:	e8 b1 be ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800051bf:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800051c4:	75 1c                	jne    ffffffff800051e2 <sys_vmo_create+0x42>
ffffffff800051c6:	48 bf dc b2 00 80 ff 	movabs $0xffffffff8000b2dc,%rdi
ffffffff800051cd:	ff ff ff 
ffffffff800051d0:	e8 9b be ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800051d5:	48 c7 45 f8 ff ff ff 	movq   $0xffffffffffffffff,-0x8(%rbp)
ffffffff800051dc:	ff 
ffffffff800051dd:	e9 ea 00 00 00       	jmp    ffffffff800052cc <sys_vmo_create+0x12c>
ffffffff800051e2:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800051e6:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff800051ec:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
ffffffff800051f2:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800051f6:	e8 05 f5 ff ff       	call   ffffffff80004700 <thread_get_current>
ffffffff800051fb:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800051ff:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80005204:	74 0b                	je     ffffffff80005211 <sys_vmo_create+0x71>
ffffffff80005206:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000520a:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff8000520f:	75 1c                	jne    ffffffff8000522d <sys_vmo_create+0x8d>
ffffffff80005211:	48 bf fe b2 00 80 ff 	movabs $0xffffffff8000b2fe,%rdi
ffffffff80005218:	ff ff ff 
ffffffff8000521b:	e8 50 be ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005220:	48 c7 45 f8 f6 ff ff 	movq   $0xfffffffffffffff6,-0x8(%rbp)
ffffffff80005227:	ff 
ffffffff80005228:	e9 9f 00 00 00       	jmp    ffffffff800052cc <sys_vmo_create+0x12c>
ffffffff8000522d:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80005231:	e8 ba 2c 00 00       	call   ffffffff80007ef0 <vmo_create_anon>
ffffffff80005236:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff8000523a:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff8000523f:	75 19                	jne    ffffffff8000525a <sys_vmo_create+0xba>
ffffffff80005241:	48 bf 8a b4 00 80 ff 	movabs $0xffffffff8000b48a,%rdi
ffffffff80005248:	ff ff ff 
ffffffff8000524b:	e8 20 be ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005250:	48 c7 45 f8 fe ff ff 	movq   $0xfffffffffffffffe,-0x8(%rbp)
ffffffff80005257:	ff 
ffffffff80005258:	eb 72                	jmp    ffffffff800052cc <sys_vmo_create+0x12c>
ffffffff8000525a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000525e:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff80005262:	48 83 c7 40          	add    $0x40,%rdi
ffffffff80005266:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff8000526a:	ba 7b 00 00 00       	mov    $0x7b,%edx
ffffffff8000526f:	e8 2c c7 ff ff       	call   ffffffff800019a0 <handle_create>
ffffffff80005274:	89 45 d4             	mov    %eax,-0x2c(%rbp)
ffffffff80005277:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000527b:	e8 e0 c5 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80005280:	83 7d d4 00          	cmpl   $0x0,-0x2c(%rbp)
ffffffff80005284:	75 0a                	jne    ffffffff80005290 <sys_vmo_create+0xf0>
ffffffff80005286:	48 c7 45 f8 f1 ff ff 	movq   $0xfffffffffffffff1,-0x8(%rbp)
ffffffff8000528d:	ff 
ffffffff8000528e:	eb 3c                	jmp    ffffffff800052cc <sys_vmo_create+0x12c>
ffffffff80005290:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80005294:	48 8d 75 d4          	lea    -0x2c(%rbp),%rsi
ffffffff80005298:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000529d:	e8 3e 04 00 00       	call   ffffffff800056e0 <copy_to_user>
ffffffff800052a2:	a8 01                	test   $0x1,%al
ffffffff800052a4:	75 1e                	jne    ffffffff800052c4 <sys_vmo_create+0x124>
ffffffff800052a6:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800052aa:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff800052ae:	48 83 c7 40          	add    $0x40,%rdi
ffffffff800052b2:	8b 75 d4             	mov    -0x2c(%rbp),%esi
ffffffff800052b5:	e8 96 cd ff ff       	call   ffffffff80002050 <handle_close>
ffffffff800052ba:	48 c7 45 f8 f2 ff ff 	movq   $0xfffffffffffffff2,-0x8(%rbp)
ffffffff800052c1:	ff 
ffffffff800052c2:	eb 08                	jmp    ffffffff800052cc <sys_vmo_create+0x12c>
ffffffff800052c4:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800052cb:	00 
ffffffff800052cc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800052d0:	48 83 c4 30          	add    $0x30,%rsp
ffffffff800052d4:	5d                   	pop    %rbp
ffffffff800052d5:	c3                   	ret
ffffffff800052d6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff800052dd:	00 00 00 

ffffffff800052e0 <sys_vmo_map>:
ffffffff800052e0:	55                   	push   %rbp
ffffffff800052e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800052e4:	48 83 ec 70          	sub    $0x70,%rsp
ffffffff800052e8:	89 7d f4             	mov    %edi,-0xc(%rbp)
ffffffff800052eb:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff800052ef:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff800052f3:	89 4d dc             	mov    %ecx,-0x24(%rbp)
ffffffff800052f6:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
ffffffff800052fa:	4c 89 4d c8          	mov    %r9,-0x38(%rbp)
ffffffff800052fe:	48 bf 5e b9 00 80 ff 	movabs $0xffffffff8000b95e,%rdi
ffffffff80005305:	ff ff ff 
ffffffff80005308:	e8 63 bd ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000530d:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80005312:	75 1c                	jne    ffffffff80005330 <sys_vmo_map+0x50>
ffffffff80005314:	48 bf 63 b6 00 80 ff 	movabs $0xffffffff8000b663,%rdi
ffffffff8000531b:	ff ff ff 
ffffffff8000531e:	e8 4d bd ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005323:	48 c7 45 f8 ff ff ff 	movq   $0xffffffffffffffff,-0x8(%rbp)
ffffffff8000532a:	ff 
ffffffff8000532b:	e9 f9 02 00 00       	jmp    ffffffff80005629 <sys_vmo_map+0x349>
ffffffff80005330:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80005334:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff8000533a:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
ffffffff80005340:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80005344:	48 bf 0f bd 00 80 ff 	movabs $0xffffffff8000bd0f,%rdi
ffffffff8000534b:	ff ff ff 
ffffffff8000534e:	e8 1d bd ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005353:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80005356:	89 c7                	mov    %eax,%edi
ffffffff80005358:	e8 43 bc ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff8000535d:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff80005364:	ff ff ff 
ffffffff80005367:	e8 04 bd ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000536c:	e8 8f f3 ff ff       	call   ffffffff80004700 <thread_get_current>
ffffffff80005371:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80005375:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff8000537a:	74 1a                	je     ffffffff80005396 <sys_vmo_map+0xb6>
ffffffff8000537c:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80005380:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff80005385:	74 0f                	je     ffffffff80005396 <sys_vmo_map+0xb6>
ffffffff80005387:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000538b:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff8000538f:	48 83 78 20 00       	cmpq   $0x0,0x20(%rax)
ffffffff80005394:	75 1c                	jne    ffffffff800053b2 <sys_vmo_map+0xd2>
ffffffff80005396:	48 bf c6 bf 00 80 ff 	movabs $0xffffffff8000bfc6,%rdi
ffffffff8000539d:	ff ff ff 
ffffffff800053a0:	e8 cb bc ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800053a5:	48 c7 45 f8 f6 ff ff 	movq   $0xfffffffffffffff6,-0x8(%rbp)
ffffffff800053ac:	ff 
ffffffff800053ad:	e9 77 02 00 00       	jmp    ffffffff80005629 <sys_vmo_map+0x349>
ffffffff800053b2:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff800053b6:	be 08 00 00 00       	mov    $0x8,%esi
ffffffff800053bb:	e8 20 f9 ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff800053c0:	83 f8 00             	cmp    $0x0,%eax
ffffffff800053c3:	75 1c                	jne    ffffffff800053e1 <sys_vmo_map+0x101>
ffffffff800053c5:	48 bf 24 b1 00 80 ff 	movabs $0xffffffff8000b124,%rdi
ffffffff800053cc:	ff ff ff 
ffffffff800053cf:	e8 9c bc ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800053d4:	48 c7 45 f8 ff ff ff 	movq   $0xffffffffffffffff,-0x8(%rbp)
ffffffff800053db:	ff 
ffffffff800053dc:	e9 48 02 00 00       	jmp    ffffffff80005629 <sys_vmo_map+0x349>
ffffffff800053e1:	c7 45 bc 40 00 00 00 	movl   $0x40,-0x44(%rbp)
ffffffff800053e8:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800053eb:	83 e0 01             	and    $0x1,%eax
ffffffff800053ee:	83 f8 00             	cmp    $0x0,%eax
ffffffff800053f1:	74 09                	je     ffffffff800053fc <sys_vmo_map+0x11c>
ffffffff800053f3:	8b 45 bc             	mov    -0x44(%rbp),%eax
ffffffff800053f6:	83 c8 01             	or     $0x1,%eax
ffffffff800053f9:	89 45 bc             	mov    %eax,-0x44(%rbp)
ffffffff800053fc:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800053ff:	83 e0 02             	and    $0x2,%eax
ffffffff80005402:	83 f8 00             	cmp    $0x0,%eax
ffffffff80005405:	74 09                	je     ffffffff80005410 <sys_vmo_map+0x130>
ffffffff80005407:	8b 45 bc             	mov    -0x44(%rbp),%eax
ffffffff8000540a:	83 c8 02             	or     $0x2,%eax
ffffffff8000540d:	89 45 bc             	mov    %eax,-0x44(%rbp)
ffffffff80005410:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80005413:	83 c8 08             	or     $0x8,%eax
ffffffff80005416:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff80005419:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000541d:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff80005421:	48 83 c7 40          	add    $0x40,%rdi
ffffffff80005425:	8b 75 f4             	mov    -0xc(%rbp),%esi
ffffffff80005428:	8b 55 bc             	mov    -0x44(%rbp),%edx
ffffffff8000542b:	e8 80 ca ff ff       	call   ffffffff80001eb0 <handle_lookup>
ffffffff80005430:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80005434:	48 83 7d b0 00       	cmpq   $0x0,-0x50(%rbp)
ffffffff80005439:	75 1c                	jne    ffffffff80005457 <sys_vmo_map+0x177>
ffffffff8000543b:	48 bf 8f b5 00 80 ff 	movabs $0xffffffff8000b58f,%rdi
ffffffff80005442:	ff ff ff 
ffffffff80005445:	e8 26 bc ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000544a:	48 c7 45 f8 f3 ff ff 	movq   $0xfffffffffffffff3,-0x8(%rbp)
ffffffff80005451:	ff 
ffffffff80005452:	e9 d2 01 00 00       	jmp    ffffffff80005629 <sys_vmo_map+0x349>
ffffffff80005457:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff8000545b:	83 38 0a             	cmpl   $0xa,(%rax)
ffffffff8000545e:	74 25                	je     ffffffff80005485 <sys_vmo_map+0x1a5>
ffffffff80005460:	48 8b 7d b0          	mov    -0x50(%rbp),%rdi
ffffffff80005464:	e8 f7 c3 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80005469:	48 bf 69 c0 00 80 ff 	movabs $0xffffffff8000c069,%rdi
ffffffff80005470:	ff ff ff 
ffffffff80005473:	e8 f8 bb ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005478:	48 c7 45 f8 f3 ff ff 	movq   $0xfffffffffffffff3,-0x8(%rbp)
ffffffff8000547f:	ff 
ffffffff80005480:	e9 a4 01 00 00       	jmp    ffffffff80005629 <sys_vmo_map+0x349>
ffffffff80005485:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff80005489:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff8000548d:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80005491:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80005495:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80005499:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff8000549d:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800054a1:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff800054a5:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff800054aa:	75 4a                	jne    ffffffff800054f6 <sys_vmo_map+0x216>
ffffffff800054ac:	48 8b 7d a0          	mov    -0x60(%rbp),%rdi
ffffffff800054b0:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800054b4:	e8 d7 02 00 00       	call   ffffffff80005790 <spinlock_acquire>
ffffffff800054b9:	48 8b 7d a0          	mov    -0x60(%rbp),%rdi
ffffffff800054bd:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff800054c1:	e8 7a 31 00 00       	call   ffffffff80008640 <vmm_find_free_region>
ffffffff800054c6:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff800054ca:	48 8b 7d a0          	mov    -0x60(%rbp),%rdi
ffffffff800054ce:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800054d2:	e8 f9 02 00 00       	call   ffffffff800057d0 <spinlock_release>
ffffffff800054d7:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff800054dc:	75 16                	jne    ffffffff800054f4 <sys_vmo_map+0x214>
ffffffff800054de:	48 8b 7d b0          	mov    -0x50(%rbp),%rdi
ffffffff800054e2:	e8 79 c3 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff800054e7:	48 c7 45 f8 fe ff ff 	movq   $0xfffffffffffffffe,-0x8(%rbp)
ffffffff800054ee:	ff 
ffffffff800054ef:	e9 35 01 00 00       	jmp    ffffffff80005629 <sys_vmo_map+0x349>
ffffffff800054f4:	eb 00                	jmp    ffffffff800054f6 <sys_vmo_map+0x216>
ffffffff800054f6:	48 bf e7 bf 00 80 ff 	movabs $0xffffffff8000bfe7,%rdi
ffffffff800054fd:	ff ff ff 
ffffffff80005500:	e8 6b bb ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005505:	48 8b 7d 98          	mov    -0x68(%rbp),%rdi
ffffffff80005509:	e8 92 ba ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff8000550e:	48 bf c3 b4 00 80 ff 	movabs $0xffffffff8000b4c3,%rdi
ffffffff80005515:	ff ff ff 
ffffffff80005518:	e8 53 bb ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000551d:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80005521:	e8 7a ba ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80005526:	48 bf 3b be 00 80 ff 	movabs $0xffffffff8000be3b,%rdi
ffffffff8000552d:	ff ff ff 
ffffffff80005530:	e8 3b bb ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005535:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80005538:	89 c7                	mov    %eax,%edi
ffffffff8000553a:	e8 61 ba ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff8000553f:	48 bf 64 b0 00 80 ff 	movabs $0xffffffff8000b064,%rdi
ffffffff80005546:	ff ff ff 
ffffffff80005549:	e8 22 bb ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000554e:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff80005552:	e8 49 ba ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80005557:	48 bf 2b bd 00 80 ff 	movabs $0xffffffff8000bd2b,%rdi
ffffffff8000555e:	ff ff ff 
ffffffff80005561:	e8 0a bb ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005566:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000556a:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff8000556e:	e8 2d ba ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80005573:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff8000557a:	ff ff ff 
ffffffff8000557d:	e8 ee ba ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005582:	48 8b 7d a0          	mov    -0x60(%rbp),%rdi
ffffffff80005586:	48 8b 75 98          	mov    -0x68(%rbp),%rsi
ffffffff8000558a:	48 8b 55 e0          	mov    -0x20(%rbp),%rdx
ffffffff8000558e:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff80005591:	4c 8b 45 a8          	mov    -0x58(%rbp),%r8
ffffffff80005595:	4c 8b 4d d0          	mov    -0x30(%rbp),%r9
ffffffff80005599:	e8 02 32 00 00       	call   ffffffff800087a0 <vmm_map>
ffffffff8000559e:	89 45 94             	mov    %eax,-0x6c(%rbp)
ffffffff800055a1:	48 8b 7d b0          	mov    -0x50(%rbp),%rdi
ffffffff800055a5:	e8 b6 c2 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff800055aa:	83 7d 94 00          	cmpl   $0x0,-0x6c(%rbp)
ffffffff800055ae:	75 4a                	jne    ffffffff800055fa <sys_vmo_map+0x31a>
ffffffff800055b0:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff800055b4:	48 8d 75 98          	lea    -0x68(%rbp),%rsi
ffffffff800055b8:	ba 08 00 00 00       	mov    $0x8,%edx
ffffffff800055bd:	e8 1e 01 00 00       	call   ffffffff800056e0 <copy_to_user>
ffffffff800055c2:	a8 01                	test   $0x1,%al
ffffffff800055c4:	75 2a                	jne    ffffffff800055f0 <sys_vmo_map+0x310>
ffffffff800055c6:	48 bf 20 b4 00 80 ff 	movabs $0xffffffff8000b420,%rdi
ffffffff800055cd:	ff ff ff 
ffffffff800055d0:	e8 9b ba ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800055d5:	48 8b 7d a0          	mov    -0x60(%rbp),%rdi
ffffffff800055d9:	48 8b 75 98          	mov    -0x68(%rbp),%rsi
ffffffff800055dd:	48 8b 55 e0          	mov    -0x20(%rbp),%rdx
ffffffff800055e1:	e8 ca 35 00 00       	call   ffffffff80008bb0 <vmm_unmap>
ffffffff800055e6:	48 c7 45 f8 f2 ff ff 	movq   $0xfffffffffffffff2,-0x8(%rbp)
ffffffff800055ed:	ff 
ffffffff800055ee:	eb 39                	jmp    ffffffff80005629 <sys_vmo_map+0x349>
ffffffff800055f0:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800055f7:	00 
ffffffff800055f8:	eb 2f                	jmp    ffffffff80005629 <sys_vmo_map+0x349>
ffffffff800055fa:	48 bf 7a b9 00 80 ff 	movabs $0xffffffff8000b97a,%rdi
ffffffff80005601:	ff ff ff 
ffffffff80005604:	e8 67 ba ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005609:	48 63 7d 94          	movslq -0x6c(%rbp),%rdi
ffffffff8000560d:	e8 8e b9 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80005612:	48 bf eb b9 00 80 ff 	movabs $0xffffffff8000b9eb,%rdi
ffffffff80005619:	ff ff ff 
ffffffff8000561c:	e8 4f ba ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80005621:	48 c7 45 f8 ff ff ff 	movq   $0xffffffffffffffff,-0x8(%rbp)
ffffffff80005628:	ff 
ffffffff80005629:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000562d:	48 83 c4 70          	add    $0x70,%rsp
ffffffff80005631:	5d                   	pop    %rbp
ffffffff80005632:	c3                   	ret
ffffffff80005633:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000563a:	84 00 00 00 00 00 

ffffffff80005640 <sys_vmm_unmap>:
ffffffff80005640:	55                   	push   %rbp
ffffffff80005641:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005644:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80005648:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000564c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80005650:	e8 ab f0 ff ff       	call   ffffffff80004700 <thread_get_current>
ffffffff80005655:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80005659:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff8000565e:	74 0b                	je     ffffffff8000566b <sys_vmm_unmap+0x2b>
ffffffff80005660:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80005664:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff80005669:	75 0a                	jne    ffffffff80005675 <sys_vmm_unmap+0x35>
ffffffff8000566b:	48 c7 45 f8 f6 ff ff 	movq   $0xfffffffffffffff6,-0x8(%rbp)
ffffffff80005672:	ff 
ffffffff80005673:	eb 59                	jmp    ffffffff800056ce <sys_vmm_unmap+0x8e>
ffffffff80005675:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff8000567a:	75 0a                	jne    ffffffff80005686 <sys_vmm_unmap+0x46>
ffffffff8000567c:	48 c7 45 f8 ff ff ff 	movq   $0xffffffffffffffff,-0x8(%rbp)
ffffffff80005683:	ff 
ffffffff80005684:	eb 48                	jmp    ffffffff800056ce <sys_vmm_unmap+0x8e>
ffffffff80005686:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000568a:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff80005690:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
ffffffff80005696:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000569a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000569e:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff800056a2:	48 8b 78 20          	mov    0x20(%rax),%rdi
ffffffff800056a6:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff800056aa:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
ffffffff800056ae:	e8 fd 34 00 00       	call   ffffffff80008bb0 <vmm_unmap>
ffffffff800056b3:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff800056b6:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
ffffffff800056ba:	74 0a                	je     ffffffff800056c6 <sys_vmm_unmap+0x86>
ffffffff800056bc:	48 c7 45 f8 ff ff ff 	movq   $0xffffffffffffffff,-0x8(%rbp)
ffffffff800056c3:	ff 
ffffffff800056c4:	eb 08                	jmp    ffffffff800056ce <sys_vmm_unmap+0x8e>
ffffffff800056c6:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800056cd:	00 
ffffffff800056ce:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800056d2:	48 83 c4 30          	add    $0x30,%rsp
ffffffff800056d6:	5d                   	pop    %rbp
ffffffff800056d7:	c3                   	ret
ffffffff800056d8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800056df:	00 

ffffffff800056e0 <copy_to_user>:
ffffffff800056e0:	55                   	push   %rbp
ffffffff800056e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800056e4:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff800056e8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800056ec:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff800056f0:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff800056f4:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff800056f9:	75 06                	jne    ffffffff80005701 <copy_to_user+0x21>
ffffffff800056fb:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
ffffffff800056ff:	eb 7d                	jmp    ffffffff8000577e <copy_to_user+0x9e>
ffffffff80005701:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80005705:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff80005709:	e8 d2 f5 ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000570e:	83 f8 00             	cmp    $0x0,%eax
ffffffff80005711:	75 06                	jne    ffffffff80005719 <copy_to_user+0x39>
ffffffff80005713:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff80005717:	eb 65                	jmp    ffffffff8000577e <copy_to_user+0x9e>
ffffffff80005719:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
ffffffff80005720:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80005723:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80005727:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000572b:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff8000572f:	48 8d 15 1a 00 00 00 	lea    0x1a(%rip),%rdx        # ffffffff80005750 <copy_to_user+0x70>
ffffffff80005736:	65 48 89 14 25 28 10 	mov    %rdx,%gs:0x1028
ffffffff8000573d:	00 00 
ffffffff8000573f:	f3 a4                	rep movsb (%rsi),(%rdi)
ffffffff80005741:	65 48 c7 04 25 28 10 	movq   $0x0,%gs:0x1028
ffffffff80005748:	00 00 00 00 00 00 
ffffffff8000574e:	eb 0f                	jmp    ffffffff8000575f <copy_to_user+0x7f>
ffffffff80005750:	89 c0                	mov    %eax,%eax
ffffffff80005752:	65 48 c7 04 25 28 10 	movq   $0x0,%gs:0x1028
ffffffff80005759:	00 00 00 00 00 00 
ffffffff8000575f:	48 89 55 d0          	mov    %rdx,-0x30(%rbp)
ffffffff80005763:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff80005766:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000576a:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff8000576e:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
ffffffff80005772:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
ffffffff80005776:	0f 94 c0             	sete   %al
ffffffff80005779:	24 01                	and    $0x1,%al
ffffffff8000577b:	88 45 ff             	mov    %al,-0x1(%rbp)
ffffffff8000577e:	8a 45 ff             	mov    -0x1(%rbp),%al
ffffffff80005781:	24 01                	and    $0x1,%al
ffffffff80005783:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80005787:	5d                   	pop    %rbp
ffffffff80005788:	c3                   	ret
ffffffff80005789:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80005790 <spinlock_acquire>:
ffffffff80005790:	55                   	push   %rbp
ffffffff80005791:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005794:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80005798:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000579c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800057a0:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff800057a5:	e8 56 00 00 00       	call   ffffffff80005800 <atomic_fetch_add_u32>
ffffffff800057aa:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff800057ad:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800057b1:	48 83 c7 04          	add    $0x4,%rdi
ffffffff800057b5:	e8 76 00 00 00       	call   ffffffff80005830 <atomic_load_u32>
ffffffff800057ba:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff800057bd:	74 07                	je     ffffffff800057c6 <spinlock_acquire+0x36>
ffffffff800057bf:	e8 8c 00 00 00       	call   ffffffff80005850 <cpu_relax>
ffffffff800057c4:	eb e7                	jmp    ffffffff800057ad <spinlock_acquire+0x1d>
ffffffff800057c6:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800057ca:	5d                   	pop    %rbp
ffffffff800057cb:	c3                   	ret
ffffffff800057cc:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff800057d0 <spinlock_release>:
ffffffff800057d0:	55                   	push   %rbp
ffffffff800057d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800057d4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800057d8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800057dc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800057e0:	48 83 c7 04          	add    $0x4,%rdi
ffffffff800057e4:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff800057e9:	e8 12 00 00 00       	call   ffffffff80005800 <atomic_fetch_add_u32>
ffffffff800057ee:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800057f2:	5d                   	pop    %rbp
ffffffff800057f3:	c3                   	ret
ffffffff800057f4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800057fb:	00 00 00 00 00 

ffffffff80005800 <atomic_fetch_add_u32>:
ffffffff80005800:	55                   	push   %rbp
ffffffff80005801:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005804:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80005808:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000580c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000580f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80005813:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80005816:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80005819:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff8000581c:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80005820:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80005823:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80005826:	48 83 c4 18          	add    $0x18,%rsp
ffffffff8000582a:	5d                   	pop    %rbp
ffffffff8000582b:	c3                   	ret
ffffffff8000582c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80005830 <atomic_load_u32>:
ffffffff80005830:	55                   	push   %rbp
ffffffff80005831:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005834:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80005838:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000583c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005840:	8b 00                	mov    (%rax),%eax
ffffffff80005842:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80005845:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80005848:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000584c:	5d                   	pop    %rbp
ffffffff8000584d:	c3                   	ret
ffffffff8000584e:	66 90                	xchg   %ax,%ax

ffffffff80005850 <cpu_relax>:
ffffffff80005850:	55                   	push   %rbp
ffffffff80005851:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005854:	f3 90                	pause
ffffffff80005856:	5d                   	pop    %rbp
ffffffff80005857:	c3                   	ret
ffffffff80005858:	cc                   	int3
ffffffff80005859:	cc                   	int3
ffffffff8000585a:	cc                   	int3
ffffffff8000585b:	cc                   	int3
ffffffff8000585c:	cc                   	int3
ffffffff8000585d:	cc                   	int3
ffffffff8000585e:	cc                   	int3
ffffffff8000585f:	cc                   	int3

ffffffff80005860 <pmm_init>:
ffffffff80005860:	55                   	push   %rbp
ffffffff80005861:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005864:	48 81 ec 90 00 00 00 	sub    $0x90,%rsp
ffffffff8000586b:	48 8b 05 46 78 00 00 	mov    0x7846(%rip),%rax        # ffffffff8000d0b8 <memmap_request+0x28>
ffffffff80005872:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80005876:	75 0e                	jne    ffffffff80005886 <pmm_init+0x26>
ffffffff80005878:	48 c7 c7 89 c0 00 80 	mov    $0xffffffff8000c089,%rdi
ffffffff8000587f:	e8 ac ab ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80005884:	fa                   	cli
ffffffff80005885:	f4                   	hlt
ffffffff80005886:	48 8b 05 2b 78 00 00 	mov    0x782b(%rip),%rax        # ffffffff8000d0b8 <memmap_request+0x28>
ffffffff8000588d:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80005891:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80005895:	48 8b 05 1c 78 00 00 	mov    0x781c(%rip),%rax        # ffffffff8000d0b8 <memmap_request+0x28>
ffffffff8000589c:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff800058a0:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800058a4:	48 c7 45 e8 00 00 00 	movq   $0x0,-0x18(%rbp)
ffffffff800058ab:	00 
ffffffff800058ac:	48 c7 45 e0 00 00 00 	movq   $0x0,-0x20(%rbp)
ffffffff800058b3:	00 
ffffffff800058b4:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800058b8:	48 3b 45 f0          	cmp    -0x10(%rbp),%rax
ffffffff800058bc:	73 45                	jae    ffffffff80005903 <pmm_init+0xa3>
ffffffff800058be:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800058c2:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff800058c6:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800058ca:	48 8b 00             	mov    (%rax),%rax
ffffffff800058cd:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff800058d1:	48 8b 55 e0          	mov    -0x20(%rbp),%rdx
ffffffff800058d5:	48 8b 0c d1          	mov    (%rcx,%rdx,8),%rcx
ffffffff800058d9:	48 03 41 08          	add    0x8(%rcx),%rax
ffffffff800058dd:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800058e1:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800058e5:	48 3b 45 e8          	cmp    -0x18(%rbp),%rax
ffffffff800058e9:	76 08                	jbe    ffffffff800058f3 <pmm_init+0x93>
ffffffff800058eb:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800058ef:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800058f3:	eb 00                	jmp    ffffffff800058f5 <pmm_init+0x95>
ffffffff800058f5:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800058f9:	48 83 c0 01          	add    $0x1,%rax
ffffffff800058fd:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80005901:	eb b1                	jmp    ffffffff800058b4 <pmm_init+0x54>
ffffffff80005903:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80005907:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff8000590b:	48 89 05 46 0d 33 00 	mov    %rax,0x330d46(%rip)        # ffffffff80336658 <pmm_max_frames>
ffffffff80005912:	48 8b 05 3f 0d 33 00 	mov    0x330d3f(%rip),%rax        # ffffffff80336658 <pmm_max_frames>
ffffffff80005919:	48 83 c0 07          	add    $0x7,%rax
ffffffff8000591d:	48 c1 e8 03          	shr    $0x3,%rax
ffffffff80005921:	48 89 05 38 0d 33 00 	mov    %rax,0x330d38(%rip)        # ffffffff80336660 <pmm_bitmap_size_bytes>
ffffffff80005928:	48 8b 05 31 0d 33 00 	mov    0x330d31(%rip),%rax        # ffffffff80336660 <pmm_bitmap_size_bytes>
ffffffff8000592f:	48 83 c0 07          	add    $0x7,%rax
ffffffff80005933:	48 83 e0 f8          	and    $0xfffffffffffffff8,%rax
ffffffff80005937:	48 89 05 22 0d 33 00 	mov    %rax,0x330d22(%rip)        # ffffffff80336660 <pmm_bitmap_size_bytes>
ffffffff8000593e:	48 8b 05 1b 0d 33 00 	mov    0x330d1b(%rip),%rax        # ffffffff80336660 <pmm_bitmap_size_bytes>
ffffffff80005945:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff8000594b:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff8000594f:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80005953:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff80005957:	e8 44 ab ff ff       	call   ffffffff800004a0 <early_alloc_pages>
ffffffff8000595c:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80005960:	48 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%rax
ffffffff80005967:	48 39 45 c8          	cmp    %rax,-0x38(%rbp)
ffffffff8000596b:	74 07                	je     ffffffff80005974 <pmm_init+0x114>
ffffffff8000596d:	48 83 7d c8 00       	cmpq   $0x0,-0x38(%rbp)
ffffffff80005972:	75 0e                	jne    ffffffff80005982 <pmm_init+0x122>
ffffffff80005974:	48 c7 c7 37 bd 00 80 	mov    $0xffffffff8000bd37,%rdi
ffffffff8000597b:	e8 b0 aa ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80005980:	fa                   	cli
ffffffff80005981:	f4                   	hlt
ffffffff80005982:	48 8b 05 17 88 00 00 	mov    0x8817(%rip),%rax        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80005989:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff8000598d:	48 01 c8             	add    %rcx,%rax
ffffffff80005990:	48 89 05 d1 0c 33 00 	mov    %rax,0x330cd1(%rip)        # ffffffff80336668 <pmm_bitmap>
ffffffff80005997:	48 c7 45 c0 00 00 00 	movq   $0x0,-0x40(%rbp)
ffffffff8000599e:	00 
ffffffff8000599f:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800059a3:	48 8b 0d b6 0c 33 00 	mov    0x330cb6(%rip),%rcx        # ffffffff80336660 <pmm_bitmap_size_bytes>
ffffffff800059aa:	48 c1 e9 03          	shr    $0x3,%rcx
ffffffff800059ae:	48 39 c8             	cmp    %rcx,%rax
ffffffff800059b1:	73 21                	jae    ffffffff800059d4 <pmm_init+0x174>
ffffffff800059b3:	48 8b 05 ae 0c 33 00 	mov    0x330cae(%rip),%rax        # ffffffff80336668 <pmm_bitmap>
ffffffff800059ba:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
ffffffff800059be:	48 c7 04 c8 ff ff ff 	movq   $0xffffffffffffffff,(%rax,%rcx,8)
ffffffff800059c5:	ff 
ffffffff800059c6:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800059ca:	48 83 c0 01          	add    $0x1,%rax
ffffffff800059ce:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff800059d2:	eb cb                	jmp    ffffffff8000599f <pmm_init+0x13f>
ffffffff800059d4:	e8 a7 ac ff ff       	call   ffffffff80000680 <early_mem_get_alloc_next>
ffffffff800059d9:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff800059dd:	48 c7 05 68 0c 33 00 	movq   $0x0,0x330c68(%rip)        # ffffffff80336650 <pmm_free_frames>
ffffffff800059e4:	00 00 00 00 
ffffffff800059e8:	48 c7 45 b0 00 00 00 	movq   $0x0,-0x50(%rbp)
ffffffff800059ef:	00 
ffffffff800059f0:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff800059f4:	48 3b 45 f0          	cmp    -0x10(%rbp),%rax
ffffffff800059f8:	0f 83 2d 01 00 00    	jae    ffffffff80005b2b <pmm_init+0x2cb>
ffffffff800059fe:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005a02:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff80005a06:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80005a0a:	48 83 78 10 00       	cmpq   $0x0,0x10(%rax)
ffffffff80005a0f:	0f 85 03 01 00 00    	jne    ffffffff80005b18 <pmm_init+0x2b8>
ffffffff80005a15:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005a19:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff80005a1d:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80005a21:	48 8b 00             	mov    (%rax),%rax
ffffffff80005a24:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff80005a28:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005a2c:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff80005a30:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80005a34:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff80005a38:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff80005a3c:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80005a40:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff80005a46:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
ffffffff80005a4c:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff80005a50:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80005a54:	48 3b 45 a8          	cmp    -0x58(%rbp),%rax
ffffffff80005a58:	76 2a                	jbe    ffffffff80005a84 <pmm_init+0x224>
ffffffff80005a5a:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80005a5e:	48 2b 45 a8          	sub    -0x58(%rbp),%rax
ffffffff80005a62:	48 89 45 90          	mov    %rax,-0x70(%rbp)
ffffffff80005a66:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80005a6a:	48 3b 45 90          	cmp    -0x70(%rbp),%rax
ffffffff80005a6e:	73 05                	jae    ffffffff80005a75 <pmm_init+0x215>
ffffffff80005a70:	e9 a5 00 00 00       	jmp    ffffffff80005b1a <pmm_init+0x2ba>
ffffffff80005a75:	48 8b 4d 90          	mov    -0x70(%rbp),%rcx
ffffffff80005a79:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80005a7d:	48 29 c8             	sub    %rcx,%rax
ffffffff80005a80:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff80005a84:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80005a88:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
ffffffff80005a8e:	48 89 45 88          	mov    %rax,-0x78(%rbp)
ffffffff80005a92:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80005a96:	48 03 45 88          	add    -0x78(%rbp),%rax
ffffffff80005a9a:	48 89 45 80          	mov    %rax,-0x80(%rbp)
ffffffff80005a9e:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80005aa2:	48 89 85 78 ff ff ff 	mov    %rax,-0x88(%rbp)
ffffffff80005aa9:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80005ab0:	48 3b 45 80          	cmp    -0x80(%rbp),%rax
ffffffff80005ab4:	73 60                	jae    ffffffff80005b16 <pmm_init+0x2b6>
ffffffff80005ab6:	48 83 bd 78 ff ff ff 	cmpq   $0x0,-0x88(%rbp)
ffffffff80005abd:	00 
ffffffff80005abe:	75 02                	jne    ffffffff80005ac2 <pmm_init+0x262>
ffffffff80005ac0:	eb 3e                	jmp    ffffffff80005b00 <pmm_init+0x2a0>
ffffffff80005ac2:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80005ac9:	48 3b 45 b8          	cmp    -0x48(%rbp),%rax
ffffffff80005acd:	73 02                	jae    ffffffff80005ad1 <pmm_init+0x271>
ffffffff80005acf:	eb 2f                	jmp    ffffffff80005b00 <pmm_init+0x2a0>
ffffffff80005ad1:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80005ad8:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff80005adc:	48 89 85 70 ff ff ff 	mov    %rax,-0x90(%rbp)
ffffffff80005ae3:	48 8b bd 70 ff ff ff 	mov    -0x90(%rbp),%rdi
ffffffff80005aea:	e8 51 00 00 00       	call   ffffffff80005b40 <bitmap_clear>
ffffffff80005aef:	48 8b 05 5a 0b 33 00 	mov    0x330b5a(%rip),%rax        # ffffffff80336650 <pmm_free_frames>
ffffffff80005af6:	48 ff c0             	inc    %rax
ffffffff80005af9:	48 89 05 50 0b 33 00 	mov    %rax,0x330b50(%rip)        # ffffffff80336650 <pmm_free_frames>
ffffffff80005b00:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80005b07:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff80005b0d:	48 89 85 78 ff ff ff 	mov    %rax,-0x88(%rbp)
ffffffff80005b14:	eb 93                	jmp    ffffffff80005aa9 <pmm_init+0x249>
ffffffff80005b16:	eb 00                	jmp    ffffffff80005b18 <pmm_init+0x2b8>
ffffffff80005b18:	eb 00                	jmp    ffffffff80005b1a <pmm_init+0x2ba>
ffffffff80005b1a:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff80005b1e:	48 83 c0 01          	add    $0x1,%rax
ffffffff80005b22:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80005b26:	e9 c5 fe ff ff       	jmp    ffffffff800059f0 <pmm_init+0x190>
ffffffff80005b2b:	48 c7 c7 0a bc 00 80 	mov    $0xffffffff8000bc0a,%rdi
ffffffff80005b32:	e8 f9 a8 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80005b37:	48 81 c4 90 00 00 00 	add    $0x90,%rsp
ffffffff80005b3e:	5d                   	pop    %rbp
ffffffff80005b3f:	c3                   	ret

ffffffff80005b40 <bitmap_clear>:
ffffffff80005b40:	55                   	push   %rbp
ffffffff80005b41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005b44:	50                   	push   %rax
ffffffff80005b45:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80005b49:	8a 4d f8             	mov    -0x8(%rbp),%cl
ffffffff80005b4c:	48 c7 c2 fe ff ff ff 	mov    $0xfffffffffffffffe,%rdx
ffffffff80005b53:	48 d3 c2             	rol    %cl,%rdx
ffffffff80005b56:	48 8b 05 0b 0b 33 00 	mov    0x330b0b(%rip),%rax        # ffffffff80336668 <pmm_bitmap>
ffffffff80005b5d:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80005b61:	48 c1 e9 06          	shr    $0x6,%rcx
ffffffff80005b65:	48 23 14 c8          	and    (%rax,%rcx,8),%rdx
ffffffff80005b69:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff80005b6d:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80005b71:	5d                   	pop    %rbp
ffffffff80005b72:	c3                   	ret
ffffffff80005b73:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80005b7a:	84 00 00 00 00 00 

ffffffff80005b80 <pmm_alloc>:
ffffffff80005b80:	55                   	push   %rbp
ffffffff80005b81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005b84:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff80005b88:	e8 53 02 00 00       	call   ffffffff80005de0 <spinlock_irq_save>
ffffffff80005b8d:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80005b91:	48 c7 c7 70 66 33 80 	mov    $0xffffffff80336670,%rdi
ffffffff80005b98:	e8 63 02 00 00       	call   ffffffff80005e00 <spinlock_acquire>
ffffffff80005b9d:	48 c7 45 e8 ff ff ff 	movq   $0xffffffffffffffff,-0x18(%rbp)
ffffffff80005ba4:	ff 
ffffffff80005ba5:	48 8b 05 cc 0a 33 00 	mov    0x330acc(%rip),%rax        # ffffffff80336678 <pmm_last_scanned>
ffffffff80005bac:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80005bb0:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80005bb4:	48 8b 0d 9d 0a 33 00 	mov    0x330a9d(%rip),%rcx        # ffffffff80336658 <pmm_max_frames>
ffffffff80005bbb:	48 39 c8             	cmp    %rcx,%rax
ffffffff80005bbe:	73 50                	jae    ffffffff80005c10 <pmm_alloc+0x90>
ffffffff80005bc0:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80005bc4:	e8 77 02 00 00       	call   ffffffff80005e40 <bitmap_test>
ffffffff80005bc9:	83 f8 00             	cmp    $0x0,%eax
ffffffff80005bcc:	75 32                	jne    ffffffff80005c00 <pmm_alloc+0x80>
ffffffff80005bce:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80005bd2:	e8 b9 02 00 00       	call   ffffffff80005e90 <bitmap_set>
ffffffff80005bd7:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80005bdb:	48 ff c0             	inc    %rax
ffffffff80005bde:	48 89 05 93 0a 33 00 	mov    %rax,0x330a93(%rip)        # ffffffff80336678 <pmm_last_scanned>
ffffffff80005be5:	48 8b 05 64 0a 33 00 	mov    0x330a64(%rip),%rax        # ffffffff80336650 <pmm_free_frames>
ffffffff80005bec:	48 ff c8             	dec    %rax
ffffffff80005bef:	48 89 05 5a 0a 33 00 	mov    %rax,0x330a5a(%rip)        # ffffffff80336650 <pmm_free_frames>
ffffffff80005bf6:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80005bfa:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80005bfe:	eb 10                	jmp    ffffffff80005c10 <pmm_alloc+0x90>
ffffffff80005c00:	eb 00                	jmp    ffffffff80005c02 <pmm_alloc+0x82>
ffffffff80005c02:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80005c06:	48 83 c0 01          	add    $0x1,%rax
ffffffff80005c0a:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80005c0e:	eb a0                	jmp    ffffffff80005bb0 <pmm_alloc+0x30>
ffffffff80005c10:	48 83 7d e8 ff       	cmpq   $0xffffffffffffffff,-0x18(%rbp)
ffffffff80005c15:	75 6a                	jne    ffffffff80005c81 <pmm_alloc+0x101>
ffffffff80005c17:	48 c7 45 d8 00 00 00 	movq   $0x0,-0x28(%rbp)
ffffffff80005c1e:	00 
ffffffff80005c1f:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80005c23:	48 8b 0d 4e 0a 33 00 	mov    0x330a4e(%rip),%rcx        # ffffffff80336678 <pmm_last_scanned>
ffffffff80005c2a:	48 39 c8             	cmp    %rcx,%rax
ffffffff80005c2d:	73 50                	jae    ffffffff80005c7f <pmm_alloc+0xff>
ffffffff80005c2f:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80005c33:	e8 08 02 00 00       	call   ffffffff80005e40 <bitmap_test>
ffffffff80005c38:	83 f8 00             	cmp    $0x0,%eax
ffffffff80005c3b:	75 32                	jne    ffffffff80005c6f <pmm_alloc+0xef>
ffffffff80005c3d:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80005c41:	e8 4a 02 00 00       	call   ffffffff80005e90 <bitmap_set>
ffffffff80005c46:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80005c4a:	48 ff c0             	inc    %rax
ffffffff80005c4d:	48 89 05 24 0a 33 00 	mov    %rax,0x330a24(%rip)        # ffffffff80336678 <pmm_last_scanned>
ffffffff80005c54:	48 8b 05 f5 09 33 00 	mov    0x3309f5(%rip),%rax        # ffffffff80336650 <pmm_free_frames>
ffffffff80005c5b:	48 ff c8             	dec    %rax
ffffffff80005c5e:	48 89 05 eb 09 33 00 	mov    %rax,0x3309eb(%rip)        # ffffffff80336650 <pmm_free_frames>
ffffffff80005c65:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80005c69:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80005c6d:	eb 10                	jmp    ffffffff80005c7f <pmm_alloc+0xff>
ffffffff80005c6f:	eb 00                	jmp    ffffffff80005c71 <pmm_alloc+0xf1>
ffffffff80005c71:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80005c75:	48 83 c0 01          	add    $0x1,%rax
ffffffff80005c79:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80005c7d:	eb a0                	jmp    ffffffff80005c1f <pmm_alloc+0x9f>
ffffffff80005c7f:	eb 00                	jmp    ffffffff80005c81 <pmm_alloc+0x101>
ffffffff80005c81:	48 83 7d e8 ff       	cmpq   $0xffffffffffffffff,-0x18(%rbp)
ffffffff80005c86:	0f 85 e3 00 00 00    	jne    ffffffff80005d6f <pmm_alloc+0x1ef>
ffffffff80005c8c:	48 c7 c7 70 66 33 80 	mov    $0xffffffff80336670,%rdi
ffffffff80005c93:	e8 38 02 00 00       	call   ffffffff80005ed0 <spinlock_release>
ffffffff80005c98:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80005c9c:	e8 5f 02 00 00       	call   ffffffff80005f00 <spinlock_irq_restore>
ffffffff80005ca1:	e8 ea 0c 00 00       	call   ffffffff80006990 <slab_reclaim>
ffffffff80005ca6:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80005caa:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff80005caf:	76 0e                	jbe    ffffffff80005cbf <pmm_alloc+0x13f>
ffffffff80005cb1:	e8 ca fe ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80005cb6:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80005cba:	e9 12 01 00 00       	jmp    ffffffff80005dd1 <pmm_alloc+0x251>
ffffffff80005cbf:	e8 5c ce ff ff       	call   ffffffff80002b20 <process_oom_kill_largest>
ffffffff80005cc4:	e8 17 01 00 00       	call   ffffffff80005de0 <spinlock_irq_save>
ffffffff80005cc9:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80005ccd:	48 c7 c7 70 66 33 80 	mov    $0xffffffff80336670,%rdi
ffffffff80005cd4:	e8 27 01 00 00       	call   ffffffff80005e00 <spinlock_acquire>
ffffffff80005cd9:	48 c7 45 c8 00 00 00 	movq   $0x0,-0x38(%rbp)
ffffffff80005ce0:	00 
ffffffff80005ce1:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80005ce5:	48 8b 0d 6c 09 33 00 	mov    0x33096c(%rip),%rcx        # ffffffff80336658 <pmm_max_frames>
ffffffff80005cec:	48 39 c8             	cmp    %rcx,%rax
ffffffff80005cef:	73 50                	jae    ffffffff80005d41 <pmm_alloc+0x1c1>
ffffffff80005cf1:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff80005cf5:	e8 46 01 00 00       	call   ffffffff80005e40 <bitmap_test>
ffffffff80005cfa:	83 f8 00             	cmp    $0x0,%eax
ffffffff80005cfd:	75 32                	jne    ffffffff80005d31 <pmm_alloc+0x1b1>
ffffffff80005cff:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff80005d03:	e8 88 01 00 00       	call   ffffffff80005e90 <bitmap_set>
ffffffff80005d08:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80005d0c:	48 ff c0             	inc    %rax
ffffffff80005d0f:	48 89 05 62 09 33 00 	mov    %rax,0x330962(%rip)        # ffffffff80336678 <pmm_last_scanned>
ffffffff80005d16:	48 8b 05 33 09 33 00 	mov    0x330933(%rip),%rax        # ffffffff80336650 <pmm_free_frames>
ffffffff80005d1d:	48 ff c8             	dec    %rax
ffffffff80005d20:	48 89 05 29 09 33 00 	mov    %rax,0x330929(%rip)        # ffffffff80336650 <pmm_free_frames>
ffffffff80005d27:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80005d2b:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80005d2f:	eb 10                	jmp    ffffffff80005d41 <pmm_alloc+0x1c1>
ffffffff80005d31:	eb 00                	jmp    ffffffff80005d33 <pmm_alloc+0x1b3>
ffffffff80005d33:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80005d37:	48 83 c0 01          	add    $0x1,%rax
ffffffff80005d3b:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80005d3f:	eb a0                	jmp    ffffffff80005ce1 <pmm_alloc+0x161>
ffffffff80005d41:	48 c7 c7 70 66 33 80 	mov    $0xffffffff80336670,%rdi
ffffffff80005d48:	e8 83 01 00 00       	call   ffffffff80005ed0 <spinlock_release>
ffffffff80005d4d:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80005d51:	e8 aa 01 00 00       	call   ffffffff80005f00 <spinlock_irq_restore>
ffffffff80005d56:	48 83 7d e8 ff       	cmpq   $0xffffffffffffffff,-0x18(%rbp)
ffffffff80005d5b:	75 10                	jne    ffffffff80005d6d <pmm_alloc+0x1ed>
ffffffff80005d5d:	48 c7 c7 21 b7 00 80 	mov    $0xffffffff8000b721,%rdi
ffffffff80005d64:	e8 c7 a6 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80005d69:	fa                   	cli
ffffffff80005d6a:	f4                   	hlt
ffffffff80005d6b:	eb fc                	jmp    ffffffff80005d69 <pmm_alloc+0x1e9>
ffffffff80005d6d:	eb 15                	jmp    ffffffff80005d84 <pmm_alloc+0x204>
ffffffff80005d6f:	48 c7 c7 70 66 33 80 	mov    $0xffffffff80336670,%rdi
ffffffff80005d76:	e8 55 01 00 00       	call   ffffffff80005ed0 <spinlock_release>
ffffffff80005d7b:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80005d7f:	e8 7c 01 00 00       	call   ffffffff80005f00 <spinlock_irq_restore>
ffffffff80005d84:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80005d88:	48 c1 e0 0c          	shl    $0xc,%rax
ffffffff80005d8c:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80005d90:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80005d94:	48 8b 0d 05 84 00 00 	mov    0x8405(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80005d9b:	48 01 c8             	add    %rcx,%rax
ffffffff80005d9e:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80005da2:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%rbp)
ffffffff80005da9:	81 7d b4 00 10 00 00 	cmpl   $0x1000,-0x4c(%rbp)
ffffffff80005db0:	7d 17                	jge    ffffffff80005dc9 <pmm_alloc+0x249>
ffffffff80005db2:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80005db6:	48 63 4d b4          	movslq -0x4c(%rbp),%rcx
ffffffff80005dba:	c6 04 08 00          	movb   $0x0,(%rax,%rcx,1)
ffffffff80005dbe:	8b 45 b4             	mov    -0x4c(%rbp),%eax
ffffffff80005dc1:	83 c0 01             	add    $0x1,%eax
ffffffff80005dc4:	89 45 b4             	mov    %eax,-0x4c(%rbp)
ffffffff80005dc7:	eb e0                	jmp    ffffffff80005da9 <pmm_alloc+0x229>
ffffffff80005dc9:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80005dcd:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80005dd1:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005dd5:	48 83 c4 50          	add    $0x50,%rsp
ffffffff80005dd9:	5d                   	pop    %rbp
ffffffff80005dda:	c3                   	ret
ffffffff80005ddb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

ffffffff80005de0 <spinlock_irq_save>:
ffffffff80005de0:	55                   	push   %rbp
ffffffff80005de1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005de4:	50                   	push   %rax
ffffffff80005de5:	9c                   	pushf
ffffffff80005de6:	58                   	pop    %rax
ffffffff80005de7:	fa                   	cli
ffffffff80005de8:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80005dec:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005df0:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80005df4:	5d                   	pop    %rbp
ffffffff80005df5:	c3                   	ret
ffffffff80005df6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80005dfd:	00 00 00 

ffffffff80005e00 <spinlock_acquire>:
ffffffff80005e00:	55                   	push   %rbp
ffffffff80005e01:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005e04:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80005e08:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80005e0c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80005e10:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80005e15:	e8 16 02 00 00       	call   ffffffff80006030 <atomic_fetch_add_u32>
ffffffff80005e1a:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80005e1d:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80005e21:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80005e25:	e8 36 02 00 00       	call   ffffffff80006060 <atomic_load_u32>
ffffffff80005e2a:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff80005e2d:	74 07                	je     ffffffff80005e36 <spinlock_acquire+0x36>
ffffffff80005e2f:	e8 4c 02 00 00       	call   ffffffff80006080 <cpu_relax>
ffffffff80005e34:	eb e7                	jmp    ffffffff80005e1d <spinlock_acquire+0x1d>
ffffffff80005e36:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80005e3a:	5d                   	pop    %rbp
ffffffff80005e3b:	c3                   	ret
ffffffff80005e3c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80005e40 <bitmap_test>:
ffffffff80005e40:	55                   	push   %rbp
ffffffff80005e41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005e44:	50                   	push   %rax
ffffffff80005e45:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80005e49:	48 8b 05 18 08 33 00 	mov    0x330818(%rip),%rax        # ffffffff80336668 <pmm_bitmap>
ffffffff80005e50:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80005e54:	48 c1 e9 06          	shr    $0x6,%rcx
ffffffff80005e58:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80005e5c:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80005e60:	48 83 e1 3f          	and    $0x3f,%rcx
ffffffff80005e64:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff80005e69:	48 d3 e2             	shl    %cl,%rdx
ffffffff80005e6c:	48 89 d1             	mov    %rdx,%rcx
ffffffff80005e6f:	48 21 c8             	and    %rcx,%rax
ffffffff80005e72:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80005e76:	0f 95 c0             	setne  %al
ffffffff80005e79:	24 01                	and    $0x1,%al
ffffffff80005e7b:	0f b6 c0             	movzbl %al,%eax
ffffffff80005e7e:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80005e82:	5d                   	pop    %rbp
ffffffff80005e83:	c3                   	ret
ffffffff80005e84:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80005e8b:	00 00 00 00 00 

ffffffff80005e90 <bitmap_set>:
ffffffff80005e90:	55                   	push   %rbp
ffffffff80005e91:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005e94:	50                   	push   %rax
ffffffff80005e95:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80005e99:	8a 4d f8             	mov    -0x8(%rbp),%cl
ffffffff80005e9c:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff80005ea1:	48 d3 e2             	shl    %cl,%rdx
ffffffff80005ea4:	48 8b 05 bd 07 33 00 	mov    0x3307bd(%rip),%rax        # ffffffff80336668 <pmm_bitmap>
ffffffff80005eab:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80005eaf:	48 c1 e9 06          	shr    $0x6,%rcx
ffffffff80005eb3:	48 0b 14 c8          	or     (%rax,%rcx,8),%rdx
ffffffff80005eb7:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff80005ebb:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80005ebf:	5d                   	pop    %rbp
ffffffff80005ec0:	c3                   	ret
ffffffff80005ec1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80005ec8:	0f 1f 84 00 00 00 00 
ffffffff80005ecf:	00 

ffffffff80005ed0 <spinlock_release>:
ffffffff80005ed0:	55                   	push   %rbp
ffffffff80005ed1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005ed4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80005ed8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80005edc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80005ee0:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80005ee4:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80005ee9:	e8 42 01 00 00       	call   ffffffff80006030 <atomic_fetch_add_u32>
ffffffff80005eee:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80005ef2:	5d                   	pop    %rbp
ffffffff80005ef3:	c3                   	ret
ffffffff80005ef4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80005efb:	00 00 00 00 00 

ffffffff80005f00 <spinlock_irq_restore>:
ffffffff80005f00:	55                   	push   %rbp
ffffffff80005f01:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005f04:	50                   	push   %rax
ffffffff80005f05:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80005f09:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005f0d:	50                   	push   %rax
ffffffff80005f0e:	9d                   	popf
ffffffff80005f0f:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80005f13:	5d                   	pop    %rbp
ffffffff80005f14:	c3                   	ret
ffffffff80005f15:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80005f1c:	00 00 00 00 

ffffffff80005f20 <pmm_alloc_node>:
ffffffff80005f20:	55                   	push   %rbp
ffffffff80005f21:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005f24:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80005f28:	89 7d fc             	mov    %edi,-0x4(%rbp)
ffffffff80005f2b:	e8 50 fc ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80005f30:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80005f34:	5d                   	pop    %rbp
ffffffff80005f35:	c3                   	ret
ffffffff80005f36:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80005f3d:	00 00 00 

ffffffff80005f40 <pmm_free>:
ffffffff80005f40:	55                   	push   %rbp
ffffffff80005f41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80005f44:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80005f48:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80005f4c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80005f50:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80005f54:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80005f59:	75 05                	jne    ffffffff80005f60 <pmm_free+0x20>
ffffffff80005f5b:	e9 c8 00 00 00       	jmp    ffffffff80006028 <pmm_free+0xe8>
ffffffff80005f60:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80005f64:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80005f6a:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80005f6e:	74 11                	je     ffffffff80005f81 <pmm_free+0x41>
ffffffff80005f70:	48 c7 c7 d0 be 00 80 	mov    $0xffffffff8000bed0,%rdi
ffffffff80005f77:	e8 b4 a4 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80005f7c:	e9 a7 00 00 00       	jmp    ffffffff80006028 <pmm_free+0xe8>
ffffffff80005f81:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80005f85:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff80005f89:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80005f8d:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80005f91:	48 8b 0d c0 06 33 00 	mov    0x3306c0(%rip),%rcx        # ffffffff80336658 <pmm_max_frames>
ffffffff80005f98:	48 39 c8             	cmp    %rcx,%rax
ffffffff80005f9b:	72 0e                	jb     ffffffff80005fab <pmm_free+0x6b>
ffffffff80005f9d:	48 c7 c7 8e b6 00 80 	mov    $0xffffffff8000b68e,%rdi
ffffffff80005fa4:	e8 87 a4 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80005fa9:	eb 7d                	jmp    ffffffff80006028 <pmm_free+0xe8>
ffffffff80005fab:	e8 30 fe ff ff       	call   ffffffff80005de0 <spinlock_irq_save>
ffffffff80005fb0:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80005fb4:	48 c7 c7 70 66 33 80 	mov    $0xffffffff80336670,%rdi
ffffffff80005fbb:	e8 40 fe ff ff       	call   ffffffff80005e00 <spinlock_acquire>
ffffffff80005fc0:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80005fc4:	e8 77 fe ff ff       	call   ffffffff80005e40 <bitmap_test>
ffffffff80005fc9:	83 f8 00             	cmp    $0x0,%eax
ffffffff80005fcc:	75 0e                	jne    ffffffff80005fdc <pmm_free+0x9c>
ffffffff80005fce:	48 c7 c7 d3 b4 00 80 	mov    $0xffffffff8000b4d3,%rdi
ffffffff80005fd5:	e8 56 a4 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80005fda:	eb 37                	jmp    ffffffff80006013 <pmm_free+0xd3>
ffffffff80005fdc:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80005fe0:	e8 5b fb ff ff       	call   ffffffff80005b40 <bitmap_clear>
ffffffff80005fe5:	48 8b 05 64 06 33 00 	mov    0x330664(%rip),%rax        # ffffffff80336650 <pmm_free_frames>
ffffffff80005fec:	48 ff c0             	inc    %rax
ffffffff80005fef:	48 89 05 5a 06 33 00 	mov    %rax,0x33065a(%rip)        # ffffffff80336650 <pmm_free_frames>
ffffffff80005ff6:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80005ffa:	48 8b 0d 77 06 33 00 	mov    0x330677(%rip),%rcx        # ffffffff80336678 <pmm_last_scanned>
ffffffff80006001:	48 39 c8             	cmp    %rcx,%rax
ffffffff80006004:	73 0b                	jae    ffffffff80006011 <pmm_free+0xd1>
ffffffff80006006:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000600a:	48 89 05 67 06 33 00 	mov    %rax,0x330667(%rip)        # ffffffff80336678 <pmm_last_scanned>
ffffffff80006011:	eb 00                	jmp    ffffffff80006013 <pmm_free+0xd3>
ffffffff80006013:	48 c7 c7 70 66 33 80 	mov    $0xffffffff80336670,%rdi
ffffffff8000601a:	e8 b1 fe ff ff       	call   ffffffff80005ed0 <spinlock_release>
ffffffff8000601f:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80006023:	e8 d8 fe ff ff       	call   ffffffff80005f00 <spinlock_irq_restore>
ffffffff80006028:	48 83 c4 20          	add    $0x20,%rsp
ffffffff8000602c:	5d                   	pop    %rbp
ffffffff8000602d:	c3                   	ret
ffffffff8000602e:	66 90                	xchg   %ax,%ax

ffffffff80006030 <atomic_fetch_add_u32>:
ffffffff80006030:	55                   	push   %rbp
ffffffff80006031:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006034:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80006038:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000603c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000603f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80006043:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80006046:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80006049:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff8000604c:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80006050:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80006053:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80006056:	48 83 c4 18          	add    $0x18,%rsp
ffffffff8000605a:	5d                   	pop    %rbp
ffffffff8000605b:	c3                   	ret
ffffffff8000605c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80006060 <atomic_load_u32>:
ffffffff80006060:	55                   	push   %rbp
ffffffff80006061:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006064:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80006068:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000606c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006070:	8b 00                	mov    (%rax),%eax
ffffffff80006072:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80006075:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80006078:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000607c:	5d                   	pop    %rbp
ffffffff8000607d:	c3                   	ret
ffffffff8000607e:	66 90                	xchg   %ax,%ax

ffffffff80006080 <cpu_relax>:
ffffffff80006080:	55                   	push   %rbp
ffffffff80006081:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006084:	f3 90                	pause
ffffffff80006086:	5d                   	pop    %rbp
ffffffff80006087:	c3                   	ret
ffffffff80006088:	cc                   	int3
ffffffff80006089:	cc                   	int3
ffffffff8000608a:	cc                   	int3
ffffffff8000608b:	cc                   	int3
ffffffff8000608c:	cc                   	int3
ffffffff8000608d:	cc                   	int3
ffffffff8000608e:	cc                   	int3
ffffffff8000608f:	cc                   	int3

ffffffff80006090 <numa_init>:
ffffffff80006090:	55                   	push   %rbp
ffffffff80006091:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006094:	c7 05 e2 05 33 00 00 	movl   $0x0,0x3305e2(%rip)        # ffffffff80336680 <nodes>
ffffffff8000609b:	00 00 00 
ffffffff8000609e:	48 c7 05 df 05 33 00 	movq   $0x0,0x3305df(%rip)        # ffffffff80336688 <nodes+0x8>
ffffffff800060a5:	00 00 00 00 
ffffffff800060a9:	48 c7 05 dc 05 33 00 	movq   $0xffffffffffffffff,0x3305dc(%rip)        # ffffffff80336690 <nodes+0x10>
ffffffff800060b0:	ff ff ff ff 
ffffffff800060b4:	c7 05 da 05 33 00 00 	movl   $0x0,0x3305da(%rip)        # ffffffff80336698 <nodes+0x18>
ffffffff800060bb:	00 00 00 
ffffffff800060be:	c7 05 b8 07 33 00 01 	movl   $0x1,0x3307b8(%rip)        # ffffffff80336880 <active_nodes>
ffffffff800060c5:	00 00 00 
ffffffff800060c8:	48 c7 c7 1d bb 00 80 	mov    $0xffffffff8000bb1d,%rdi
ffffffff800060cf:	e8 5c a3 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800060d4:	5d                   	pop    %rbp
ffffffff800060d5:	c3                   	ret
ffffffff800060d6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff800060dd:	00 00 00 

ffffffff800060e0 <numa_get_node>:
ffffffff800060e0:	55                   	push   %rbp
ffffffff800060e1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800060e4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800060e8:	89 7d f4             	mov    %edi,-0xc(%rbp)
ffffffff800060eb:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800060ee:	8b 0d 8c 07 33 00    	mov    0x33078c(%rip),%ecx        # ffffffff80336880 <active_nodes>
ffffffff800060f4:	39 c8                	cmp    %ecx,%eax
ffffffff800060f6:	72 0a                	jb     ffffffff80006102 <numa_get_node+0x22>
ffffffff800060f8:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800060ff:	00 
ffffffff80006100:	eb 12                	jmp    ffffffff80006114 <numa_get_node+0x34>
ffffffff80006102:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80006105:	48 c1 e0 05          	shl    $0x5,%rax
ffffffff80006109:	48 8d 80 80 66 33 80 	lea    -0x7fcc9980(%rax),%rax
ffffffff80006110:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80006114:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006118:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000611c:	5d                   	pop    %rbp
ffffffff8000611d:	c3                   	ret
ffffffff8000611e:	cc                   	int3
ffffffff8000611f:	cc                   	int3

ffffffff80006120 <slab_init>:
ffffffff80006120:	55                   	push   %rbp
ffffffff80006121:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006124:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80006128:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff8000612f:	83 7d fc 08          	cmpl   $0x8,-0x4(%rbp)
ffffffff80006133:	7d 3a                	jge    ffffffff8000616f <slab_init+0x4f>
ffffffff80006135:	48 63 45 fc          	movslq -0x4(%rbp),%rax
ffffffff80006139:	48 69 c8 50 10 00 00 	imul   $0x1050,%rax,%rcx
ffffffff80006140:	48 8d b9 90 68 33 80 	lea    -0x7fcc9770(%rcx),%rdi
ffffffff80006147:	48 8d 04 85 70 c1 00 	lea    -0x7fff3e90(,%rax,4),%rax
ffffffff8000614e:	80 
ffffffff8000614f:	8b 00                	mov    (%rax),%eax
ffffffff80006151:	89 c2                	mov    %eax,%edx
ffffffff80006153:	48 c7 c6 14 b1 00 80 	mov    $0xffffffff8000b114,%rsi
ffffffff8000615a:	b9 08 00 00 00       	mov    $0x8,%ecx
ffffffff8000615f:	e8 2c 00 00 00       	call   ffffffff80006190 <cache_init>
ffffffff80006164:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80006167:	83 c0 01             	add    $0x1,%eax
ffffffff8000616a:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff8000616d:	eb c0                	jmp    ffffffff8000612f <slab_init+0xf>
ffffffff8000616f:	48 c7 c7 03 c0 00 80 	mov    $0xffffffff8000c003,%rdi
ffffffff80006176:	e8 b5 a2 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff8000617b:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000617f:	5d                   	pop    %rbp
ffffffff80006180:	c3                   	ret
ffffffff80006181:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80006188:	0f 1f 84 00 00 00 00 
ffffffff8000618f:	00 

ffffffff80006190 <cache_init>:
ffffffff80006190:	55                   	push   %rbp
ffffffff80006191:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006194:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80006198:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000619c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff800061a0:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
ffffffff800061a4:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
ffffffff800061a8:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800061ac:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff800061b0:	ba 20 00 00 00       	mov    $0x20,%edx
ffffffff800061b5:	e8 56 0e 00 00       	call   ffffffff80007010 <copy_string>
ffffffff800061ba:	48 83 7d e8 04       	cmpq   $0x4,-0x18(%rbp)
ffffffff800061bf:	73 08                	jae    ffffffff800061c9 <cache_init+0x39>
ffffffff800061c1:	48 c7 45 e8 04 00 00 	movq   $0x4,-0x18(%rbp)
ffffffff800061c8:	00 
ffffffff800061c9:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff800061ce:	75 08                	jne    ffffffff800061d8 <cache_init+0x48>
ffffffff800061d0:	48 c7 45 e0 08 00 00 	movq   $0x8,-0x20(%rbp)
ffffffff800061d7:	00 
ffffffff800061d8:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800061dc:	31 c9                	xor    %ecx,%ecx
ffffffff800061de:	89 ca                	mov    %ecx,%edx
ffffffff800061e0:	48 f7 75 e0          	divq   -0x20(%rbp)
ffffffff800061e4:	48 83 fa 00          	cmp    $0x0,%rdx
ffffffff800061e8:	74 23                	je     ffffffff8000620d <cache_init+0x7d>
ffffffff800061ea:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800061ee:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800061f2:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800061f6:	31 c9                	xor    %ecx,%ecx
ffffffff800061f8:	89 ca                	mov    %ecx,%edx
ffffffff800061fa:	48 f7 75 e0          	divq   -0x20(%rbp)
ffffffff800061fe:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80006202:	48 29 d0             	sub    %rdx,%rax
ffffffff80006205:	48 03 45 e8          	add    -0x18(%rbp),%rax
ffffffff80006209:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000620d:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80006211:	89 c1                	mov    %eax,%ecx
ffffffff80006213:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006217:	89 48 20             	mov    %ecx,0x20(%rax)
ffffffff8000621a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000621e:	89 c1                	mov    %eax,%ecx
ffffffff80006220:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006224:	89 48 24             	mov    %ecx,0x24(%rax)
ffffffff80006227:	c7 45 dc 48 00 00 00 	movl   $0x48,-0x24(%rbp)
ffffffff8000622e:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80006231:	31 c9                	xor    %ecx,%ecx
ffffffff80006233:	89 ca                	mov    %ecx,%edx
ffffffff80006235:	48 f7 75 e0          	divq   -0x20(%rbp)
ffffffff80006239:	48 83 fa 00          	cmp    $0x0,%rdx
ffffffff8000623d:	74 19                	je     ffffffff80006258 <cache_init+0xc8>
ffffffff8000623f:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80006243:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80006246:	31 d2                	xor    %edx,%edx
ffffffff80006248:	48 f7 75 e0          	divq   -0x20(%rbp)
ffffffff8000624c:	48 29 d1             	sub    %rdx,%rcx
ffffffff8000624f:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80006252:	48 01 c8             	add    %rcx,%rax
ffffffff80006255:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff80006258:	b8 00 10 00 00       	mov    $0x1000,%eax
ffffffff8000625d:	2b 45 dc             	sub    -0x24(%rbp),%eax
ffffffff80006260:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80006264:	31 d2                	xor    %edx,%edx
ffffffff80006266:	f7 71 20             	divl   0x20(%rcx)
ffffffff80006269:	89 c1                	mov    %eax,%ecx
ffffffff8000626b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000626f:	89 48 28             	mov    %ecx,0x28(%rax)
ffffffff80006272:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80006276:	48 83 c7 2c          	add    $0x2c,%rdi
ffffffff8000627a:	e8 11 0e 00 00       	call   ffffffff80007090 <spinlock_init>
ffffffff8000627f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006283:	48 c7 40 38 00 00 00 	movq   $0x0,0x38(%rax)
ffffffff8000628a:	00 
ffffffff8000628b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000628f:	48 c7 40 40 00 00 00 	movq   $0x0,0x40(%rax)
ffffffff80006296:	00 
ffffffff80006297:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000629b:	48 c7 40 48 00 00 00 	movq   $0x0,0x48(%rax)
ffffffff800062a2:	00 
ffffffff800062a3:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%rbp)
ffffffff800062aa:	81 7d d8 00 01 00 00 	cmpl   $0x100,-0x28(%rbp)
ffffffff800062b1:	7d 3f                	jge    ffffffff800062f2 <cache_init+0x162>
ffffffff800062b3:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800062b7:	48 83 c0 50          	add    $0x50,%rax
ffffffff800062bb:	48 63 4d d8          	movslq -0x28(%rbp),%rcx
ffffffff800062bf:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff800062c3:	48 01 c8             	add    %rcx,%rax
ffffffff800062c6:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
ffffffff800062cd:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800062d1:	48 83 c0 50          	add    $0x50,%rax
ffffffff800062d5:	48 63 4d d8          	movslq -0x28(%rbp),%rcx
ffffffff800062d9:	48 c1 e1 04          	shl    $0x4,%rcx
ffffffff800062dd:	48 01 c8             	add    %rcx,%rax
ffffffff800062e0:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%rax)
ffffffff800062e7:	8b 45 d8             	mov    -0x28(%rbp),%eax
ffffffff800062ea:	83 c0 01             	add    $0x1,%eax
ffffffff800062ed:	89 45 d8             	mov    %eax,-0x28(%rbp)
ffffffff800062f0:	eb b8                	jmp    ffffffff800062aa <cache_init+0x11a>
ffffffff800062f2:	48 83 c4 30          	add    $0x30,%rsp
ffffffff800062f6:	5d                   	pop    %rbp
ffffffff800062f7:	c3                   	ret
ffffffff800062f8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff800062ff:	00 

ffffffff80006300 <test_slab_reclaim>:
ffffffff80006300:	55                   	push   %rbp
ffffffff80006301:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006304:	48 81 ec a0 09 00 00 	sub    $0x9a0,%rsp
ffffffff8000630b:	48 c7 c7 6d b0 00 80 	mov    $0xffffffff8000b06d,%rdi
ffffffff80006312:	e8 19 a1 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80006317:	48 c7 c7 d2 b8 00 80 	mov    $0xffffffff8000b8d2,%rdi
ffffffff8000631e:	be 20 00 00 00       	mov    $0x20,%esi
ffffffff80006323:	ba 08 00 00 00       	mov    $0x8,%edx
ffffffff80006328:	e8 43 01 00 00       	call   ffffffff80006470 <kmem_cache_create>
ffffffff8000632d:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80006331:	c7 85 8c f6 ff ff 00 	movl   $0x0,-0x974(%rbp)
ffffffff80006338:	00 00 00 
ffffffff8000633b:	81 bd 8c f6 ff ff 2c 	cmpl   $0x12c,-0x974(%rbp)
ffffffff80006342:	01 00 00 
ffffffff80006345:	7d 2c                	jge    ffffffff80006373 <test_slab_reclaim+0x73>
ffffffff80006347:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000634b:	e8 a0 01 00 00       	call   ffffffff800064f0 <kmem_cache_alloc>
ffffffff80006350:	48 89 c1             	mov    %rax,%rcx
ffffffff80006353:	48 63 85 8c f6 ff ff 	movslq -0x974(%rbp),%rax
ffffffff8000635a:	48 89 8c c5 90 f6 ff 	mov    %rcx,-0x970(%rbp,%rax,8)
ffffffff80006361:	ff 
ffffffff80006362:	8b 85 8c f6 ff ff    	mov    -0x974(%rbp),%eax
ffffffff80006368:	83 c0 01             	add    $0x1,%eax
ffffffff8000636b:	89 85 8c f6 ff ff    	mov    %eax,-0x974(%rbp)
ffffffff80006371:	eb c8                	jmp    ffffffff8000633b <test_slab_reclaim+0x3b>
ffffffff80006373:	c7 85 88 f6 ff ff 00 	movl   $0x0,-0x978(%rbp)
ffffffff8000637a:	00 00 00 
ffffffff8000637d:	81 bd 88 f6 ff ff 00 	cmpl   $0x100,-0x978(%rbp)
ffffffff80006384:	01 00 00 
ffffffff80006387:	7d 25                	jge    ffffffff800063ae <test_slab_reclaim+0xae>
ffffffff80006389:	48 63 85 88 f6 ff ff 	movslq -0x978(%rbp),%rax
ffffffff80006390:	48 8b bc c5 90 f6 ff 	mov    -0x970(%rbp,%rax,8),%rdi
ffffffff80006397:	ff 
ffffffff80006398:	e8 83 05 00 00       	call   ffffffff80006920 <kfree>
ffffffff8000639d:	8b 85 88 f6 ff ff    	mov    -0x978(%rbp),%eax
ffffffff800063a3:	83 c0 01             	add    $0x1,%eax
ffffffff800063a6:	89 85 88 f6 ff ff    	mov    %eax,-0x978(%rbp)
ffffffff800063ac:	eb cf                	jmp    ffffffff8000637d <test_slab_reclaim+0x7d>
ffffffff800063ae:	48 8b 05 9b 02 33 00 	mov    0x33029b(%rip),%rax        # ffffffff80336650 <pmm_free_frames>
ffffffff800063b5:	48 89 85 80 f6 ff ff 	mov    %rax,-0x980(%rbp)
ffffffff800063bc:	e8 cf 05 00 00       	call   ffffffff80006990 <slab_reclaim>
ffffffff800063c1:	48 89 85 78 f6 ff ff 	mov    %rax,-0x988(%rbp)
ffffffff800063c8:	48 8b 05 81 02 33 00 	mov    0x330281(%rip),%rax        # ffffffff80336650 <pmm_free_frames>
ffffffff800063cf:	48 89 85 70 f6 ff ff 	mov    %rax,-0x990(%rbp)
ffffffff800063d6:	48 c7 c7 a2 c0 00 80 	mov    $0xffffffff8000c0a2,%rdi
ffffffff800063dd:	e8 4e a0 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800063e2:	48 8b bd 78 f6 ff ff 	mov    -0x988(%rbp),%rdi
ffffffff800063e9:	e8 b2 ab ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff800063ee:	48 83 bd 78 f6 ff ff 	cmpq   $0x0,-0x988(%rbp)
ffffffff800063f5:	00 
ffffffff800063f6:	76 1e                	jbe    ffffffff80006416 <test_slab_reclaim+0x116>
ffffffff800063f8:	48 8b 85 70 f6 ff ff 	mov    -0x990(%rbp),%rax
ffffffff800063ff:	48 3b 85 80 f6 ff ff 	cmp    -0x980(%rbp),%rax
ffffffff80006406:	76 0e                	jbe    ffffffff80006416 <test_slab_reclaim+0x116>
ffffffff80006408:	48 c7 c7 f8 be 00 80 	mov    $0xffffffff8000bef8,%rdi
ffffffff8000640f:	e8 1c a0 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80006414:	eb 0c                	jmp    ffffffff80006422 <test_slab_reclaim+0x122>
ffffffff80006416:	48 c7 c7 8e bb 00 80 	mov    $0xffffffff8000bb8e,%rdi
ffffffff8000641d:	e8 0e a0 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80006422:	c7 85 6c f6 ff ff 00 	movl   $0x100,-0x994(%rbp)
ffffffff80006429:	01 00 00 
ffffffff8000642c:	81 bd 6c f6 ff ff 2c 	cmpl   $0x12c,-0x994(%rbp)
ffffffff80006433:	01 00 00 
ffffffff80006436:	7d 25                	jge    ffffffff8000645d <test_slab_reclaim+0x15d>
ffffffff80006438:	48 63 85 6c f6 ff ff 	movslq -0x994(%rbp),%rax
ffffffff8000643f:	48 8b bc c5 90 f6 ff 	mov    -0x970(%rbp,%rax,8),%rdi
ffffffff80006446:	ff 
ffffffff80006447:	e8 d4 04 00 00       	call   ffffffff80006920 <kfree>
ffffffff8000644c:	8b 85 6c f6 ff ff    	mov    -0x994(%rbp),%eax
ffffffff80006452:	83 c0 01             	add    $0x1,%eax
ffffffff80006455:	89 85 6c f6 ff ff    	mov    %eax,-0x994(%rbp)
ffffffff8000645b:	eb cf                	jmp    ffffffff8000642c <test_slab_reclaim+0x12c>
ffffffff8000645d:	48 81 c4 a0 09 00 00 	add    $0x9a0,%rsp
ffffffff80006464:	5d                   	pop    %rbp
ffffffff80006465:	c3                   	ret
ffffffff80006466:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff8000646d:	00 00 00 

ffffffff80006470 <kmem_cache_create>:
ffffffff80006470:	55                   	push   %rbp
ffffffff80006471:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006474:	48 83 ec 28          	sub    $0x28,%rsp
ffffffff80006478:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000647c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80006480:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff80006484:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
ffffffff8000648b:	83 7d dc 08          	cmpl   $0x8,-0x24(%rbp)
ffffffff8000648f:	7d 40                	jge    ffffffff800064d1 <kmem_cache_create+0x61>
ffffffff80006491:	48 63 45 dc          	movslq -0x24(%rbp),%rax
ffffffff80006495:	48 69 c0 50 10 00 00 	imul   $0x1050,%rax,%rax
ffffffff8000649c:	48 8d 80 90 68 33 80 	lea    -0x7fcc9770(%rax),%rax
ffffffff800064a3:	8b 40 20             	mov    0x20(%rax),%eax
ffffffff800064a6:	48 3b 45 e8          	cmp    -0x18(%rbp),%rax
ffffffff800064aa:	72 18                	jb     ffffffff800064c4 <kmem_cache_create+0x54>
ffffffff800064ac:	48 63 45 dc          	movslq -0x24(%rbp),%rax
ffffffff800064b0:	48 69 c0 50 10 00 00 	imul   $0x1050,%rax,%rax
ffffffff800064b7:	48 8d 80 90 68 33 80 	lea    -0x7fcc9770(%rax),%rax
ffffffff800064be:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800064c2:	eb 15                	jmp    ffffffff800064d9 <kmem_cache_create+0x69>
ffffffff800064c4:	eb 00                	jmp    ffffffff800064c6 <kmem_cache_create+0x56>
ffffffff800064c6:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800064c9:	83 c0 01             	add    $0x1,%eax
ffffffff800064cc:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff800064cf:	eb ba                	jmp    ffffffff8000648b <kmem_cache_create+0x1b>
ffffffff800064d1:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800064d8:	00 
ffffffff800064d9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800064dd:	48 83 c4 28          	add    $0x28,%rsp
ffffffff800064e1:	5d                   	pop    %rbp
ffffffff800064e2:	c3                   	ret
ffffffff800064e3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800064ea:	84 00 00 00 00 00 

ffffffff800064f0 <kmem_cache_alloc>:
ffffffff800064f0:	55                   	push   %rbp
ffffffff800064f1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800064f4:	48 83 ec 70          	sub    $0x70,%rsp
ffffffff800064f8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800064fc:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80006501:	75 0d                	jne    ffffffff80006510 <kmem_cache_alloc+0x20>
ffffffff80006503:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000650a:	00 
ffffffff8000650b:	e9 fe 03 00 00       	jmp    ffffffff8000690e <kmem_cache_alloc+0x41e>
ffffffff80006510:	e8 6b 05 00 00       	call   ffffffff80006a80 <spinlock_irq_save>
ffffffff80006515:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80006519:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000651d:	48 83 c7 2c          	add    $0x2c,%rdi
ffffffff80006521:	e8 7a 05 00 00       	call   ffffffff80006aa0 <spinlock_acquire>
ffffffff80006526:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000652a:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff8000652e:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80006532:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80006537:	0f 85 83 00 00 00    	jne    ffffffff800065c0 <kmem_cache_alloc+0xd0>
ffffffff8000653d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80006541:	48 8b 40 48          	mov    0x48(%rax),%rax
ffffffff80006545:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80006549:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff8000654e:	74 6e                	je     ffffffff800065be <kmem_cache_alloc+0xce>
ffffffff80006550:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006554:	48 8b 48 18          	mov    0x18(%rax),%rcx
ffffffff80006558:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000655c:	48 89 48 48          	mov    %rcx,0x48(%rax)
ffffffff80006560:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80006564:	48 83 78 48 00       	cmpq   $0x0,0x48(%rax)
ffffffff80006569:	74 10                	je     ffffffff8000657b <kmem_cache_alloc+0x8b>
ffffffff8000656b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000656f:	48 8b 40 48          	mov    0x48(%rax),%rax
ffffffff80006573:	48 c7 40 20 00 00 00 	movq   $0x0,0x20(%rax)
ffffffff8000657a:	00 
ffffffff8000657b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000657f:	48 8b 48 38          	mov    0x38(%rax),%rcx
ffffffff80006583:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006587:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff8000658b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000658f:	48 c7 40 20 00 00 00 	movq   $0x0,0x20(%rax)
ffffffff80006596:	00 
ffffffff80006597:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000659b:	48 83 78 38 00       	cmpq   $0x0,0x38(%rax)
ffffffff800065a0:	74 10                	je     ffffffff800065b2 <kmem_cache_alloc+0xc2>
ffffffff800065a2:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff800065a6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800065aa:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff800065ae:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff800065b2:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff800065b6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800065ba:	48 89 48 38          	mov    %rcx,0x38(%rax)
ffffffff800065be:	eb 00                	jmp    ffffffff800065c0 <kmem_cache_alloc+0xd0>
ffffffff800065c0:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff800065c5:	0f 85 f2 00 00 00    	jne    ffffffff800066bd <kmem_cache_alloc+0x1cd>
ffffffff800065cb:	e8 90 b0 ff ff       	call   ffffffff80001660 <smp_get_current_node>
ffffffff800065d0:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff800065d3:	8b 7d dc             	mov    -0x24(%rbp),%edi
ffffffff800065d6:	e8 45 f9 ff ff       	call   ffffffff80005f20 <pmm_alloc_node>
ffffffff800065db:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800065df:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff800065e4:	75 23                	jne    ffffffff80006609 <kmem_cache_alloc+0x119>
ffffffff800065e6:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800065ea:	48 83 c7 2c          	add    $0x2c,%rdi
ffffffff800065ee:	e8 ed 04 00 00       	call   ffffffff80006ae0 <spinlock_release>
ffffffff800065f3:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff800065f7:	e8 14 05 00 00       	call   ffffffff80006b10 <spinlock_irq_restore>
ffffffff800065fc:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80006603:	00 
ffffffff80006604:	e9 05 03 00 00       	jmp    ffffffff8000690e <kmem_cache_alloc+0x41e>
ffffffff80006609:	48 8b 05 90 7b 00 00 	mov    0x7b90(%rip),%rax        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80006610:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80006614:	48 01 c8             	add    %rcx,%rax
ffffffff80006617:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000661b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000661f:	48 b9 00 00 00 b0 1a 	movabs $0xcae1051ab0000000,%rcx
ffffffff80006626:	05 e1 ca 
ffffffff80006629:	48 89 08             	mov    %rcx,(%rax)
ffffffff8000662c:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80006630:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006634:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff80006638:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000663c:	8b 48 28             	mov    0x28(%rax),%ecx
ffffffff8000663f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006643:	89 48 10             	mov    %ecx,0x10(%rax)
ffffffff80006646:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000664a:	c7 40 14 00 00 00 00 	movl   $0x0,0x14(%rax)
ffffffff80006651:	c7 45 cc 00 00 00 00 	movl   $0x0,-0x34(%rbp)
ffffffff80006658:	83 7d cc 04          	cmpl   $0x4,-0x34(%rbp)
ffffffff8000665c:	7d 1c                	jge    ffffffff8000667a <kmem_cache_alloc+0x18a>
ffffffff8000665e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006662:	48 63 4d cc          	movslq -0x34(%rbp),%rcx
ffffffff80006666:	48 c7 44 c8 28 00 00 	movq   $0x0,0x28(%rax,%rcx,8)
ffffffff8000666d:	00 00 
ffffffff8000666f:	8b 45 cc             	mov    -0x34(%rbp),%eax
ffffffff80006672:	83 c0 01             	add    $0x1,%eax
ffffffff80006675:	89 45 cc             	mov    %eax,-0x34(%rbp)
ffffffff80006678:	eb de                	jmp    ffffffff80006658 <kmem_cache_alloc+0x168>
ffffffff8000667a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000667e:	48 8b 48 38          	mov    0x38(%rax),%rcx
ffffffff80006682:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006686:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff8000668a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000668e:	48 c7 40 20 00 00 00 	movq   $0x0,0x20(%rax)
ffffffff80006695:	00 
ffffffff80006696:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000669a:	48 83 78 38 00       	cmpq   $0x0,0x38(%rax)
ffffffff8000669f:	74 10                	je     ffffffff800066b1 <kmem_cache_alloc+0x1c1>
ffffffff800066a1:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff800066a5:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800066a9:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff800066ad:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff800066b1:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff800066b5:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800066b9:	48 89 48 38          	mov    %rcx,0x38(%rax)
ffffffff800066bd:	c7 45 c8 ff ff ff ff 	movl   $0xffffffff,-0x38(%rbp)
ffffffff800066c4:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800066c8:	8b 40 14             	mov    0x14(%rax),%eax
ffffffff800066cb:	89 45 c4             	mov    %eax,-0x3c(%rbp)
ffffffff800066ce:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffffffff800066d1:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff800066d5:	3b 41 28             	cmp    0x28(%rcx),%eax
ffffffff800066d8:	73 78                	jae    ffffffff80006752 <kmem_cache_alloc+0x262>
ffffffff800066da:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffffffff800066dd:	c1 e8 06             	shr    $0x6,%eax
ffffffff800066e0:	89 45 c0             	mov    %eax,-0x40(%rbp)
ffffffff800066e3:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffffffff800066e6:	83 e0 3f             	and    $0x3f,%eax
ffffffff800066e9:	89 45 bc             	mov    %eax,-0x44(%rbp)
ffffffff800066ec:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800066f0:	8b 4d c0             	mov    -0x40(%rbp),%ecx
ffffffff800066f3:	48 8b 44 c8 28       	mov    0x28(%rax,%rcx,8),%rax
ffffffff800066f8:	8b 4d bc             	mov    -0x44(%rbp),%ecx
ffffffff800066fb:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff80006700:	48 d3 e2             	shl    %cl,%rdx
ffffffff80006703:	48 89 d1             	mov    %rdx,%rcx
ffffffff80006706:	48 21 c8             	and    %rcx,%rax
ffffffff80006709:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff8000670d:	75 33                	jne    ffffffff80006742 <kmem_cache_alloc+0x252>
ffffffff8000670f:	8b 45 bc             	mov    -0x44(%rbp),%eax
ffffffff80006712:	89 c1                	mov    %eax,%ecx
ffffffff80006714:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff80006719:	48 d3 e2             	shl    %cl,%rdx
ffffffff8000671c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006720:	8b 4d c0             	mov    -0x40(%rbp),%ecx
ffffffff80006723:	48 0b 54 c8 28       	or     0x28(%rax,%rcx,8),%rdx
ffffffff80006728:	48 89 54 c8 28       	mov    %rdx,0x28(%rax,%rcx,8)
ffffffff8000672d:	8b 4d c4             	mov    -0x3c(%rbp),%ecx
ffffffff80006730:	83 c1 01             	add    $0x1,%ecx
ffffffff80006733:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006737:	89 48 14             	mov    %ecx,0x14(%rax)
ffffffff8000673a:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffffffff8000673d:	89 45 c8             	mov    %eax,-0x38(%rbp)
ffffffff80006740:	eb 10                	jmp    ffffffff80006752 <kmem_cache_alloc+0x262>
ffffffff80006742:	eb 00                	jmp    ffffffff80006744 <kmem_cache_alloc+0x254>
ffffffff80006744:	8b 45 c4             	mov    -0x3c(%rbp),%eax
ffffffff80006747:	83 c0 01             	add    $0x1,%eax
ffffffff8000674a:	89 45 c4             	mov    %eax,-0x3c(%rbp)
ffffffff8000674d:	e9 7c ff ff ff       	jmp    ffffffff800066ce <kmem_cache_alloc+0x1de>
ffffffff80006752:	83 7d c8 ff          	cmpl   $0xffffffff,-0x38(%rbp)
ffffffff80006756:	0f 85 8d 00 00 00    	jne    ffffffff800067e9 <kmem_cache_alloc+0x2f9>
ffffffff8000675c:	c7 45 b8 00 00 00 00 	movl   $0x0,-0x48(%rbp)
ffffffff80006763:	8b 45 b8             	mov    -0x48(%rbp),%eax
ffffffff80006766:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff8000676a:	3b 41 14             	cmp    0x14(%rcx),%eax
ffffffff8000676d:	73 78                	jae    ffffffff800067e7 <kmem_cache_alloc+0x2f7>
ffffffff8000676f:	8b 45 b8             	mov    -0x48(%rbp),%eax
ffffffff80006772:	c1 e8 06             	shr    $0x6,%eax
ffffffff80006775:	89 45 b4             	mov    %eax,-0x4c(%rbp)
ffffffff80006778:	8b 45 b8             	mov    -0x48(%rbp),%eax
ffffffff8000677b:	83 e0 3f             	and    $0x3f,%eax
ffffffff8000677e:	89 45 b0             	mov    %eax,-0x50(%rbp)
ffffffff80006781:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006785:	8b 4d b4             	mov    -0x4c(%rbp),%ecx
ffffffff80006788:	48 8b 44 c8 28       	mov    0x28(%rax,%rcx,8),%rax
ffffffff8000678d:	8b 4d b0             	mov    -0x50(%rbp),%ecx
ffffffff80006790:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff80006795:	48 d3 e2             	shl    %cl,%rdx
ffffffff80006798:	48 89 d1             	mov    %rdx,%rcx
ffffffff8000679b:	48 21 c8             	and    %rcx,%rax
ffffffff8000679e:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800067a2:	75 33                	jne    ffffffff800067d7 <kmem_cache_alloc+0x2e7>
ffffffff800067a4:	8b 45 b0             	mov    -0x50(%rbp),%eax
ffffffff800067a7:	89 c1                	mov    %eax,%ecx
ffffffff800067a9:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff800067ae:	48 d3 e2             	shl    %cl,%rdx
ffffffff800067b1:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800067b5:	8b 4d b4             	mov    -0x4c(%rbp),%ecx
ffffffff800067b8:	48 0b 54 c8 28       	or     0x28(%rax,%rcx,8),%rdx
ffffffff800067bd:	48 89 54 c8 28       	mov    %rdx,0x28(%rax,%rcx,8)
ffffffff800067c2:	8b 4d b8             	mov    -0x48(%rbp),%ecx
ffffffff800067c5:	83 c1 01             	add    $0x1,%ecx
ffffffff800067c8:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800067cc:	89 48 14             	mov    %ecx,0x14(%rax)
ffffffff800067cf:	8b 45 b8             	mov    -0x48(%rbp),%eax
ffffffff800067d2:	89 45 c8             	mov    %eax,-0x38(%rbp)
ffffffff800067d5:	eb 10                	jmp    ffffffff800067e7 <kmem_cache_alloc+0x2f7>
ffffffff800067d7:	eb 00                	jmp    ffffffff800067d9 <kmem_cache_alloc+0x2e9>
ffffffff800067d9:	8b 45 b8             	mov    -0x48(%rbp),%eax
ffffffff800067dc:	83 c0 01             	add    $0x1,%eax
ffffffff800067df:	89 45 b8             	mov    %eax,-0x48(%rbp)
ffffffff800067e2:	e9 7c ff ff ff       	jmp    ffffffff80006763 <kmem_cache_alloc+0x273>
ffffffff800067e7:	eb 00                	jmp    ffffffff800067e9 <kmem_cache_alloc+0x2f9>
ffffffff800067e9:	83 7d c8 ff          	cmpl   $0xffffffff,-0x38(%rbp)
ffffffff800067ed:	75 0e                	jne    ffffffff800067fd <kmem_cache_alloc+0x30d>
ffffffff800067ef:	48 c7 c7 ba b6 00 80 	mov    $0xffffffff8000b6ba,%rdi
ffffffff800067f6:	e8 35 9c ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800067fb:	eb fe                	jmp    ffffffff800067fb <kmem_cache_alloc+0x30b>
ffffffff800067fd:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80006801:	8b 75 c8             	mov    -0x38(%rbp),%esi
ffffffff80006804:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
ffffffff80006808:	e8 23 03 00 00       	call   ffffffff80006b30 <get_object_ptr>
ffffffff8000680d:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff80006811:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006815:	8b 48 10             	mov    0x10(%rax),%ecx
ffffffff80006818:	83 c1 ff             	add    $0xffffffff,%ecx
ffffffff8000681b:	89 48 10             	mov    %ecx,0x10(%rax)
ffffffff8000681e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006822:	83 78 10 00          	cmpl   $0x0,0x10(%rax)
ffffffff80006826:	0f 85 93 00 00 00    	jne    ffffffff800068bf <kmem_cache_alloc+0x3cf>
ffffffff8000682c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006830:	48 83 78 20 00       	cmpq   $0x0,0x20(%rax)
ffffffff80006835:	74 16                	je     ffffffff8000684d <kmem_cache_alloc+0x35d>
ffffffff80006837:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000683b:	48 8b 48 18          	mov    0x18(%rax),%rcx
ffffffff8000683f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006843:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80006847:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff8000684b:	eb 10                	jmp    ffffffff8000685d <kmem_cache_alloc+0x36d>
ffffffff8000684d:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006851:	48 8b 48 18          	mov    0x18(%rax),%rcx
ffffffff80006855:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80006859:	48 89 48 38          	mov    %rcx,0x38(%rax)
ffffffff8000685d:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006861:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff80006866:	74 14                	je     ffffffff8000687c <kmem_cache_alloc+0x38c>
ffffffff80006868:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000686c:	48 8b 48 20          	mov    0x20(%rax),%rcx
ffffffff80006870:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006874:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80006878:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff8000687c:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80006880:	48 8b 48 40          	mov    0x40(%rax),%rcx
ffffffff80006884:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006888:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff8000688c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006890:	48 c7 40 20 00 00 00 	movq   $0x0,0x20(%rax)
ffffffff80006897:	00 
ffffffff80006898:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000689c:	48 83 78 40 00       	cmpq   $0x0,0x40(%rax)
ffffffff800068a1:	74 10                	je     ffffffff800068b3 <kmem_cache_alloc+0x3c3>
ffffffff800068a3:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff800068a7:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800068ab:	48 8b 40 40          	mov    0x40(%rax),%rax
ffffffff800068af:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff800068b3:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff800068b7:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800068bb:	48 89 48 40          	mov    %rcx,0x40(%rax)
ffffffff800068bf:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800068c3:	48 83 c7 2c          	add    $0x2c,%rdi
ffffffff800068c7:	e8 14 02 00 00       	call   ffffffff80006ae0 <spinlock_release>
ffffffff800068cc:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff800068d0:	e8 3b 02 00 00       	call   ffffffff80006b10 <spinlock_irq_restore>
ffffffff800068d5:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff800068d9:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff800068dd:	c7 45 9c 00 00 00 00 	movl   $0x0,-0x64(%rbp)
ffffffff800068e4:	8b 45 9c             	mov    -0x64(%rbp),%eax
ffffffff800068e7:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff800068eb:	3b 41 20             	cmp    0x20(%rcx),%eax
ffffffff800068ee:	73 16                	jae    ffffffff80006906 <kmem_cache_alloc+0x416>
ffffffff800068f0:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800068f4:	8b 4d 9c             	mov    -0x64(%rbp),%ecx
ffffffff800068f7:	c6 04 08 00          	movb   $0x0,(%rax,%rcx,1)
ffffffff800068fb:	8b 45 9c             	mov    -0x64(%rbp),%eax
ffffffff800068fe:	83 c0 01             	add    $0x1,%eax
ffffffff80006901:	89 45 9c             	mov    %eax,-0x64(%rbp)
ffffffff80006904:	eb de                	jmp    ffffffff800068e4 <kmem_cache_alloc+0x3f4>
ffffffff80006906:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000690a:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000690e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006912:	48 83 c4 70          	add    $0x70,%rsp
ffffffff80006916:	5d                   	pop    %rbp
ffffffff80006917:	c3                   	ret
ffffffff80006918:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000691f:	00 

ffffffff80006920 <kfree>:
ffffffff80006920:	55                   	push   %rbp
ffffffff80006921:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006924:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80006928:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000692c:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80006931:	75 02                	jne    ffffffff80006935 <kfree+0x15>
ffffffff80006933:	eb 4a                	jmp    ffffffff8000697f <kfree+0x5f>
ffffffff80006935:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006939:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff8000693d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80006941:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
ffffffff80006947:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000694b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000694f:	48 b9 00 00 00 b0 1a 	movabs $0xcae1051ab0000000,%rcx
ffffffff80006956:	05 e1 ca 
ffffffff80006959:	48 39 08             	cmp    %rcx,(%rax)
ffffffff8000695c:	75 13                	jne    ffffffff80006971 <kfree+0x51>
ffffffff8000695e:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80006962:	48 8b 78 08          	mov    0x8(%rax),%rdi
ffffffff80006966:	48 8b 75 f8          	mov    -0x8(%rbp),%rsi
ffffffff8000696a:	e8 41 02 00 00       	call   ffffffff80006bb0 <kmem_cache_free>
ffffffff8000696f:	eb 0e                	jmp    ffffffff8000697f <kfree+0x5f>
ffffffff80006971:	48 c7 c7 48 ba 00 80 	mov    $0xffffffff8000ba48,%rdi
ffffffff80006978:	e8 b3 9a ff ff       	call   ffffffff80000430 <print_serial>
ffffffff8000697d:	eb fe                	jmp    ffffffff8000697d <kfree+0x5d>
ffffffff8000697f:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80006983:	5d                   	pop    %rbp
ffffffff80006984:	c3                   	ret
ffffffff80006985:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000698c:	00 00 00 00 

ffffffff80006990 <slab_reclaim>:
ffffffff80006990:	55                   	push   %rbp
ffffffff80006991:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006994:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80006998:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000699f:	00 
ffffffff800069a0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
ffffffff800069a7:	83 7d f4 08          	cmpl   $0x8,-0xc(%rbp)
ffffffff800069ab:	0f 8d ba 00 00 00    	jge    ffffffff80006a6b <slab_reclaim+0xdb>
ffffffff800069b1:	48 63 45 f4          	movslq -0xc(%rbp),%rax
ffffffff800069b5:	48 69 c0 50 10 00 00 	imul   $0x1050,%rax,%rax
ffffffff800069bc:	48 8d 80 90 68 33 80 	lea    -0x7fcc9770(%rax),%rax
ffffffff800069c3:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800069c7:	e8 b4 00 00 00       	call   ffffffff80006a80 <spinlock_irq_save>
ffffffff800069cc:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800069d0:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff800069d4:	48 83 c7 2c          	add    $0x2c,%rdi
ffffffff800069d8:	e8 83 05 00 00       	call   ffffffff80006f60 <spinlock_try_acquire>
ffffffff800069dd:	a8 01                	test   $0x1,%al
ffffffff800069df:	75 0b                	jne    ffffffff800069ec <slab_reclaim+0x5c>
ffffffff800069e1:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff800069e5:	e8 26 01 00 00       	call   ffffffff80006b10 <spinlock_irq_restore>
ffffffff800069ea:	eb 71                	jmp    ffffffff80006a5d <slab_reclaim+0xcd>
ffffffff800069ec:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800069f0:	48 8b 40 48          	mov    0x48(%rax),%rax
ffffffff800069f4:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800069f8:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800069fc:	48 c7 40 48 00 00 00 	movq   $0x0,0x48(%rax)
ffffffff80006a03:	00 
ffffffff80006a04:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80006a08:	48 83 c7 2c          	add    $0x2c,%rdi
ffffffff80006a0c:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff80006a10:	e8 cb 05 00 00       	call   ffffffff80006fe0 <spinlock_release_irqrestore>
ffffffff80006a15:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff80006a1a:	74 3f                	je     ffffffff80006a5b <slab_reclaim+0xcb>
ffffffff80006a1c:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80006a20:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80006a24:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80006a28:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80006a2c:	48 8b 0d 6d 77 00 00 	mov    0x776d(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80006a33:	48 29 c8             	sub    %rcx,%rax
ffffffff80006a36:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80006a3a:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff80006a3e:	e8 fd f4 ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff80006a43:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006a47:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff80006a4d:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80006a51:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80006a55:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80006a59:	eb ba                	jmp    ffffffff80006a15 <slab_reclaim+0x85>
ffffffff80006a5b:	eb 00                	jmp    ffffffff80006a5d <slab_reclaim+0xcd>
ffffffff80006a5d:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80006a60:	83 c0 01             	add    $0x1,%eax
ffffffff80006a63:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80006a66:	e9 3c ff ff ff       	jmp    ffffffff800069a7 <slab_reclaim+0x17>
ffffffff80006a6b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006a6f:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80006a73:	5d                   	pop    %rbp
ffffffff80006a74:	c3                   	ret
ffffffff80006a75:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80006a7c:	00 00 00 00 

ffffffff80006a80 <spinlock_irq_save>:
ffffffff80006a80:	55                   	push   %rbp
ffffffff80006a81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006a84:	50                   	push   %rax
ffffffff80006a85:	9c                   	pushf
ffffffff80006a86:	58                   	pop    %rax
ffffffff80006a87:	fa                   	cli
ffffffff80006a88:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80006a8c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006a90:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80006a94:	5d                   	pop    %rbp
ffffffff80006a95:	c3                   	ret
ffffffff80006a96:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80006a9d:	00 00 00 

ffffffff80006aa0 <spinlock_acquire>:
ffffffff80006aa0:	55                   	push   %rbp
ffffffff80006aa1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006aa4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80006aa8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80006aac:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80006ab0:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80006ab5:	e8 36 06 00 00       	call   ffffffff800070f0 <atomic_fetch_add_u32>
ffffffff80006aba:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80006abd:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80006ac1:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80006ac5:	e8 56 06 00 00       	call   ffffffff80007120 <atomic_load_u32>
ffffffff80006aca:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff80006acd:	74 07                	je     ffffffff80006ad6 <spinlock_acquire+0x36>
ffffffff80006acf:	e8 6c 06 00 00       	call   ffffffff80007140 <cpu_relax>
ffffffff80006ad4:	eb e7                	jmp    ffffffff80006abd <spinlock_acquire+0x1d>
ffffffff80006ad6:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80006ada:	5d                   	pop    %rbp
ffffffff80006adb:	c3                   	ret
ffffffff80006adc:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80006ae0 <spinlock_release>:
ffffffff80006ae0:	55                   	push   %rbp
ffffffff80006ae1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006ae4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80006ae8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80006aec:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80006af0:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80006af4:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80006af9:	e8 f2 05 00 00       	call   ffffffff800070f0 <atomic_fetch_add_u32>
ffffffff80006afe:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80006b02:	5d                   	pop    %rbp
ffffffff80006b03:	c3                   	ret
ffffffff80006b04:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80006b0b:	00 00 00 00 00 

ffffffff80006b10 <spinlock_irq_restore>:
ffffffff80006b10:	55                   	push   %rbp
ffffffff80006b11:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006b14:	50                   	push   %rax
ffffffff80006b15:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80006b19:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006b1d:	50                   	push   %rax
ffffffff80006b1e:	9d                   	popf
ffffffff80006b1f:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80006b23:	5d                   	pop    %rbp
ffffffff80006b24:	c3                   	ret
ffffffff80006b25:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80006b2c:	00 00 00 00 

ffffffff80006b30 <get_object_ptr>:
ffffffff80006b30:	55                   	push   %rbp
ffffffff80006b31:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006b34:	48 83 ec 28          	sub    $0x28,%rsp
ffffffff80006b38:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80006b3c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff80006b3f:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
ffffffff80006b43:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006b47:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80006b4b:	c7 45 dc 48 00 00 00 	movl   $0x48,-0x24(%rbp)
ffffffff80006b52:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80006b55:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80006b59:	31 d2                	xor    %edx,%edx
ffffffff80006b5b:	f7 71 24             	divl   0x24(%rcx)
ffffffff80006b5e:	83 fa 00             	cmp    $0x0,%edx
ffffffff80006b61:	74 21                	je     ffffffff80006b84 <get_object_ptr+0x54>
ffffffff80006b63:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80006b67:	8b 40 24             	mov    0x24(%rax),%eax
ffffffff80006b6a:	89 45 d8             	mov    %eax,-0x28(%rbp)
ffffffff80006b6d:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80006b70:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80006b74:	31 d2                	xor    %edx,%edx
ffffffff80006b76:	f7 71 24             	divl   0x24(%rcx)
ffffffff80006b79:	8b 45 d8             	mov    -0x28(%rbp),%eax
ffffffff80006b7c:	29 d0                	sub    %edx,%eax
ffffffff80006b7e:	03 45 dc             	add    -0x24(%rbp),%eax
ffffffff80006b81:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff80006b84:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006b88:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff80006b8b:	48 01 c8             	add    %rcx,%rax
ffffffff80006b8e:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff80006b91:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
ffffffff80006b95:	0f af 4a 20          	imul   0x20(%rdx),%ecx
ffffffff80006b99:	89 c9                	mov    %ecx,%ecx
ffffffff80006b9b:	48 01 c8             	add    %rcx,%rax
ffffffff80006b9e:	48 83 c4 28          	add    $0x28,%rsp
ffffffff80006ba2:	5d                   	pop    %rbp
ffffffff80006ba3:	c3                   	ret
ffffffff80006ba4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80006bab:	00 00 00 00 00 

ffffffff80006bb0 <kmem_cache_free>:
ffffffff80006bb0:	55                   	push   %rbp
ffffffff80006bb1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006bb4:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff80006bb8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80006bbc:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80006bc0:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80006bc5:	74 07                	je     ffffffff80006bce <kmem_cache_free+0x1e>
ffffffff80006bc7:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80006bcc:	75 05                	jne    ffffffff80006bd3 <kmem_cache_free+0x23>
ffffffff80006bce:	e9 f7 02 00 00       	jmp    ffffffff80006eca <kmem_cache_free+0x31a>
ffffffff80006bd3:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80006bd7:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80006bdb:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80006bdf:	48 25 00 f0 ff ff    	and    $0xfffffffffffff000,%rax
ffffffff80006be5:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80006be9:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006bed:	48 b9 00 00 00 b0 1a 	movabs $0xcae1051ab0000000,%rcx
ffffffff80006bf4:	05 e1 ca 
ffffffff80006bf7:	48 39 08             	cmp    %rcx,(%rax)
ffffffff80006bfa:	74 0e                	je     ffffffff80006c0a <kmem_cache_free+0x5a>
ffffffff80006bfc:	48 c7 c7 53 b2 00 80 	mov    $0xffffffff8000b253,%rdi
ffffffff80006c03:	e8 28 98 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80006c08:	eb fe                	jmp    ffffffff80006c08 <kmem_cache_free+0x58>
ffffffff80006c0a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006c0e:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff80006c12:	48 3b 45 f8          	cmp    -0x8(%rbp),%rax
ffffffff80006c16:	74 0e                	je     ffffffff80006c26 <kmem_cache_free+0x76>
ffffffff80006c18:	48 c7 c7 4a b1 00 80 	mov    $0xffffffff8000b14a,%rdi
ffffffff80006c1f:	e8 0c 98 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80006c24:	eb fe                	jmp    ffffffff80006c24 <kmem_cache_free+0x74>
ffffffff80006c26:	c7 45 dc 48 00 00 00 	movl   $0x48,-0x24(%rbp)
ffffffff80006c2d:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80006c30:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80006c34:	31 d2                	xor    %edx,%edx
ffffffff80006c36:	f7 71 24             	divl   0x24(%rcx)
ffffffff80006c39:	83 fa 00             	cmp    $0x0,%edx
ffffffff80006c3c:	74 21                	je     ffffffff80006c5f <kmem_cache_free+0xaf>
ffffffff80006c3e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006c42:	8b 40 24             	mov    0x24(%rax),%eax
ffffffff80006c45:	89 45 b0             	mov    %eax,-0x50(%rbp)
ffffffff80006c48:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80006c4b:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80006c4f:	31 d2                	xor    %edx,%edx
ffffffff80006c51:	f7 71 24             	divl   0x24(%rcx)
ffffffff80006c54:	8b 45 b0             	mov    -0x50(%rbp),%eax
ffffffff80006c57:	29 d0                	sub    %edx,%eax
ffffffff80006c59:	03 45 dc             	add    -0x24(%rbp),%eax
ffffffff80006c5c:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff80006c5f:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80006c63:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80006c67:	48 29 c8             	sub    %rcx,%rax
ffffffff80006c6a:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff80006c6d:	48 29 c8             	sub    %rcx,%rax
ffffffff80006c70:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80006c74:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80006c78:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80006c7c:	8b 55 dc             	mov    -0x24(%rbp),%edx
ffffffff80006c7f:	48 01 d1             	add    %rdx,%rcx
ffffffff80006c82:	48 39 c8             	cmp    %rcx,%rax
ffffffff80006c85:	72 16                	jb     ffffffff80006c9d <kmem_cache_free+0xed>
ffffffff80006c87:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80006c8b:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80006c8f:	8b 49 20             	mov    0x20(%rcx),%ecx
ffffffff80006c92:	31 d2                	xor    %edx,%edx
ffffffff80006c94:	48 f7 f1             	div    %rcx
ffffffff80006c97:	48 83 fa 00          	cmp    $0x0,%rdx
ffffffff80006c9b:	74 0e                	je     ffffffff80006cab <kmem_cache_free+0xfb>
ffffffff80006c9d:	48 c7 c7 b5 b5 00 80 	mov    $0xffffffff8000b5b5,%rdi
ffffffff80006ca4:	e8 87 97 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80006ca9:	eb fe                	jmp    ffffffff80006ca9 <kmem_cache_free+0xf9>
ffffffff80006cab:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80006caf:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80006cb3:	8b 49 20             	mov    0x20(%rcx),%ecx
ffffffff80006cb6:	31 d2                	xor    %edx,%edx
ffffffff80006cb8:	48 f7 f1             	div    %rcx
ffffffff80006cbb:	89 45 cc             	mov    %eax,-0x34(%rbp)
ffffffff80006cbe:	8b 45 cc             	mov    -0x34(%rbp),%eax
ffffffff80006cc1:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80006cc5:	3b 41 28             	cmp    0x28(%rcx),%eax
ffffffff80006cc8:	72 0e                	jb     ffffffff80006cd8 <kmem_cache_free+0x128>
ffffffff80006cca:	48 c7 c7 38 bf 00 80 	mov    $0xffffffff8000bf38,%rdi
ffffffff80006cd1:	e8 5a 97 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80006cd6:	eb fe                	jmp    ffffffff80006cd6 <kmem_cache_free+0x126>
ffffffff80006cd8:	e8 a3 fd ff ff       	call   ffffffff80006a80 <spinlock_irq_save>
ffffffff80006cdd:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80006ce1:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80006ce5:	48 83 c7 2c          	add    $0x2c,%rdi
ffffffff80006ce9:	e8 b2 fd ff ff       	call   ffffffff80006aa0 <spinlock_acquire>
ffffffff80006cee:	8b 45 cc             	mov    -0x34(%rbp),%eax
ffffffff80006cf1:	c1 e8 06             	shr    $0x6,%eax
ffffffff80006cf4:	89 45 bc             	mov    %eax,-0x44(%rbp)
ffffffff80006cf7:	8b 45 cc             	mov    -0x34(%rbp),%eax
ffffffff80006cfa:	83 e0 3f             	and    $0x3f,%eax
ffffffff80006cfd:	89 45 b8             	mov    %eax,-0x48(%rbp)
ffffffff80006d00:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006d04:	8b 4d bc             	mov    -0x44(%rbp),%ecx
ffffffff80006d07:	48 8b 44 c8 28       	mov    0x28(%rax,%rcx,8),%rax
ffffffff80006d0c:	8b 4d b8             	mov    -0x48(%rbp),%ecx
ffffffff80006d0f:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff80006d14:	48 d3 e2             	shl    %cl,%rdx
ffffffff80006d17:	48 89 d1             	mov    %rdx,%rcx
ffffffff80006d1a:	48 21 c8             	and    %rcx,%rax
ffffffff80006d1d:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80006d21:	75 0e                	jne    ffffffff80006d31 <kmem_cache_free+0x181>
ffffffff80006d23:	48 c7 c7 f0 b1 00 80 	mov    $0xffffffff8000b1f0,%rdi
ffffffff80006d2a:	e8 01 97 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff80006d2f:	eb fe                	jmp    ffffffff80006d2f <kmem_cache_free+0x17f>
ffffffff80006d31:	8b 45 b8             	mov    -0x48(%rbp),%eax
ffffffff80006d34:	89 c1                	mov    %eax,%ecx
ffffffff80006d36:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff80006d3b:	48 d3 e2             	shl    %cl,%rdx
ffffffff80006d3e:	48 83 f2 ff          	xor    $0xffffffffffffffff,%rdx
ffffffff80006d42:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006d46:	8b 4d bc             	mov    -0x44(%rbp),%ecx
ffffffff80006d49:	48 23 54 c8 28       	and    0x28(%rax,%rcx,8),%rdx
ffffffff80006d4e:	48 89 54 c8 28       	mov    %rdx,0x28(%rax,%rcx,8)
ffffffff80006d53:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006d57:	83 78 10 00          	cmpl   $0x0,0x10(%rax)
ffffffff80006d5b:	0f 94 c0             	sete   %al
ffffffff80006d5e:	24 01                	and    $0x1,%al
ffffffff80006d60:	88 45 b7             	mov    %al,-0x49(%rbp)
ffffffff80006d63:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006d67:	8b 48 10             	mov    0x10(%rax),%ecx
ffffffff80006d6a:	83 c1 01             	add    $0x1,%ecx
ffffffff80006d6d:	89 48 10             	mov    %ecx,0x10(%rax)
ffffffff80006d70:	f6 45 b7 01          	testb  $0x1,-0x49(%rbp)
ffffffff80006d74:	0f 84 93 00 00 00    	je     ffffffff80006e0d <kmem_cache_free+0x25d>
ffffffff80006d7a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006d7e:	48 83 78 20 00       	cmpq   $0x0,0x20(%rax)
ffffffff80006d83:	74 16                	je     ffffffff80006d9b <kmem_cache_free+0x1eb>
ffffffff80006d85:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006d89:	48 8b 48 18          	mov    0x18(%rax),%rcx
ffffffff80006d8d:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006d91:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80006d95:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80006d99:	eb 10                	jmp    ffffffff80006dab <kmem_cache_free+0x1fb>
ffffffff80006d9b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006d9f:	48 8b 48 18          	mov    0x18(%rax),%rcx
ffffffff80006da3:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006da7:	48 89 48 40          	mov    %rcx,0x40(%rax)
ffffffff80006dab:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006daf:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff80006db4:	74 14                	je     ffffffff80006dca <kmem_cache_free+0x21a>
ffffffff80006db6:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006dba:	48 8b 48 20          	mov    0x20(%rax),%rcx
ffffffff80006dbe:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006dc2:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80006dc6:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff80006dca:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006dce:	48 8b 48 38          	mov    0x38(%rax),%rcx
ffffffff80006dd2:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006dd6:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80006dda:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006dde:	48 c7 40 20 00 00 00 	movq   $0x0,0x20(%rax)
ffffffff80006de5:	00 
ffffffff80006de6:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006dea:	48 83 78 38 00       	cmpq   $0x0,0x38(%rax)
ffffffff80006def:	74 10                	je     ffffffff80006e01 <kmem_cache_free+0x251>
ffffffff80006df1:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80006df5:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006df9:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff80006dfd:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff80006e01:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80006e05:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006e09:	48 89 48 38          	mov    %rcx,0x38(%rax)
ffffffff80006e0d:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e11:	8b 40 10             	mov    0x10(%rax),%eax
ffffffff80006e14:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80006e18:	3b 41 28             	cmp    0x28(%rcx),%eax
ffffffff80006e1b:	0f 85 93 00 00 00    	jne    ffffffff80006eb4 <kmem_cache_free+0x304>
ffffffff80006e21:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e25:	48 83 78 20 00       	cmpq   $0x0,0x20(%rax)
ffffffff80006e2a:	74 16                	je     ffffffff80006e42 <kmem_cache_free+0x292>
ffffffff80006e2c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e30:	48 8b 48 18          	mov    0x18(%rax),%rcx
ffffffff80006e34:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e38:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80006e3c:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80006e40:	eb 10                	jmp    ffffffff80006e52 <kmem_cache_free+0x2a2>
ffffffff80006e42:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e46:	48 8b 48 18          	mov    0x18(%rax),%rcx
ffffffff80006e4a:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006e4e:	48 89 48 38          	mov    %rcx,0x38(%rax)
ffffffff80006e52:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e56:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff80006e5b:	74 14                	je     ffffffff80006e71 <kmem_cache_free+0x2c1>
ffffffff80006e5d:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e61:	48 8b 48 20          	mov    0x20(%rax),%rcx
ffffffff80006e65:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e69:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80006e6d:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff80006e71:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006e75:	48 8b 48 48          	mov    0x48(%rax),%rcx
ffffffff80006e79:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e7d:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80006e81:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80006e85:	48 c7 40 20 00 00 00 	movq   $0x0,0x20(%rax)
ffffffff80006e8c:	00 
ffffffff80006e8d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006e91:	48 83 78 48 00       	cmpq   $0x0,0x48(%rax)
ffffffff80006e96:	74 10                	je     ffffffff80006ea8 <kmem_cache_free+0x2f8>
ffffffff80006e98:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80006e9c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006ea0:	48 8b 40 48          	mov    0x48(%rax),%rax
ffffffff80006ea4:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff80006ea8:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80006eac:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006eb0:	48 89 48 48          	mov    %rcx,0x48(%rax)
ffffffff80006eb4:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80006eb8:	48 83 c7 2c          	add    $0x2c,%rdi
ffffffff80006ebc:	e8 1f fc ff ff       	call   ffffffff80006ae0 <spinlock_release>
ffffffff80006ec1:	48 8b 7d c0          	mov    -0x40(%rbp),%rdi
ffffffff80006ec5:	e8 46 fc ff ff       	call   ffffffff80006b10 <spinlock_irq_restore>
ffffffff80006eca:	48 83 c4 50          	add    $0x50,%rsp
ffffffff80006ece:	5d                   	pop    %rbp
ffffffff80006ecf:	c3                   	ret

ffffffff80006ed0 <kmalloc>:
ffffffff80006ed0:	55                   	push   %rbp
ffffffff80006ed1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006ed4:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80006ed8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80006edc:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80006ee1:	75 0a                	jne    ffffffff80006eed <kmalloc+0x1d>
ffffffff80006ee3:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80006eea:	00 
ffffffff80006eeb:	eb 5d                	jmp    ffffffff80006f4a <kmalloc+0x7a>
ffffffff80006eed:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%rbp)
ffffffff80006ef4:	83 7d ec 08          	cmpl   $0x8,-0x14(%rbp)
ffffffff80006ef8:	7d 48                	jge    ffffffff80006f42 <kmalloc+0x72>
ffffffff80006efa:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80006efe:	48 63 4d ec          	movslq -0x14(%rbp),%rcx
ffffffff80006f02:	48 69 c9 50 10 00 00 	imul   $0x1050,%rcx,%rcx
ffffffff80006f09:	48 8d 89 90 68 33 80 	lea    -0x7fcc9770(%rcx),%rcx
ffffffff80006f10:	8b 49 20             	mov    0x20(%rcx),%ecx
ffffffff80006f13:	48 39 c8             	cmp    %rcx,%rax
ffffffff80006f16:	77 1d                	ja     ffffffff80006f35 <kmalloc+0x65>
ffffffff80006f18:	48 63 45 ec          	movslq -0x14(%rbp),%rax
ffffffff80006f1c:	48 69 c0 50 10 00 00 	imul   $0x1050,%rax,%rax
ffffffff80006f23:	48 8d b8 90 68 33 80 	lea    -0x7fcc9770(%rax),%rdi
ffffffff80006f2a:	e8 c1 f5 ff ff       	call   ffffffff800064f0 <kmem_cache_alloc>
ffffffff80006f2f:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80006f33:	eb 15                	jmp    ffffffff80006f4a <kmalloc+0x7a>
ffffffff80006f35:	eb 00                	jmp    ffffffff80006f37 <kmalloc+0x67>
ffffffff80006f37:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80006f3a:	83 c0 01             	add    $0x1,%eax
ffffffff80006f3d:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80006f40:	eb b2                	jmp    ffffffff80006ef4 <kmalloc+0x24>
ffffffff80006f42:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80006f49:	00 
ffffffff80006f4a:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80006f4e:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80006f52:	5d                   	pop    %rbp
ffffffff80006f53:	c3                   	ret
ffffffff80006f54:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80006f5b:	00 00 00 00 00 

ffffffff80006f60 <spinlock_try_acquire>:
ffffffff80006f60:	55                   	push   %rbp
ffffffff80006f61:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006f64:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80006f68:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80006f6c:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80006f70:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80006f74:	e8 a7 01 00 00       	call   ffffffff80007120 <atomic_load_u32>
ffffffff80006f79:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80006f7c:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80006f80:	e8 9b 01 00 00       	call   ffffffff80007120 <atomic_load_u32>
ffffffff80006f85:	89 45 e8             	mov    %eax,-0x18(%rbp)
ffffffff80006f88:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80006f8b:	3b 45 ec             	cmp    -0x14(%rbp),%eax
ffffffff80006f8e:	75 41                	jne    ffffffff80006fd1 <spinlock_try_acquire+0x71>
ffffffff80006f90:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80006f94:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80006f97:	ff c0                	inc    %eax
ffffffff80006f99:	89 45 e4             	mov    %eax,-0x1c(%rbp)
ffffffff80006f9c:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80006f9f:	8b 55 e4             	mov    -0x1c(%rbp),%edx
ffffffff80006fa2:	f0 0f b1 11          	lock cmpxchg %edx,(%rcx)
ffffffff80006fa6:	89 c1                	mov    %eax,%ecx
ffffffff80006fa8:	0f 94 c0             	sete   %al
ffffffff80006fab:	88 45 db             	mov    %al,-0x25(%rbp)
ffffffff80006fae:	89 4d dc             	mov    %ecx,-0x24(%rbp)
ffffffff80006fb1:	a8 01                	test   $0x1,%al
ffffffff80006fb3:	75 06                	jne    ffffffff80006fbb <spinlock_try_acquire+0x5b>
ffffffff80006fb5:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80006fb8:	89 45 e8             	mov    %eax,-0x18(%rbp)
ffffffff80006fbb:	8a 45 db             	mov    -0x25(%rbp),%al
ffffffff80006fbe:	24 01                	and    $0x1,%al
ffffffff80006fc0:	88 45 e3             	mov    %al,-0x1d(%rbp)
ffffffff80006fc3:	f6 45 e3 01          	testb  $0x1,-0x1d(%rbp)
ffffffff80006fc7:	74 06                	je     ffffffff80006fcf <spinlock_try_acquire+0x6f>
ffffffff80006fc9:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
ffffffff80006fcd:	eb 06                	jmp    ffffffff80006fd5 <spinlock_try_acquire+0x75>
ffffffff80006fcf:	eb 00                	jmp    ffffffff80006fd1 <spinlock_try_acquire+0x71>
ffffffff80006fd1:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff80006fd5:	8a 45 ff             	mov    -0x1(%rbp),%al
ffffffff80006fd8:	24 01                	and    $0x1,%al
ffffffff80006fda:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80006fde:	5d                   	pop    %rbp
ffffffff80006fdf:	c3                   	ret

ffffffff80006fe0 <spinlock_release_irqrestore>:
ffffffff80006fe0:	55                   	push   %rbp
ffffffff80006fe1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80006fe4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80006fe8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80006fec:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80006ff0:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80006ff4:	e8 e7 fa ff ff       	call   ffffffff80006ae0 <spinlock_release>
ffffffff80006ff9:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80006ffd:	e8 0e fb ff ff       	call   ffffffff80006b10 <spinlock_irq_restore>
ffffffff80007002:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80007006:	5d                   	pop    %rbp
ffffffff80007007:	c3                   	ret
ffffffff80007008:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000700f:	00 

ffffffff80007010 <copy_string>:
ffffffff80007010:	55                   	push   %rbp
ffffffff80007011:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007014:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80007018:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000701c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80007020:	89 55 ec             	mov    %edx,-0x14(%rbp)
ffffffff80007023:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%rbp)
ffffffff8000702a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000702e:	48 63 4d e8          	movslq -0x18(%rbp),%rcx
ffffffff80007032:	0f be 0c 08          	movsbl (%rax,%rcx,1),%ecx
ffffffff80007036:	31 c0                	xor    %eax,%eax
ffffffff80007038:	83 f9 00             	cmp    $0x0,%ecx
ffffffff8000703b:	88 45 e7             	mov    %al,-0x19(%rbp)
ffffffff8000703e:	74 11                	je     ffffffff80007051 <copy_string+0x41>
ffffffff80007040:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80007043:	8b 4d ec             	mov    -0x14(%rbp),%ecx
ffffffff80007046:	83 e9 01             	sub    $0x1,%ecx
ffffffff80007049:	39 c8                	cmp    %ecx,%eax
ffffffff8000704b:	0f 9c c0             	setl   %al
ffffffff8000704e:	88 45 e7             	mov    %al,-0x19(%rbp)
ffffffff80007051:	8a 45 e7             	mov    -0x19(%rbp),%al
ffffffff80007054:	a8 01                	test   $0x1,%al
ffffffff80007056:	75 02                	jne    ffffffff8000705a <copy_string+0x4a>
ffffffff80007058:	eb 21                	jmp    ffffffff8000707b <copy_string+0x6b>
ffffffff8000705a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000705e:	48 63 4d e8          	movslq -0x18(%rbp),%rcx
ffffffff80007062:	8a 14 08             	mov    (%rax,%rcx,1),%dl
ffffffff80007065:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80007069:	48 63 4d e8          	movslq -0x18(%rbp),%rcx
ffffffff8000706d:	88 14 08             	mov    %dl,(%rax,%rcx,1)
ffffffff80007070:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80007073:	83 c0 01             	add    $0x1,%eax
ffffffff80007076:	89 45 e8             	mov    %eax,-0x18(%rbp)
ffffffff80007079:	eb af                	jmp    ffffffff8000702a <copy_string+0x1a>
ffffffff8000707b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000707f:	48 63 4d e8          	movslq -0x18(%rbp),%rcx
ffffffff80007083:	c6 04 08 00          	movb   $0x0,(%rax,%rcx,1)
ffffffff80007087:	48 83 c4 20          	add    $0x20,%rsp
ffffffff8000708b:	5d                   	pop    %rbp
ffffffff8000708c:	c3                   	ret
ffffffff8000708d:	0f 1f 00             	nopl   (%rax)

ffffffff80007090 <spinlock_init>:
ffffffff80007090:	55                   	push   %rbp
ffffffff80007091:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007094:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80007098:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000709c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800070a0:	31 c0                	xor    %eax,%eax
ffffffff800070a2:	31 f6                	xor    %esi,%esi
ffffffff800070a4:	e8 17 00 00 00       	call   ffffffff800070c0 <atomic_store_u32>
ffffffff800070a9:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800070ad:	48 83 c7 04          	add    $0x4,%rdi
ffffffff800070b1:	31 c0                	xor    %eax,%eax
ffffffff800070b3:	31 f6                	xor    %esi,%esi
ffffffff800070b5:	e8 06 00 00 00       	call   ffffffff800070c0 <atomic_store_u32>
ffffffff800070ba:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800070be:	5d                   	pop    %rbp
ffffffff800070bf:	c3                   	ret

ffffffff800070c0 <atomic_store_u32>:
ffffffff800070c0:	55                   	push   %rbp
ffffffff800070c1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800070c4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800070c8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800070cc:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff800070cf:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800070d3:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff800070d6:	89 4d f0             	mov    %ecx,-0x10(%rbp)
ffffffff800070d9:	8b 4d f0             	mov    -0x10(%rbp),%ecx
ffffffff800070dc:	89 08                	mov    %ecx,(%rax)
ffffffff800070de:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800070e2:	5d                   	pop    %rbp
ffffffff800070e3:	c3                   	ret
ffffffff800070e4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800070eb:	00 00 00 00 00 

ffffffff800070f0 <atomic_fetch_add_u32>:
ffffffff800070f0:	55                   	push   %rbp
ffffffff800070f1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800070f4:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff800070f8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800070fc:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff800070ff:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80007103:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80007106:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80007109:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff8000710c:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80007110:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80007113:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80007116:	48 83 c4 18          	add    $0x18,%rsp
ffffffff8000711a:	5d                   	pop    %rbp
ffffffff8000711b:	c3                   	ret
ffffffff8000711c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80007120 <atomic_load_u32>:
ffffffff80007120:	55                   	push   %rbp
ffffffff80007121:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007124:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80007128:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000712c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80007130:	8b 00                	mov    (%rax),%eax
ffffffff80007132:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80007135:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80007138:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000713c:	5d                   	pop    %rbp
ffffffff8000713d:	c3                   	ret
ffffffff8000713e:	66 90                	xchg   %ax,%ax

ffffffff80007140 <cpu_relax>:
ffffffff80007140:	55                   	push   %rbp
ffffffff80007141:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007144:	f3 90                	pause
ffffffff80007146:	5d                   	pop    %rbp
ffffffff80007147:	c3                   	ret
ffffffff80007148:	cc                   	int3
ffffffff80007149:	cc                   	int3
ffffffff8000714a:	cc                   	int3
ffffffff8000714b:	cc                   	int3
ffffffff8000714c:	cc                   	int3
ffffffff8000714d:	cc                   	int3
ffffffff8000714e:	cc                   	int3
ffffffff8000714f:	cc                   	int3

ffffffff80007150 <dma_alloc>:
ffffffff80007150:	55                   	push   %rbp
ffffffff80007151:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007154:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff80007158:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000715c:	89 75 ec             	mov    %esi,-0x14(%rbp)
ffffffff8000715f:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff80007163:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80007168:	74 0a                	je     ffffffff80007174 <dma_alloc+0x24>
ffffffff8000716a:	48 81 7d f0 00 10 00 	cmpq   $0x1000,-0x10(%rbp)
ffffffff80007171:	00 
ffffffff80007172:	76 0d                	jbe    ffffffff80007181 <dma_alloc+0x31>
ffffffff80007174:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000717b:	00 
ffffffff8000717c:	e9 d7 00 00 00       	jmp    ffffffff80007258 <dma_alloc+0x108>
ffffffff80007181:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80007186:	75 0d                	jne    ffffffff80007195 <dma_alloc+0x45>
ffffffff80007188:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000718f:	00 
ffffffff80007190:	e9 c3 00 00 00       	jmp    ffffffff80007258 <dma_alloc+0x108>
ffffffff80007195:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80007198:	83 e0 fe             	and    $0xfffffffe,%eax
ffffffff8000719b:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000719e:	74 0d                	je     ffffffff800071ad <dma_alloc+0x5d>
ffffffff800071a0:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800071a7:	00 
ffffffff800071a8:	e9 ab 00 00 00       	jmp    ffffffff80007258 <dma_alloc+0x108>
ffffffff800071ad:	e8 ce e9 ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff800071b2:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800071b6:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff800071bb:	75 0d                	jne    ffffffff800071ca <dma_alloc+0x7a>
ffffffff800071bd:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800071c4:	00 
ffffffff800071c5:	e9 8e 00 00 00       	jmp    ffffffff80007258 <dma_alloc+0x108>
ffffffff800071ca:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800071ce:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800071d2:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff800071d5:	83 e0 01             	and    $0x1,%eax
ffffffff800071d8:	83 f8 00             	cmp    $0x0,%eax
ffffffff800071db:	74 25                	je     ffffffff80007202 <dma_alloc+0xb2>
ffffffff800071dd:	48 b8 00 00 00 00 01 	movabs $0x100000000,%rax
ffffffff800071e4:	00 00 00 
ffffffff800071e7:	48 39 45 d0          	cmp    %rax,-0x30(%rbp)
ffffffff800071eb:	72 13                	jb     ffffffff80007200 <dma_alloc+0xb0>
ffffffff800071ed:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff800071f1:	e8 4a ed ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff800071f6:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800071fd:	00 
ffffffff800071fe:	eb 58                	jmp    ffffffff80007258 <dma_alloc+0x108>
ffffffff80007200:	eb 00                	jmp    ffffffff80007202 <dma_alloc+0xb2>
ffffffff80007202:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80007206:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000720a:	48 89 08             	mov    %rcx,(%rax)
ffffffff8000720d:	48 8b 05 8c 6f 00 00 	mov    0x6f8c(%rip),%rax        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007214:	48 03 45 d0          	add    -0x30(%rbp),%rax
ffffffff80007218:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff8000721c:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80007220:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80007224:	48 c7 45 b8 00 00 00 	movq   $0x0,-0x48(%rbp)
ffffffff8000722b:	00 
ffffffff8000722c:	48 81 7d b8 00 10 00 	cmpq   $0x1000,-0x48(%rbp)
ffffffff80007233:	00 
ffffffff80007234:	73 1a                	jae    ffffffff80007250 <dma_alloc+0x100>
ffffffff80007236:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000723a:	48 8b 4d b8          	mov    -0x48(%rbp),%rcx
ffffffff8000723e:	c6 04 08 00          	movb   $0x0,(%rax,%rcx,1)
ffffffff80007242:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80007246:	48 83 c0 01          	add    $0x1,%rax
ffffffff8000724a:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff8000724e:	eb dc                	jmp    ffffffff8000722c <dma_alloc+0xdc>
ffffffff80007250:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80007254:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80007258:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000725c:	48 83 c4 50          	add    $0x50,%rsp
ffffffff80007260:	5d                   	pop    %rbp
ffffffff80007261:	c3                   	ret
ffffffff80007262:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80007269:	1f 84 00 00 00 00 00 

ffffffff80007270 <dma_free>:
ffffffff80007270:	55                   	push   %rbp
ffffffff80007271:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007274:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80007278:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000727c:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80007280:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80007285:	74 11                	je     ffffffff80007298 <dma_free+0x28>
ffffffff80007287:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff8000728c:	74 0a                	je     ffffffff80007298 <dma_free+0x28>
ffffffff8000728e:	48 81 7d f0 00 10 00 	cmpq   $0x1000,-0x10(%rbp)
ffffffff80007295:	00 
ffffffff80007296:	76 0e                	jbe    ffffffff800072a6 <dma_free+0x36>
ffffffff80007298:	48 c7 c7 ee b4 00 80 	mov    $0xffffffff8000b4ee,%rdi
ffffffff8000729f:	e8 8c 91 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800072a4:	eb fe                	jmp    ffffffff800072a4 <dma_free+0x34>
ffffffff800072a6:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800072aa:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800072ae:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800072b2:	48 8b 0d e7 6e 00 00 	mov    0x6ee7(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff800072b9:	48 39 c8             	cmp    %rcx,%rax
ffffffff800072bc:	73 0e                	jae    ffffffff800072cc <dma_free+0x5c>
ffffffff800072be:	48 c7 c7 22 b3 00 80 	mov    $0xffffffff8000b322,%rdi
ffffffff800072c5:	e8 66 91 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800072ca:	eb fe                	jmp    ffffffff800072ca <dma_free+0x5a>
ffffffff800072cc:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800072d0:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff800072d6:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800072da:	74 0e                	je     ffffffff800072ea <dma_free+0x7a>
ffffffff800072dc:	48 c7 c7 42 be 00 80 	mov    $0xffffffff8000be42,%rdi
ffffffff800072e3:	e8 48 91 ff ff       	call   ffffffff80000430 <print_serial>
ffffffff800072e8:	eb fe                	jmp    ffffffff800072e8 <dma_free+0x78>
ffffffff800072ea:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800072ee:	48 8b 0d ab 6e 00 00 	mov    0x6eab(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff800072f5:	48 29 c8             	sub    %rcx,%rax
ffffffff800072f8:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800072fc:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80007300:	e8 3b ec ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff80007305:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80007309:	5d                   	pop    %rbp
ffffffff8000730a:	c3                   	ret
ffffffff8000730b:	cc                   	int3
ffffffff8000730c:	cc                   	int3
ffffffff8000730d:	cc                   	int3
ffffffff8000730e:	cc                   	int3
ffffffff8000730f:	cc                   	int3

ffffffff80007310 <paging_init>:
ffffffff80007310:	55                   	push   %rbp
ffffffff80007311:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007314:	50                   	push   %rax
ffffffff80007315:	0f 20 d8             	mov    %cr3,%rax
ffffffff80007318:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000731c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80007320:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff80007327:	ff 0f 00 
ffffffff8000732a:	48 21 c8             	and    %rcx,%rax
ffffffff8000732d:	48 89 05 dc 77 33 00 	mov    %rax,0x3377dc(%rip)        # ffffffff8033eb10 <kernel_pml4_phys>
ffffffff80007334:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80007338:	5d                   	pop    %rbp
ffffffff80007339:	c3                   	ret
ffffffff8000733a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

ffffffff80007340 <paging_create_pml4>:
ffffffff80007340:	55                   	push   %rbp
ffffffff80007341:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007344:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80007348:	48 8b 05 c1 77 33 00 	mov    0x3377c1(%rip),%rax        # ffffffff8033eb10 <kernel_pml4_phys>
ffffffff8000734f:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007353:	75 0a                	jne    ffffffff8000735f <paging_create_pml4+0x1f>
ffffffff80007355:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff8000735c:	00 
ffffffff8000735d:	eb 7c                	jmp    ffffffff800073db <paging_create_pml4+0x9b>
ffffffff8000735f:	e8 1c e8 ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80007364:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80007368:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff8000736d:	75 0a                	jne    ffffffff80007379 <paging_create_pml4+0x39>
ffffffff8000736f:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007376:	00 
ffffffff80007377:	eb 62                	jmp    ffffffff800073db <paging_create_pml4+0x9b>
ffffffff80007379:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000737d:	48 8b 0d 1c 6e 00 00 	mov    0x6e1c(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007384:	48 01 c8             	add    %rcx,%rax
ffffffff80007387:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000738b:	48 8b 05 7e 77 33 00 	mov    0x33777e(%rip),%rax        # ffffffff8033eb10 <kernel_pml4_phys>
ffffffff80007392:	48 8b 0d 07 6e 00 00 	mov    0x6e07(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007399:	48 01 c8             	add    %rcx,%rax
ffffffff8000739c:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800073a0:	c7 45 dc 00 01 00 00 	movl   $0x100,-0x24(%rbp)
ffffffff800073a7:	81 7d dc 00 02 00 00 	cmpl   $0x200,-0x24(%rbp)
ffffffff800073ae:	7d 23                	jge    ffffffff800073d3 <paging_create_pml4+0x93>
ffffffff800073b0:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800073b4:	48 63 4d dc          	movslq -0x24(%rbp),%rcx
ffffffff800073b8:	48 8b 14 c8          	mov    (%rax,%rcx,8),%rdx
ffffffff800073bc:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800073c0:	48 63 4d dc          	movslq -0x24(%rbp),%rcx
ffffffff800073c4:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff800073c8:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800073cb:	83 c0 01             	add    $0x1,%eax
ffffffff800073ce:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff800073d1:	eb d4                	jmp    ffffffff800073a7 <paging_create_pml4+0x67>
ffffffff800073d3:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800073d7:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800073db:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800073df:	48 83 c4 30          	add    $0x30,%rsp
ffffffff800073e3:	5d                   	pop    %rbp
ffffffff800073e4:	c3                   	ret
ffffffff800073e5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff800073ec:	00 00 00 00 

ffffffff800073f0 <paging_destroy_pml4>:
ffffffff800073f0:	55                   	push   %rbp
ffffffff800073f1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800073f4:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff800073f8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800073fc:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80007401:	75 05                	jne    ffffffff80007408 <paging_destroy_pml4+0x18>
ffffffff80007403:	e9 77 01 00 00       	jmp    ffffffff8000757f <paging_destroy_pml4+0x18f>
ffffffff80007408:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000740c:	48 8b 0d 8d 6d 00 00 	mov    0x6d8d(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007413:	48 01 c8             	add    %rcx,%rax
ffffffff80007416:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff8000741a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%rbp)
ffffffff80007421:	81 7d ec 00 01 00 00 	cmpl   $0x100,-0x14(%rbp)
ffffffff80007428:	0f 8d 48 01 00 00    	jge    ffffffff80007576 <paging_destroy_pml4+0x186>
ffffffff8000742e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80007432:	48 63 4d ec          	movslq -0x14(%rbp),%rcx
ffffffff80007436:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff8000743a:	48 83 e0 01          	and    $0x1,%rax
ffffffff8000743e:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007442:	0f 84 1e 01 00 00    	je     ffffffff80007566 <paging_destroy_pml4+0x176>
ffffffff80007448:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000744c:	48 63 4d ec          	movslq -0x14(%rbp),%rcx
ffffffff80007450:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007454:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff8000745b:	ff 0f 00 
ffffffff8000745e:	48 21 c8             	and    %rcx,%rax
ffffffff80007461:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80007465:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80007469:	48 8b 0d 30 6d 00 00 	mov    0x6d30(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007470:	48 01 c8             	add    %rcx,%rax
ffffffff80007473:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80007477:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%rbp)
ffffffff8000747e:	81 7d d4 00 02 00 00 	cmpl   $0x200,-0x2c(%rbp)
ffffffff80007485:	0f 8d d2 00 00 00    	jge    ffffffff8000755d <paging_destroy_pml4+0x16d>
ffffffff8000748b:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000748f:	48 63 4d d4          	movslq -0x2c(%rbp),%rcx
ffffffff80007493:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007497:	48 83 e0 01          	and    $0x1,%rax
ffffffff8000749b:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff8000749f:	0f 84 a8 00 00 00    	je     ffffffff8000754d <paging_destroy_pml4+0x15d>
ffffffff800074a5:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800074a9:	48 63 4d d4          	movslq -0x2c(%rbp),%rcx
ffffffff800074ad:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800074b1:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff800074b8:	ff 0f 00 
ffffffff800074bb:	48 21 c8             	and    %rcx,%rax
ffffffff800074be:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff800074c2:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800074c6:	48 8b 0d d3 6c 00 00 	mov    0x6cd3(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff800074cd:	48 01 c8             	add    %rcx,%rax
ffffffff800074d0:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff800074d4:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%rbp)
ffffffff800074db:	81 7d bc 00 02 00 00 	cmpl   $0x200,-0x44(%rbp)
ffffffff800074e2:	7d 60                	jge    ffffffff80007544 <paging_destroy_pml4+0x154>
ffffffff800074e4:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800074e8:	48 63 4d bc          	movslq -0x44(%rbp),%rcx
ffffffff800074ec:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800074f0:	48 83 e0 01          	and    $0x1,%rax
ffffffff800074f4:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800074f8:	74 3d                	je     ffffffff80007537 <paging_destroy_pml4+0x147>
ffffffff800074fa:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800074fe:	48 63 4d bc          	movslq -0x44(%rbp),%rcx
ffffffff80007502:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007506:	48 25 80 00 00 00    	and    $0x80,%rax
ffffffff8000750c:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007510:	75 23                	jne    ffffffff80007535 <paging_destroy_pml4+0x145>
ffffffff80007512:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
ffffffff80007516:	48 63 55 bc          	movslq -0x44(%rbp),%rdx
ffffffff8000751a:	48 b8 00 f0 ff ff ff 	movabs $0xffffffffff000,%rax
ffffffff80007521:	ff 0f 00 
ffffffff80007524:	48 23 04 d1          	and    (%rcx,%rdx,8),%rax
ffffffff80007528:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff8000752c:	48 8b 7d b0          	mov    -0x50(%rbp),%rdi
ffffffff80007530:	e8 0b ea ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff80007535:	eb 00                	jmp    ffffffff80007537 <paging_destroy_pml4+0x147>
ffffffff80007537:	eb 00                	jmp    ffffffff80007539 <paging_destroy_pml4+0x149>
ffffffff80007539:	8b 45 bc             	mov    -0x44(%rbp),%eax
ffffffff8000753c:	83 c0 01             	add    $0x1,%eax
ffffffff8000753f:	89 45 bc             	mov    %eax,-0x44(%rbp)
ffffffff80007542:	eb 97                	jmp    ffffffff800074db <paging_destroy_pml4+0xeb>
ffffffff80007544:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff80007548:	e8 f3 e9 ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff8000754d:	eb 00                	jmp    ffffffff8000754f <paging_destroy_pml4+0x15f>
ffffffff8000754f:	8b 45 d4             	mov    -0x2c(%rbp),%eax
ffffffff80007552:	83 c0 01             	add    $0x1,%eax
ffffffff80007555:	89 45 d4             	mov    %eax,-0x2c(%rbp)
ffffffff80007558:	e9 21 ff ff ff       	jmp    ffffffff8000747e <paging_destroy_pml4+0x8e>
ffffffff8000755d:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80007561:	e8 da e9 ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff80007566:	eb 00                	jmp    ffffffff80007568 <paging_destroy_pml4+0x178>
ffffffff80007568:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff8000756b:	83 c0 01             	add    $0x1,%eax
ffffffff8000756e:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80007571:	e9 ab fe ff ff       	jmp    ffffffff80007421 <paging_destroy_pml4+0x31>
ffffffff80007576:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000757a:	e8 c1 e9 ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff8000757f:	48 83 c4 50          	add    $0x50,%rsp
ffffffff80007583:	5d                   	pop    %rbp
ffffffff80007584:	c3                   	ret
ffffffff80007585:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000758c:	00 00 00 00 

ffffffff80007590 <paging_map>:
ffffffff80007590:	55                   	push   %rbp
ffffffff80007591:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007594:	48 81 ec c0 00 00 00 	sub    $0xc0,%rsp
ffffffff8000759b:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000759f:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff800075a3:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff800075a7:	89 4d dc             	mov    %ecx,-0x24(%rbp)
ffffffff800075aa:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800075af:	74 2f                	je     ffffffff800075e0 <paging_map+0x50>
ffffffff800075b1:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff800075b5:	e8 76 03 00 00       	call   ffffffff80007930 <is_canonical_address>
ffffffff800075ba:	a8 01                	test   $0x1,%al
ffffffff800075bc:	75 02                	jne    ffffffff800075c0 <paging_map+0x30>
ffffffff800075be:	eb 20                	jmp    ffffffff800075e0 <paging_map+0x50>
ffffffff800075c0:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800075c4:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff800075ca:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800075ce:	75 10                	jne    ffffffff800075e0 <paging_map+0x50>
ffffffff800075d0:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800075d4:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff800075da:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800075de:	74 0c                	je     ffffffff800075ec <paging_map+0x5c>
ffffffff800075e0:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff800075e7:	e9 33 03 00 00       	jmp    ffffffff8000791f <paging_map+0x38f>
ffffffff800075ec:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800075ef:	83 e0 08             	and    $0x8,%eax
ffffffff800075f2:	83 f8 00             	cmp    $0x0,%eax
ffffffff800075f5:	74 19                	je     ffffffff80007610 <paging_map+0x80>
ffffffff800075f7:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff800075fb:	e8 70 03 00 00       	call   ffffffff80007970 <is_user_address>
ffffffff80007600:	a8 01                	test   $0x1,%al
ffffffff80007602:	75 0c                	jne    ffffffff80007610 <paging_map+0x80>
ffffffff80007604:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff8000760b:	e9 0f 03 00 00       	jmp    ffffffff8000791f <paging_map+0x38f>
ffffffff80007610:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007614:	48 c1 e8 27          	shr    $0x27,%rax
ffffffff80007618:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff8000761d:	66 89 45 da          	mov    %ax,-0x26(%rbp)
ffffffff80007621:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007625:	48 c1 e8 1e          	shr    $0x1e,%rax
ffffffff80007629:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff8000762e:	66 89 45 d8          	mov    %ax,-0x28(%rbp)
ffffffff80007632:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80007635:	c1 e8 15             	shr    $0x15,%eax
ffffffff80007638:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff8000763d:	66 89 45 d6          	mov    %ax,-0x2a(%rbp)
ffffffff80007641:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80007644:	c1 e8 0c             	shr    $0xc,%eax
ffffffff80007647:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff8000764c:	66 89 45 d4          	mov    %ax,-0x2c(%rbp)
ffffffff80007650:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80007654:	48 8b 0d 45 6b 00 00 	mov    0x6b45(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff8000765b:	48 01 c8             	add    %rcx,%rax
ffffffff8000765e:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80007662:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80007666:	0f b7 4d da          	movzwl -0x26(%rbp),%ecx
ffffffff8000766a:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff8000766e:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007672:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007676:	75 75                	jne    ffffffff800076ed <paging_map+0x15d>
ffffffff80007678:	e8 03 e5 ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff8000767d:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80007681:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff80007686:	75 0c                	jne    ffffffff80007694 <paging_map+0x104>
ffffffff80007688:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff8000768f:	e9 8b 02 00 00       	jmp    ffffffff8000791f <paging_map+0x38f>
ffffffff80007694:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80007698:	48 8b 0d 01 6b 00 00 	mov    0x6b01(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff8000769f:	48 01 c8             	add    %rcx,%rax
ffffffff800076a2:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff800076a6:	c7 45 b4 00 00 00 00 	movl   $0x0,-0x4c(%rbp)
ffffffff800076ad:	81 7d b4 00 02 00 00 	cmpl   $0x200,-0x4c(%rbp)
ffffffff800076b4:	7d 1b                	jge    ffffffff800076d1 <paging_map+0x141>
ffffffff800076b6:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff800076ba:	48 63 4d b4          	movslq -0x4c(%rbp),%rcx
ffffffff800076be:	48 c7 04 c8 00 00 00 	movq   $0x0,(%rax,%rcx,8)
ffffffff800076c5:	00 
ffffffff800076c6:	8b 45 b4             	mov    -0x4c(%rbp),%eax
ffffffff800076c9:	83 c0 01             	add    $0x1,%eax
ffffffff800076cc:	89 45 b4             	mov    %eax,-0x4c(%rbp)
ffffffff800076cf:	eb dc                	jmp    ffffffff800076ad <paging_map+0x11d>
ffffffff800076d1:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
ffffffff800076d5:	48 83 ca 01          	or     $0x1,%rdx
ffffffff800076d9:	48 83 ca 02          	or     $0x2,%rdx
ffffffff800076dd:	48 83 ca 04          	or     $0x4,%rdx
ffffffff800076e1:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800076e5:	0f b7 4d da          	movzwl -0x26(%rbp),%ecx
ffffffff800076e9:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff800076ed:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800076f1:	0f b7 4d da          	movzwl -0x26(%rbp),%ecx
ffffffff800076f5:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800076f9:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff80007700:	ff 0f 00 
ffffffff80007703:	48 21 c8             	and    %rcx,%rax
ffffffff80007706:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff8000770a:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000770e:	48 8b 0d 8b 6a 00 00 	mov    0x6a8b(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007715:	48 01 c8             	add    %rcx,%rax
ffffffff80007718:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff8000771c:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80007720:	0f b7 4d d8          	movzwl -0x28(%rbp),%ecx
ffffffff80007724:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007728:	48 83 e0 01          	and    $0x1,%rax
ffffffff8000772c:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007730:	75 75                	jne    ffffffff800077a7 <paging_map+0x217>
ffffffff80007732:	e8 49 e4 ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80007737:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff8000773b:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff80007740:	75 0c                	jne    ffffffff8000774e <paging_map+0x1be>
ffffffff80007742:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff80007749:	e9 d1 01 00 00       	jmp    ffffffff8000791f <paging_map+0x38f>
ffffffff8000774e:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80007752:	48 8b 0d 47 6a 00 00 	mov    0x6a47(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007759:	48 01 c8             	add    %rcx,%rax
ffffffff8000775c:	48 89 45 90          	mov    %rax,-0x70(%rbp)
ffffffff80007760:	c7 45 8c 00 00 00 00 	movl   $0x0,-0x74(%rbp)
ffffffff80007767:	81 7d 8c 00 02 00 00 	cmpl   $0x200,-0x74(%rbp)
ffffffff8000776e:	7d 1b                	jge    ffffffff8000778b <paging_map+0x1fb>
ffffffff80007770:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff80007774:	48 63 4d 8c          	movslq -0x74(%rbp),%rcx
ffffffff80007778:	48 c7 04 c8 00 00 00 	movq   $0x0,(%rax,%rcx,8)
ffffffff8000777f:	00 
ffffffff80007780:	8b 45 8c             	mov    -0x74(%rbp),%eax
ffffffff80007783:	83 c0 01             	add    $0x1,%eax
ffffffff80007786:	89 45 8c             	mov    %eax,-0x74(%rbp)
ffffffff80007789:	eb dc                	jmp    ffffffff80007767 <paging_map+0x1d7>
ffffffff8000778b:	48 8b 55 98          	mov    -0x68(%rbp),%rdx
ffffffff8000778f:	48 83 ca 01          	or     $0x1,%rdx
ffffffff80007793:	48 83 ca 02          	or     $0x2,%rdx
ffffffff80007797:	48 83 ca 04          	or     $0x4,%rdx
ffffffff8000779b:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff8000779f:	0f b7 4d d8          	movzwl -0x28(%rbp),%ecx
ffffffff800077a3:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff800077a7:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800077ab:	0f b7 4d d8          	movzwl -0x28(%rbp),%ecx
ffffffff800077af:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800077b3:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff800077ba:	ff 0f 00 
ffffffff800077bd:	48 21 c8             	and    %rcx,%rax
ffffffff800077c0:	48 89 45 80          	mov    %rax,-0x80(%rbp)
ffffffff800077c4:	48 8b 45 80          	mov    -0x80(%rbp),%rax
ffffffff800077c8:	48 8b 0d d1 69 00 00 	mov    0x69d1(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff800077cf:	48 01 c8             	add    %rcx,%rax
ffffffff800077d2:	48 89 85 78 ff ff ff 	mov    %rax,-0x88(%rbp)
ffffffff800077d9:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff800077e0:	0f b7 4d d6          	movzwl -0x2a(%rbp),%ecx
ffffffff800077e4:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800077e8:	48 83 e0 01          	and    $0x1,%rax
ffffffff800077ec:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800077f0:	0f 85 99 00 00 00    	jne    ffffffff8000788f <paging_map+0x2ff>
ffffffff800077f6:	e8 85 e3 ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff800077fb:	48 89 85 70 ff ff ff 	mov    %rax,-0x90(%rbp)
ffffffff80007802:	48 83 bd 70 ff ff ff 	cmpq   $0x0,-0x90(%rbp)
ffffffff80007809:	00 
ffffffff8000780a:	75 0c                	jne    ffffffff80007818 <paging_map+0x288>
ffffffff8000780c:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff80007813:	e9 07 01 00 00       	jmp    ffffffff8000791f <paging_map+0x38f>
ffffffff80007818:	48 8b 85 70 ff ff ff 	mov    -0x90(%rbp),%rax
ffffffff8000781f:	48 8b 0d 7a 69 00 00 	mov    0x697a(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007826:	48 01 c8             	add    %rcx,%rax
ffffffff80007829:	48 89 85 68 ff ff ff 	mov    %rax,-0x98(%rbp)
ffffffff80007830:	c7 85 64 ff ff ff 00 	movl   $0x0,-0x9c(%rbp)
ffffffff80007837:	00 00 00 
ffffffff8000783a:	81 bd 64 ff ff ff 00 	cmpl   $0x200,-0x9c(%rbp)
ffffffff80007841:	02 00 00 
ffffffff80007844:	7d 27                	jge    ffffffff8000786d <paging_map+0x2dd>
ffffffff80007846:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
ffffffff8000784d:	48 63 8d 64 ff ff ff 	movslq -0x9c(%rbp),%rcx
ffffffff80007854:	48 c7 04 c8 00 00 00 	movq   $0x0,(%rax,%rcx,8)
ffffffff8000785b:	00 
ffffffff8000785c:	8b 85 64 ff ff ff    	mov    -0x9c(%rbp),%eax
ffffffff80007862:	83 c0 01             	add    $0x1,%eax
ffffffff80007865:	89 85 64 ff ff ff    	mov    %eax,-0x9c(%rbp)
ffffffff8000786b:	eb cd                	jmp    ffffffff8000783a <paging_map+0x2aa>
ffffffff8000786d:	48 8b 95 70 ff ff ff 	mov    -0x90(%rbp),%rdx
ffffffff80007874:	48 83 ca 01          	or     $0x1,%rdx
ffffffff80007878:	48 83 ca 02          	or     $0x2,%rdx
ffffffff8000787c:	48 83 ca 04          	or     $0x4,%rdx
ffffffff80007880:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80007887:	0f b7 4d d6          	movzwl -0x2a(%rbp),%ecx
ffffffff8000788b:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff8000788f:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80007896:	0f b7 4d d6          	movzwl -0x2a(%rbp),%ecx
ffffffff8000789a:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff8000789e:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff800078a5:	ff 0f 00 
ffffffff800078a8:	48 21 c8             	and    %rcx,%rax
ffffffff800078ab:	48 89 85 58 ff ff ff 	mov    %rax,-0xa8(%rbp)
ffffffff800078b2:	48 8b 85 58 ff ff ff 	mov    -0xa8(%rbp),%rax
ffffffff800078b9:	48 8b 0d e0 68 00 00 	mov    0x68e0(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff800078c0:	48 01 c8             	add    %rcx,%rax
ffffffff800078c3:	48 89 85 50 ff ff ff 	mov    %rax,-0xb0(%rbp)
ffffffff800078ca:	48 8b 85 50 ff ff ff 	mov    -0xb0(%rbp),%rax
ffffffff800078d1:	0f b7 4d d4          	movzwl -0x2c(%rbp),%ecx
ffffffff800078d5:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800078d9:	48 83 e0 01          	and    $0x1,%rax
ffffffff800078dd:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800078e1:	74 09                	je     ffffffff800078ec <paging_map+0x35c>
ffffffff800078e3:	c7 45 fc fc ff ff ff 	movl   $0xfffffffc,-0x4(%rbp)
ffffffff800078ea:	eb 33                	jmp    ffffffff8000791f <paging_map+0x38f>
ffffffff800078ec:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800078f0:	48 89 85 48 ff ff ff 	mov    %rax,-0xb8(%rbp)
ffffffff800078f7:	8b 7d dc             	mov    -0x24(%rbp),%edi
ffffffff800078fa:	e8 b1 00 00 00       	call   ffffffff800079b0 <convert_flags>
ffffffff800078ff:	48 8b 95 48 ff ff ff 	mov    -0xb8(%rbp),%rdx
ffffffff80007906:	48 09 c2             	or     %rax,%rdx
ffffffff80007909:	48 8b 85 50 ff ff ff 	mov    -0xb0(%rbp),%rax
ffffffff80007910:	0f b7 4d d4          	movzwl -0x2c(%rbp),%ecx
ffffffff80007914:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff80007918:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff8000791f:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80007922:	48 81 c4 c0 00 00 00 	add    $0xc0,%rsp
ffffffff80007929:	5d                   	pop    %rbp
ffffffff8000792a:	c3                   	ret
ffffffff8000792b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

ffffffff80007930 <is_canonical_address>:
ffffffff80007930:	55                   	push   %rbp
ffffffff80007931:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007934:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80007938:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000793c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80007940:	e8 2b 00 00 00       	call   ffffffff80007970 <is_user_address>
ffffffff80007945:	88 c1                	mov    %al,%cl
ffffffff80007947:	b0 01                	mov    $0x1,%al
ffffffff80007949:	f6 c1 01             	test   $0x1,%cl
ffffffff8000794c:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff8000794f:	75 0c                	jne    ffffffff8000795d <is_canonical_address+0x2d>
ffffffff80007951:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80007955:	e8 e6 04 00 00       	call   ffffffff80007e40 <is_kernel_address>
ffffffff8000795a:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff8000795d:	8a 45 f7             	mov    -0x9(%rbp),%al
ffffffff80007960:	24 01                	and    $0x1,%al
ffffffff80007962:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80007966:	5d                   	pop    %rbp
ffffffff80007967:	c3                   	ret
ffffffff80007968:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000796f:	00 

ffffffff80007970 <is_user_address>:
ffffffff80007970:	55                   	push   %rbp
ffffffff80007971:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007974:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80007978:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000797c:	31 c0                	xor    %eax,%eax
ffffffff8000797e:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80007983:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80007986:	72 14                	jb     ffffffff8000799c <is_user_address+0x2c>
ffffffff80007988:	48 b8 ff ff ff ff ff 	movabs $0x7fffffffffff,%rax
ffffffff8000798f:	7f 00 00 
ffffffff80007992:	48 39 45 f8          	cmp    %rax,-0x8(%rbp)
ffffffff80007996:	0f 96 c0             	setbe  %al
ffffffff80007999:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff8000799c:	8a 45 f7             	mov    -0x9(%rbp),%al
ffffffff8000799f:	24 01                	and    $0x1,%al
ffffffff800079a1:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800079a5:	5d                   	pop    %rbp
ffffffff800079a6:	c3                   	ret
ffffffff800079a7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
ffffffff800079ae:	00 00 

ffffffff800079b0 <convert_flags>:
ffffffff800079b0:	55                   	push   %rbp
ffffffff800079b1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800079b4:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff800079b8:	89 7d f4             	mov    %edi,-0xc(%rbp)
ffffffff800079bb:	83 7d f4 00          	cmpl   $0x0,-0xc(%rbp)
ffffffff800079bf:	75 0a                	jne    ffffffff800079cb <convert_flags+0x1b>
ffffffff800079c1:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800079c8:	00 
ffffffff800079c9:	eb 5b                	jmp    ffffffff80007a26 <convert_flags+0x76>
ffffffff800079cb:	48 c7 45 e8 01 00 00 	movq   $0x1,-0x18(%rbp)
ffffffff800079d2:	00 
ffffffff800079d3:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800079d6:	83 e0 02             	and    $0x2,%eax
ffffffff800079d9:	83 f8 00             	cmp    $0x0,%eax
ffffffff800079dc:	74 0c                	je     ffffffff800079ea <convert_flags+0x3a>
ffffffff800079de:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800079e2:	48 83 c8 02          	or     $0x2,%rax
ffffffff800079e6:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800079ea:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff800079ed:	83 e0 08             	and    $0x8,%eax
ffffffff800079f0:	83 f8 00             	cmp    $0x0,%eax
ffffffff800079f3:	74 0c                	je     ffffffff80007a01 <convert_flags+0x51>
ffffffff800079f5:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800079f9:	48 83 c8 04          	or     $0x4,%rax
ffffffff800079fd:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80007a01:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80007a04:	83 e0 04             	and    $0x4,%eax
ffffffff80007a07:	83 f8 00             	cmp    $0x0,%eax
ffffffff80007a0a:	75 12                	jne    ffffffff80007a1e <convert_flags+0x6e>
ffffffff80007a0c:	48 b8 00 00 00 00 00 	movabs $0x8000000000000000,%rax
ffffffff80007a13:	00 00 80 
ffffffff80007a16:	48 0b 45 e8          	or     -0x18(%rbp),%rax
ffffffff80007a1a:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80007a1e:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007a22:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80007a26:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80007a2a:	48 83 c4 18          	add    $0x18,%rsp
ffffffff80007a2e:	5d                   	pop    %rbp
ffffffff80007a2f:	c3                   	ret

ffffffff80007a30 <paging_unmap>:
ffffffff80007a30:	55                   	push   %rbp
ffffffff80007a31:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007a34:	48 83 ec 60          	sub    $0x60,%rsp
ffffffff80007a38:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80007a3c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80007a40:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80007a45:	74 1f                	je     ffffffff80007a66 <paging_unmap+0x36>
ffffffff80007a47:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80007a4b:	e8 e0 fe ff ff       	call   ffffffff80007930 <is_canonical_address>
ffffffff80007a50:	a8 01                	test   $0x1,%al
ffffffff80007a52:	75 02                	jne    ffffffff80007a56 <paging_unmap+0x26>
ffffffff80007a54:	eb 10                	jmp    ffffffff80007a66 <paging_unmap+0x36>
ffffffff80007a56:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007a5a:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80007a60:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007a64:	74 0c                	je     ffffffff80007a72 <paging_unmap+0x42>
ffffffff80007a66:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff80007a6d:	e9 78 01 00 00       	jmp    ffffffff80007bea <paging_unmap+0x1ba>
ffffffff80007a72:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007a76:	48 c1 e8 27          	shr    $0x27,%rax
ffffffff80007a7a:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff80007a7f:	66 89 45 e6          	mov    %ax,-0x1a(%rbp)
ffffffff80007a83:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007a87:	48 c1 e8 1e          	shr    $0x1e,%rax
ffffffff80007a8b:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff80007a90:	66 89 45 e4          	mov    %ax,-0x1c(%rbp)
ffffffff80007a94:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80007a97:	c1 e8 15             	shr    $0x15,%eax
ffffffff80007a9a:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff80007a9f:	66 89 45 e2          	mov    %ax,-0x1e(%rbp)
ffffffff80007aa3:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80007aa6:	c1 e8 0c             	shr    $0xc,%eax
ffffffff80007aa9:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff80007aae:	66 89 45 e0          	mov    %ax,-0x20(%rbp)
ffffffff80007ab2:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80007ab6:	48 8b 0d e3 66 00 00 	mov    0x66e3(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007abd:	48 01 c8             	add    %rcx,%rax
ffffffff80007ac0:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80007ac4:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80007ac8:	0f b7 4d e6          	movzwl -0x1a(%rbp),%ecx
ffffffff80007acc:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007ad0:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007ad4:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007ad8:	75 0c                	jne    ffffffff80007ae6 <paging_unmap+0xb6>
ffffffff80007ada:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff80007ae1:	e9 04 01 00 00       	jmp    ffffffff80007bea <paging_unmap+0x1ba>
ffffffff80007ae6:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80007aea:	0f b7 4d e6          	movzwl -0x1a(%rbp),%ecx
ffffffff80007aee:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007af2:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff80007af9:	ff 0f 00 
ffffffff80007afc:	48 21 c8             	and    %rcx,%rax
ffffffff80007aff:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80007b03:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80007b07:	48 8b 0d 92 66 00 00 	mov    0x6692(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007b0e:	48 01 c8             	add    %rcx,%rax
ffffffff80007b11:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80007b15:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80007b19:	0f b7 4d e4          	movzwl -0x1c(%rbp),%ecx
ffffffff80007b1d:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007b21:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007b25:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007b29:	75 0c                	jne    ffffffff80007b37 <paging_unmap+0x107>
ffffffff80007b2b:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff80007b32:	e9 b3 00 00 00       	jmp    ffffffff80007bea <paging_unmap+0x1ba>
ffffffff80007b37:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80007b3b:	0f b7 4d e4          	movzwl -0x1c(%rbp),%ecx
ffffffff80007b3f:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007b43:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff80007b4a:	ff 0f 00 
ffffffff80007b4d:	48 21 c8             	and    %rcx,%rax
ffffffff80007b50:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80007b54:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80007b58:	48 8b 0d 41 66 00 00 	mov    0x6641(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007b5f:	48 01 c8             	add    %rcx,%rax
ffffffff80007b62:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80007b66:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80007b6a:	0f b7 4d e2          	movzwl -0x1e(%rbp),%ecx
ffffffff80007b6e:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007b72:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007b76:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007b7a:	75 09                	jne    ffffffff80007b85 <paging_unmap+0x155>
ffffffff80007b7c:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff80007b83:	eb 65                	jmp    ffffffff80007bea <paging_unmap+0x1ba>
ffffffff80007b85:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80007b89:	0f b7 4d e2          	movzwl -0x1e(%rbp),%ecx
ffffffff80007b8d:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007b91:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff80007b98:	ff 0f 00 
ffffffff80007b9b:	48 21 c8             	and    %rcx,%rax
ffffffff80007b9e:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80007ba2:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff80007ba6:	48 8b 0d f3 65 00 00 	mov    0x65f3(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007bad:	48 01 c8             	add    %rcx,%rax
ffffffff80007bb0:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff80007bb4:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80007bb8:	0f b7 4d e0          	movzwl -0x20(%rbp),%ecx
ffffffff80007bbc:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007bc0:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007bc4:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007bc8:	75 09                	jne    ffffffff80007bd3 <paging_unmap+0x1a3>
ffffffff80007bca:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff80007bd1:	eb 17                	jmp    ffffffff80007bea <paging_unmap+0x1ba>
ffffffff80007bd3:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80007bd7:	0f b7 4d e0          	movzwl -0x20(%rbp),%ecx
ffffffff80007bdb:	48 c7 04 c8 00 00 00 	movq   $0x0,(%rax,%rcx,8)
ffffffff80007be2:	00 
ffffffff80007be3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80007bea:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80007bed:	48 83 c4 60          	add    $0x60,%rsp
ffffffff80007bf1:	5d                   	pop    %rbp
ffffffff80007bf2:	c3                   	ret
ffffffff80007bf3:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80007bfa:	84 00 00 00 00 00 

ffffffff80007c00 <paging_get_phys>:
ffffffff80007c00:	55                   	push   %rbp
ffffffff80007c01:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007c04:	48 81 ec 80 00 00 00 	sub    $0x80,%rsp
ffffffff80007c0b:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80007c0f:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80007c13:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80007c18:	74 0d                	je     ffffffff80007c27 <paging_get_phys+0x27>
ffffffff80007c1a:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80007c1e:	e8 0d fd ff ff       	call   ffffffff80007930 <is_canonical_address>
ffffffff80007c23:	a8 01                	test   $0x1,%al
ffffffff80007c25:	75 0d                	jne    ffffffff80007c34 <paging_get_phys+0x34>
ffffffff80007c27:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007c2e:	00 
ffffffff80007c2f:	e9 f1 01 00 00       	jmp    ffffffff80007e25 <paging_get_phys+0x225>
ffffffff80007c34:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007c38:	48 c1 e8 27          	shr    $0x27,%rax
ffffffff80007c3c:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff80007c41:	66 89 45 e6          	mov    %ax,-0x1a(%rbp)
ffffffff80007c45:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007c49:	48 c1 e8 1e          	shr    $0x1e,%rax
ffffffff80007c4d:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff80007c52:	66 89 45 e4          	mov    %ax,-0x1c(%rbp)
ffffffff80007c56:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80007c59:	c1 e8 15             	shr    $0x15,%eax
ffffffff80007c5c:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff80007c61:	66 89 45 e2          	mov    %ax,-0x1e(%rbp)
ffffffff80007c65:	8b 45 e8             	mov    -0x18(%rbp),%eax
ffffffff80007c68:	c1 e8 0c             	shr    $0xc,%eax
ffffffff80007c6b:	25 ff 01 00 00       	and    $0x1ff,%eax
ffffffff80007c70:	66 89 45 e0          	mov    %ax,-0x20(%rbp)
ffffffff80007c74:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80007c78:	48 8b 0d 21 65 00 00 	mov    0x6521(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007c7f:	48 01 c8             	add    %rcx,%rax
ffffffff80007c82:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80007c86:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80007c8a:	0f b7 4d e6          	movzwl -0x1a(%rbp),%ecx
ffffffff80007c8e:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007c92:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007c96:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007c9a:	75 0d                	jne    ffffffff80007ca9 <paging_get_phys+0xa9>
ffffffff80007c9c:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007ca3:	00 
ffffffff80007ca4:	e9 7c 01 00 00       	jmp    ffffffff80007e25 <paging_get_phys+0x225>
ffffffff80007ca9:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80007cad:	0f b7 4d e6          	movzwl -0x1a(%rbp),%ecx
ffffffff80007cb1:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007cb5:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff80007cbc:	ff 0f 00 
ffffffff80007cbf:	48 21 c8             	and    %rcx,%rax
ffffffff80007cc2:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80007cc6:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80007cca:	48 8b 0d cf 64 00 00 	mov    0x64cf(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007cd1:	48 01 c8             	add    %rcx,%rax
ffffffff80007cd4:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80007cd8:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80007cdc:	0f b7 4d e4          	movzwl -0x1c(%rbp),%ecx
ffffffff80007ce0:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007ce4:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007ce8:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007cec:	75 0d                	jne    ffffffff80007cfb <paging_get_phys+0xfb>
ffffffff80007cee:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007cf5:	00 
ffffffff80007cf6:	e9 2a 01 00 00       	jmp    ffffffff80007e25 <paging_get_phys+0x225>
ffffffff80007cfb:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80007cff:	0f b7 4d e4          	movzwl -0x1c(%rbp),%ecx
ffffffff80007d03:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007d07:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff80007d0e:	ff 0f 00 
ffffffff80007d11:	48 21 c8             	and    %rcx,%rax
ffffffff80007d14:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80007d18:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80007d1c:	48 8b 0d 7d 64 00 00 	mov    0x647d(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007d23:	48 01 c8             	add    %rcx,%rax
ffffffff80007d26:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80007d2a:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80007d2e:	0f b7 4d e2          	movzwl -0x1e(%rbp),%ecx
ffffffff80007d32:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007d36:	48 25 80 00 00 00    	and    $0x80,%rax
ffffffff80007d3c:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007d40:	74 3b                	je     ffffffff80007d7d <paging_get_phys+0x17d>
ffffffff80007d42:	48 8b 4d b8          	mov    -0x48(%rbp),%rcx
ffffffff80007d46:	0f b7 45 e2          	movzwl -0x1e(%rbp),%eax
ffffffff80007d4a:	89 c2                	mov    %eax,%edx
ffffffff80007d4c:	48 b8 00 00 e0 ff ff 	movabs $0xfffffffe00000,%rax
ffffffff80007d53:	ff 0f 00 
ffffffff80007d56:	48 23 04 d1          	and    (%rcx,%rdx,8),%rax
ffffffff80007d5a:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80007d5e:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007d62:	48 25 ff ff 1f 00    	and    $0x1fffff,%rax
ffffffff80007d68:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff80007d6c:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff80007d70:	48 03 45 a8          	add    -0x58(%rbp),%rax
ffffffff80007d74:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80007d78:	e9 a8 00 00 00       	jmp    ffffffff80007e25 <paging_get_phys+0x225>
ffffffff80007d7d:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80007d81:	0f b7 4d e2          	movzwl -0x1e(%rbp),%ecx
ffffffff80007d85:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007d89:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007d8d:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007d91:	75 0d                	jne    ffffffff80007da0 <paging_get_phys+0x1a0>
ffffffff80007d93:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007d9a:	00 
ffffffff80007d9b:	e9 85 00 00 00       	jmp    ffffffff80007e25 <paging_get_phys+0x225>
ffffffff80007da0:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80007da4:	0f b7 4d e2          	movzwl -0x1e(%rbp),%ecx
ffffffff80007da8:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007dac:	48 b9 00 f0 ff ff ff 	movabs $0xffffffffff000,%rcx
ffffffff80007db3:	ff 0f 00 
ffffffff80007db6:	48 21 c8             	and    %rcx,%rax
ffffffff80007db9:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff80007dbd:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80007dc1:	48 8b 0d d8 63 00 00 	mov    0x63d8(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80007dc8:	48 01 c8             	add    %rcx,%rax
ffffffff80007dcb:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff80007dcf:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80007dd3:	0f b7 4d e0          	movzwl -0x20(%rbp),%ecx
ffffffff80007dd7:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80007ddb:	48 83 e0 01          	and    $0x1,%rax
ffffffff80007ddf:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007de3:	75 0a                	jne    ffffffff80007def <paging_get_phys+0x1ef>
ffffffff80007de5:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007dec:	00 
ffffffff80007ded:	eb 36                	jmp    ffffffff80007e25 <paging_get_phys+0x225>
ffffffff80007def:	48 8b 4d 98          	mov    -0x68(%rbp),%rcx
ffffffff80007df3:	0f b7 45 e0          	movzwl -0x20(%rbp),%eax
ffffffff80007df7:	89 c2                	mov    %eax,%edx
ffffffff80007df9:	48 b8 00 f0 ff ff ff 	movabs $0xffffffffff000,%rax
ffffffff80007e00:	ff 0f 00 
ffffffff80007e03:	48 23 04 d1          	and    (%rcx,%rdx,8),%rax
ffffffff80007e07:	48 89 45 90          	mov    %rax,-0x70(%rbp)
ffffffff80007e0b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007e0f:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80007e15:	48 89 45 88          	mov    %rax,-0x78(%rbp)
ffffffff80007e19:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff80007e1d:	48 03 45 88          	add    -0x78(%rbp),%rax
ffffffff80007e21:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80007e25:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80007e29:	48 81 c4 80 00 00 00 	add    $0x80,%rsp
ffffffff80007e30:	5d                   	pop    %rbp
ffffffff80007e31:	c3                   	ret
ffffffff80007e32:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80007e39:	1f 84 00 00 00 00 00 

ffffffff80007e40 <is_kernel_address>:
ffffffff80007e40:	55                   	push   %rbp
ffffffff80007e41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007e44:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80007e48:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80007e4c:	31 c0                	xor    %eax,%eax
ffffffff80007e4e:	48 b9 00 00 00 00 00 	movabs $0xffff800000000000,%rcx
ffffffff80007e55:	80 ff ff 
ffffffff80007e58:	48 39 4d f8          	cmp    %rcx,-0x8(%rbp)
ffffffff80007e5c:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80007e5f:	72 0b                	jb     ffffffff80007e6c <is_kernel_address+0x2c>
ffffffff80007e61:	48 83 7d f8 ff       	cmpq   $0xffffffffffffffff,-0x8(%rbp)
ffffffff80007e66:	0f 96 c0             	setbe  %al
ffffffff80007e69:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80007e6c:	8a 45 f7             	mov    -0x9(%rbp),%al
ffffffff80007e6f:	24 01                	and    $0x1,%al
ffffffff80007e71:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80007e75:	5d                   	pop    %rbp
ffffffff80007e76:	c3                   	ret
ffffffff80007e77:	cc                   	int3
ffffffff80007e78:	cc                   	int3
ffffffff80007e79:	cc                   	int3
ffffffff80007e7a:	cc                   	int3
ffffffff80007e7b:	cc                   	int3
ffffffff80007e7c:	cc                   	int3
ffffffff80007e7d:	cc                   	int3
ffffffff80007e7e:	cc                   	int3
ffffffff80007e7f:	cc                   	int3

ffffffff80007e80 <vmm_init>:
ffffffff80007e80:	55                   	push   %rbp
ffffffff80007e81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007e84:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80007e88:	48 c7 c7 27 b5 00 80 	mov    $0xffffffff8000b527,%rdi
ffffffff80007e8f:	be 48 00 00 00       	mov    $0x48,%esi
ffffffff80007e94:	ba 08 00 00 00       	mov    $0x8,%edx
ffffffff80007e99:	48 89 55 f8          	mov    %rdx,-0x8(%rbp)
ffffffff80007e9d:	e8 ce e5 ff ff       	call   ffffffff80006470 <kmem_cache_create>
ffffffff80007ea2:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
ffffffff80007ea6:	48 89 05 6b 6c 33 00 	mov    %rax,0x336c6b(%rip)        # ffffffff8033eb18 <vmo_cache>
ffffffff80007ead:	48 c7 c7 b5 b7 00 80 	mov    $0xffffffff8000b7b5,%rdi
ffffffff80007eb4:	be 30 00 00 00       	mov    $0x30,%esi
ffffffff80007eb9:	e8 b2 e5 ff ff       	call   ffffffff80006470 <kmem_cache_create>
ffffffff80007ebe:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
ffffffff80007ec2:	48 89 05 57 6c 33 00 	mov    %rax,0x336c57(%rip)        # ffffffff8033eb20 <vma_cache>
ffffffff80007ec9:	48 c7 c7 9e b0 00 80 	mov    $0xffffffff8000b09e,%rdi
ffffffff80007ed0:	be 20 00 00 00       	mov    $0x20,%esi
ffffffff80007ed5:	e8 96 e5 ff ff       	call   ffffffff80006470 <kmem_cache_create>
ffffffff80007eda:	48 89 05 47 6c 33 00 	mov    %rax,0x336c47(%rip)        # ffffffff8033eb28 <vm_space_cache>
ffffffff80007ee1:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80007ee5:	5d                   	pop    %rbp
ffffffff80007ee6:	c3                   	ret
ffffffff80007ee7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
ffffffff80007eee:	00 00 

ffffffff80007ef0 <vmo_create_anon>:
ffffffff80007ef0:	55                   	push   %rbp
ffffffff80007ef1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80007ef4:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff80007ef8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80007efc:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80007f01:	74 10                	je     ffffffff80007f13 <vmo_create_anon+0x23>
ffffffff80007f03:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80007f07:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80007f0d:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80007f11:	74 0d                	je     ffffffff80007f20 <vmo_create_anon+0x30>
ffffffff80007f13:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007f1a:	00 
ffffffff80007f1b:	e9 54 01 00 00       	jmp    ffffffff80008074 <vmo_create_anon+0x184>
ffffffff80007f20:	48 8b 3d f1 6b 33 00 	mov    0x336bf1(%rip),%rdi        # ffffffff8033eb18 <vmo_cache>
ffffffff80007f27:	e8 c4 e5 ff ff       	call   ffffffff800064f0 <kmem_cache_alloc>
ffffffff80007f2c:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80007f30:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80007f35:	75 0d                	jne    ffffffff80007f44 <vmo_create_anon+0x54>
ffffffff80007f37:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007f3e:	00 
ffffffff80007f3f:	e9 30 01 00 00       	jmp    ffffffff80008074 <vmo_create_anon+0x184>
ffffffff80007f44:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80007f48:	48 c7 c2 80 80 00 80 	mov    $0xffffffff80008080,%rdx
ffffffff80007f4f:	be 0a 00 00 00       	mov    $0xa,%esi
ffffffff80007f54:	e8 f7 97 ff ff       	call   ffffffff80001750 <kobject_init>
ffffffff80007f59:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007f5d:	c7 40 10 00 00 00 00 	movl   $0x0,0x10(%rax)
ffffffff80007f64:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80007f68:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007f6c:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80007f70:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007f74:	48 c7 40 38 00 00 00 	movq   $0x0,0x38(%rax)
ffffffff80007f7b:	00 
ffffffff80007f7c:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80007f80:	48 83 c7 20          	add    $0x20,%rdi
ffffffff80007f84:	e8 17 02 00 00       	call   ffffffff800081a0 <spinlock_init>
ffffffff80007f89:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80007f8d:	48 c1 e9 0c          	shr    $0xc,%rcx
ffffffff80007f91:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007f95:	48 89 48 30          	mov    %rcx,0x30(%rax)
ffffffff80007f99:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80007f9d:	48 8b 40 30          	mov    0x30(%rax),%rax
ffffffff80007fa1:	48 c1 e0 03          	shl    $0x3,%rax
ffffffff80007fa5:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80007fa9:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80007fad:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff80007fb3:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff80007fb7:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80007fbb:	48 c7 45 d0 00 00 00 	movq   $0x0,-0x30(%rbp)
ffffffff80007fc2:	00 
ffffffff80007fc3:	48 c7 45 c8 00 00 00 	movq   $0x0,-0x38(%rbp)
ffffffff80007fca:	00 
ffffffff80007fcb:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80007fcf:	48 3b 45 d8          	cmp    -0x28(%rbp),%rax
ffffffff80007fd3:	73 49                	jae    ffffffff8000801e <vmo_create_anon+0x12e>
ffffffff80007fd5:	e8 a6 db ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80007fda:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80007fde:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff80007fe3:	75 1a                	jne    ffffffff80007fff <vmo_create_anon+0x10f>
ffffffff80007fe5:	48 8b 3d 2c 6b 33 00 	mov    0x336b2c(%rip),%rdi        # ffffffff8033eb18 <vmo_cache>
ffffffff80007fec:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80007ff0:	e8 bb eb ff ff       	call   ffffffff80006bb0 <kmem_cache_free>
ffffffff80007ff5:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80007ffc:	00 
ffffffff80007ffd:	eb 75                	jmp    ffffffff80008074 <vmo_create_anon+0x184>
ffffffff80007fff:	48 83 7d c8 00       	cmpq   $0x0,-0x38(%rbp)
ffffffff80008004:	75 08                	jne    ffffffff8000800e <vmo_create_anon+0x11e>
ffffffff80008006:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000800a:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff8000800e:	eb 00                	jmp    ffffffff80008010 <vmo_create_anon+0x120>
ffffffff80008010:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008014:	48 83 c0 01          	add    $0x1,%rax
ffffffff80008018:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff8000801c:	eb ad                	jmp    ffffffff80007fcb <vmo_create_anon+0xdb>
ffffffff8000801e:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80008022:	48 8b 05 77 61 00 00 	mov    0x6177(%rip),%rax        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80008029:	48 01 c1             	add    %rax,%rcx
ffffffff8000802c:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008030:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff80008034:	48 c7 45 b8 00 00 00 	movq   $0x0,-0x48(%rbp)
ffffffff8000803b:	00 
ffffffff8000803c:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80008040:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80008044:	48 3b 41 30          	cmp    0x30(%rcx),%rax
ffffffff80008048:	73 22                	jae    ffffffff8000806c <vmo_create_anon+0x17c>
ffffffff8000804a:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000804e:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80008052:	48 8b 4d b8          	mov    -0x48(%rbp),%rcx
ffffffff80008056:	48 c7 04 c8 00 00 00 	movq   $0x0,(%rax,%rcx,8)
ffffffff8000805d:	00 
ffffffff8000805e:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80008062:	48 83 c0 01          	add    $0x1,%rax
ffffffff80008066:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff8000806a:	eb d0                	jmp    ffffffff8000803c <vmo_create_anon+0x14c>
ffffffff8000806c:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008070:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80008074:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80008078:	48 83 c4 50          	add    $0x50,%rsp
ffffffff8000807c:	5d                   	pop    %rbp
ffffffff8000807d:	c3                   	ret
ffffffff8000807e:	66 90                	xchg   %ax,%ax

ffffffff80008080 <vmo_destroy_internal>:
ffffffff80008080:	55                   	push   %rbp
ffffffff80008081:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008084:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80008088:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000808c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80008090:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80008094:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008098:	83 78 10 00          	cmpl   $0x0,0x10(%rax)
ffffffff8000809c:	0f 85 cb 00 00 00    	jne    ffffffff8000816d <vmo_destroy_internal+0xed>
ffffffff800080a2:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800080a6:	48 83 78 28 00       	cmpq   $0x0,0x28(%rax)
ffffffff800080ab:	0f 84 bc 00 00 00    	je     ffffffff8000816d <vmo_destroy_internal+0xed>
ffffffff800080b1:	48 c7 45 e8 00 00 00 	movq   $0x0,-0x18(%rbp)
ffffffff800080b8:	00 
ffffffff800080b9:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800080bd:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff800080c1:	48 3b 41 30          	cmp    0x30(%rcx),%rax
ffffffff800080c5:	73 38                	jae    ffffffff800080ff <vmo_destroy_internal+0x7f>
ffffffff800080c7:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800080cb:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800080cf:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff800080d3:	48 83 3c c8 00       	cmpq   $0x0,(%rax,%rcx,8)
ffffffff800080d8:	74 15                	je     ffffffff800080ef <vmo_destroy_internal+0x6f>
ffffffff800080da:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800080de:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800080e2:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff800080e6:	48 8b 3c c8          	mov    (%rax,%rcx,8),%rdi
ffffffff800080ea:	e8 51 de ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff800080ef:	eb 00                	jmp    ffffffff800080f1 <vmo_destroy_internal+0x71>
ffffffff800080f1:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff800080f5:	48 83 c0 01          	add    $0x1,%rax
ffffffff800080f9:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800080fd:	eb ba                	jmp    ffffffff800080b9 <vmo_destroy_internal+0x39>
ffffffff800080ff:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008103:	48 8b 40 30          	mov    0x30(%rax),%rax
ffffffff80008107:	48 c1 e0 03          	shl    $0x3,%rax
ffffffff8000810b:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000810f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008113:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff80008119:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff8000811d:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80008121:	48 c7 45 d0 00 00 00 	movq   $0x0,-0x30(%rbp)
ffffffff80008128:	00 
ffffffff80008129:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff8000812d:	48 3b 45 d8          	cmp    -0x28(%rbp),%rax
ffffffff80008131:	73 38                	jae    ffffffff8000816b <vmo_destroy_internal+0xeb>
ffffffff80008133:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008137:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff8000813b:	48 8b 0d 5e 60 00 00 	mov    0x605e(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80008142:	48 29 c8             	sub    %rcx,%rax
ffffffff80008145:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80008149:	48 c1 e1 0c          	shl    $0xc,%rcx
ffffffff8000814d:	48 01 c8             	add    %rcx,%rax
ffffffff80008150:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80008154:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff80008158:	e8 e3 dd ff ff       	call   ffffffff80005f40 <pmm_free>
ffffffff8000815d:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008161:	48 83 c0 01          	add    $0x1,%rax
ffffffff80008165:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80008169:	eb be                	jmp    ffffffff80008129 <vmo_destroy_internal+0xa9>
ffffffff8000816b:	eb 00                	jmp    ffffffff8000816d <vmo_destroy_internal+0xed>
ffffffff8000816d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008171:	48 83 78 38 00       	cmpq   $0x0,0x38(%rax)
ffffffff80008176:	74 0d                	je     ffffffff80008185 <vmo_destroy_internal+0x105>
ffffffff80008178:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000817c:	48 8b 78 38          	mov    0x38(%rax),%rdi
ffffffff80008180:	e8 db 96 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80008185:	48 8b 3d 8c 69 33 00 	mov    0x33698c(%rip),%rdi        # ffffffff8033eb18 <vmo_cache>
ffffffff8000818c:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff80008190:	e8 1b ea ff ff       	call   ffffffff80006bb0 <kmem_cache_free>
ffffffff80008195:	48 83 c4 40          	add    $0x40,%rsp
ffffffff80008199:	5d                   	pop    %rbp
ffffffff8000819a:	c3                   	ret
ffffffff8000819b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

ffffffff800081a0 <spinlock_init>:
ffffffff800081a0:	55                   	push   %rbp
ffffffff800081a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800081a4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff800081a8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff800081ac:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800081b0:	31 c0                	xor    %eax,%eax
ffffffff800081b2:	31 f6                	xor    %esi,%esi
ffffffff800081b4:	e8 b7 19 00 00       	call   ffffffff80009b70 <atomic_store_u32>
ffffffff800081b9:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800081bd:	48 83 c7 04          	add    $0x4,%rdi
ffffffff800081c1:	31 c0                	xor    %eax,%eax
ffffffff800081c3:	31 f6                	xor    %esi,%esi
ffffffff800081c5:	e8 a6 19 00 00       	call   ffffffff80009b70 <atomic_store_u32>
ffffffff800081ca:	48 83 c4 10          	add    $0x10,%rsp
ffffffff800081ce:	5d                   	pop    %rbp
ffffffff800081cf:	c3                   	ret

ffffffff800081d0 <vmo_clone>:
ffffffff800081d0:	55                   	push   %rbp
ffffffff800081d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800081d4:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff800081d8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800081dc:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800081e1:	74 0a                	je     ffffffff800081ed <vmo_clone+0x1d>
ffffffff800081e3:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800081e7:	83 78 10 00          	cmpl   $0x0,0x10(%rax)
ffffffff800081eb:	74 0d                	je     ffffffff800081fa <vmo_clone+0x2a>
ffffffff800081ed:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800081f4:	00 
ffffffff800081f5:	e9 64 01 00 00       	jmp    ffffffff8000835e <vmo_clone+0x18e>
ffffffff800081fa:	48 8b 3d 17 69 33 00 	mov    0x336917(%rip),%rdi        # ffffffff8033eb18 <vmo_cache>
ffffffff80008201:	e8 ea e2 ff ff       	call   ffffffff800064f0 <kmem_cache_alloc>
ffffffff80008206:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000820a:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff8000820f:	75 0d                	jne    ffffffff8000821e <vmo_clone+0x4e>
ffffffff80008211:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80008218:	00 
ffffffff80008219:	e9 40 01 00 00       	jmp    ffffffff8000835e <vmo_clone+0x18e>
ffffffff8000821e:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80008222:	48 c7 c2 80 80 00 80 	mov    $0xffffffff80008080,%rdx
ffffffff80008229:	be 0a 00 00 00       	mov    $0xa,%esi
ffffffff8000822e:	e8 1d 95 ff ff       	call   ffffffff80001750 <kobject_init>
ffffffff80008233:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008237:	c7 40 10 00 00 00 00 	movl   $0x0,0x10(%rax)
ffffffff8000823e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008242:	48 8b 48 18          	mov    0x18(%rax),%rcx
ffffffff80008246:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000824a:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff8000824e:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80008252:	48 83 c7 20          	add    $0x20,%rdi
ffffffff80008256:	e8 45 ff ff ff       	call   ffffffff800081a0 <spinlock_init>
ffffffff8000825b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000825f:	48 8b 48 30          	mov    0x30(%rax),%rcx
ffffffff80008263:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008267:	48 89 48 30          	mov    %rcx,0x30(%rax)
ffffffff8000826b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000826f:	48 8b 40 30          	mov    0x30(%rax),%rax
ffffffff80008273:	48 c1 e0 03          	shl    $0x3,%rax
ffffffff80008277:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000827b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000827f:	48 05 ff 0f 00 00    	add    $0xfff,%rax
ffffffff80008285:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff80008289:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff8000828d:	48 c7 45 d0 00 00 00 	movq   $0x0,-0x30(%rbp)
ffffffff80008294:	00 
ffffffff80008295:	48 c7 45 c8 00 00 00 	movq   $0x0,-0x38(%rbp)
ffffffff8000829c:	00 
ffffffff8000829d:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800082a1:	48 3b 45 d8          	cmp    -0x28(%rbp),%rax
ffffffff800082a5:	73 4c                	jae    ffffffff800082f3 <vmo_clone+0x123>
ffffffff800082a7:	e8 d4 d8 ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff800082ac:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff800082b0:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff800082b5:	75 1d                	jne    ffffffff800082d4 <vmo_clone+0x104>
ffffffff800082b7:	48 8b 3d 5a 68 33 00 	mov    0x33685a(%rip),%rdi        # ffffffff8033eb18 <vmo_cache>
ffffffff800082be:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff800082c2:	e8 e9 e8 ff ff       	call   ffffffff80006bb0 <kmem_cache_free>
ffffffff800082c7:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800082ce:	00 
ffffffff800082cf:	e9 8a 00 00 00       	jmp    ffffffff8000835e <vmo_clone+0x18e>
ffffffff800082d4:	48 83 7d c8 00       	cmpq   $0x0,-0x38(%rbp)
ffffffff800082d9:	75 08                	jne    ffffffff800082e3 <vmo_clone+0x113>
ffffffff800082db:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800082df:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800082e3:	eb 00                	jmp    ffffffff800082e5 <vmo_clone+0x115>
ffffffff800082e5:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800082e9:	48 83 c0 01          	add    $0x1,%rax
ffffffff800082ed:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff800082f1:	eb aa                	jmp    ffffffff8000829d <vmo_clone+0xcd>
ffffffff800082f3:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff800082f7:	48 8b 05 a2 5e 00 00 	mov    0x5ea2(%rip),%rax        # ffffffff8000e1a0 <hhdm_offset>
ffffffff800082fe:	48 01 c1             	add    %rax,%rcx
ffffffff80008301:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008305:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff80008309:	48 c7 45 b8 00 00 00 	movq   $0x0,-0x48(%rbp)
ffffffff80008310:	00 
ffffffff80008311:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80008315:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80008319:	48 3b 41 30          	cmp    0x30(%rcx),%rax
ffffffff8000831d:	73 22                	jae    ffffffff80008341 <vmo_clone+0x171>
ffffffff8000831f:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008323:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80008327:	48 8b 4d b8          	mov    -0x48(%rbp),%rcx
ffffffff8000832b:	48 c7 04 c8 00 00 00 	movq   $0x0,(%rax,%rcx,8)
ffffffff80008332:	00 
ffffffff80008333:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80008337:	48 83 c0 01          	add    $0x1,%rax
ffffffff8000833b:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff8000833f:	eb d0                	jmp    ffffffff80008311 <vmo_clone+0x141>
ffffffff80008341:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008345:	e8 56 94 ff ff       	call   ffffffff800017a0 <kobject_retain>
ffffffff8000834a:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff8000834e:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008352:	48 89 48 38          	mov    %rcx,0x38(%rax)
ffffffff80008356:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000835a:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff8000835e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80008362:	48 83 c4 50          	add    $0x50,%rsp
ffffffff80008366:	5d                   	pop    %rbp
ffffffff80008367:	c3                   	ret
ffffffff80008368:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff8000836f:	00 

ffffffff80008370 <vmo_create_physical>:
ffffffff80008370:	55                   	push   %rbp
ffffffff80008371:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008374:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80008378:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000837c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80008380:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80008385:	74 20                	je     ffffffff800083a7 <vmo_create_physical+0x37>
ffffffff80008387:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000838b:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80008391:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80008395:	75 10                	jne    ffffffff800083a7 <vmo_create_physical+0x37>
ffffffff80008397:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000839b:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff800083a1:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800083a5:	74 0d                	je     ffffffff800083b4 <vmo_create_physical+0x44>
ffffffff800083a7:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800083ae:	00 
ffffffff800083af:	e9 92 00 00 00       	jmp    ffffffff80008446 <vmo_create_physical+0xd6>
ffffffff800083b4:	48 8b 3d 5d 67 33 00 	mov    0x33675d(%rip),%rdi        # ffffffff8033eb18 <vmo_cache>
ffffffff800083bb:	e8 30 e1 ff ff       	call   ffffffff800064f0 <kmem_cache_alloc>
ffffffff800083c0:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800083c4:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff800083c9:	75 0a                	jne    ffffffff800083d5 <vmo_create_physical+0x65>
ffffffff800083cb:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800083d2:	00 
ffffffff800083d3:	eb 71                	jmp    ffffffff80008446 <vmo_create_physical+0xd6>
ffffffff800083d5:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff800083d9:	48 c7 c2 80 80 00 80 	mov    $0xffffffff80008080,%rdx
ffffffff800083e0:	be 0a 00 00 00       	mov    $0xa,%esi
ffffffff800083e5:	e8 66 93 ff ff       	call   ffffffff80001750 <kobject_init>
ffffffff800083ea:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800083ee:	c7 40 10 01 00 00 00 	movl   $0x1,0x10(%rax)
ffffffff800083f5:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff800083f9:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800083fd:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80008401:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80008405:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008409:	48 89 48 40          	mov    %rcx,0x40(%rax)
ffffffff8000840d:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008411:	48 c7 40 28 00 00 00 	movq   $0x0,0x28(%rax)
ffffffff80008418:	00 
ffffffff80008419:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000841d:	48 c7 40 30 00 00 00 	movq   $0x0,0x30(%rax)
ffffffff80008424:	00 
ffffffff80008425:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008429:	48 c7 40 38 00 00 00 	movq   $0x0,0x38(%rax)
ffffffff80008430:	00 
ffffffff80008431:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80008435:	48 83 c7 20          	add    $0x20,%rdi
ffffffff80008439:	e8 62 fd ff ff       	call   ffffffff800081a0 <spinlock_init>
ffffffff8000843e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008442:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80008446:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000844a:	48 83 c4 20          	add    $0x20,%rsp
ffffffff8000844e:	5d                   	pop    %rbp
ffffffff8000844f:	c3                   	ret

ffffffff80008450 <vmo_destroy>:
ffffffff80008450:	55                   	push   %rbp
ffffffff80008451:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008454:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80008458:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000845c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80008460:	e8 fb 93 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff80008465:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80008469:	5d                   	pop    %rbp
ffffffff8000846a:	c3                   	ret
ffffffff8000846b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)

ffffffff80008470 <vmm_create_space>:
ffffffff80008470:	55                   	push   %rbp
ffffffff80008471:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008474:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80008478:	48 8b 3d a9 66 33 00 	mov    0x3366a9(%rip),%rdi        # ffffffff8033eb28 <vm_space_cache>
ffffffff8000847f:	e8 6c e0 ff ff       	call   ffffffff800064f0 <kmem_cache_alloc>
ffffffff80008484:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80008488:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff8000848d:	75 0a                	jne    ffffffff80008499 <vmm_create_space+0x29>
ffffffff8000848f:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80008496:	00 
ffffffff80008497:	eb 60                	jmp    ffffffff800084f9 <vmm_create_space+0x89>
ffffffff80008499:	e8 a2 ee ff ff       	call   ffffffff80007340 <paging_create_pml4>
ffffffff8000849e:	48 89 c1             	mov    %rax,%rcx
ffffffff800084a1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800084a5:	48 89 08             	mov    %rcx,(%rax)
ffffffff800084a8:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800084ac:	48 83 38 00          	cmpq   $0x0,(%rax)
ffffffff800084b0:	75 1a                	jne    ffffffff800084cc <vmm_create_space+0x5c>
ffffffff800084b2:	48 8b 3d 6f 66 33 00 	mov    0x33666f(%rip),%rdi        # ffffffff8033eb28 <vm_space_cache>
ffffffff800084b9:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff800084bd:	e8 ee e6 ff ff       	call   ffffffff80006bb0 <kmem_cache_free>
ffffffff800084c2:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff800084c9:	00 
ffffffff800084ca:	eb 2d                	jmp    ffffffff800084f9 <vmm_create_space+0x89>
ffffffff800084cc:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800084d0:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800084d4:	e8 c7 fc ff ff       	call   ffffffff800081a0 <spinlock_init>
ffffffff800084d9:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800084dd:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
ffffffff800084e4:	00 
ffffffff800084e5:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800084e9:	48 c7 40 18 00 00 00 	movq   $0x0,0x18(%rax)
ffffffff800084f0:	00 
ffffffff800084f1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800084f5:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff800084f9:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800084fd:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80008501:	5d                   	pop    %rbp
ffffffff80008502:	c3                   	ret
ffffffff80008503:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000850a:	84 00 00 00 00 00 

ffffffff80008510 <vmm_destroy_space>:
ffffffff80008510:	55                   	push   %rbp
ffffffff80008511:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008514:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80008518:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000851c:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80008521:	75 05                	jne    ffffffff80008528 <vmm_destroy_space+0x18>
ffffffff80008523:	e9 07 01 00 00       	jmp    ffffffff8000862f <vmm_destroy_space+0x11f>
ffffffff80008528:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000852c:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80008530:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80008534:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80008539:	74 75                	je     ffffffff800085b0 <vmm_destroy_space+0xa0>
ffffffff8000853b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000853f:	48 8b 00             	mov    (%rax),%rax
ffffffff80008542:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80008546:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000854a:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff8000854e:	48 8b 09             	mov    (%rcx),%rcx
ffffffff80008551:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
ffffffff80008555:	48 03 4a 08          	add    0x8(%rdx),%rcx
ffffffff80008559:	48 39 c8             	cmp    %rcx,%rax
ffffffff8000855c:	73 44                	jae    ffffffff800085a2 <vmm_destroy_space+0x92>
ffffffff8000855e:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80008562:	48 8b 38             	mov    (%rax),%rdi
ffffffff80008565:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80008569:	e8 c2 f4 ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff8000856e:	83 f8 00             	cmp    $0x0,%eax
ffffffff80008571:	75 1d                	jne    ffffffff80008590 <vmm_destroy_space+0x80>
ffffffff80008573:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80008577:	48 c7 45 e0 01 00 00 	movq   $0x1,-0x20(%rbp)
ffffffff8000857e:	00 
ffffffff8000857f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008583:	48 f7 d8             	neg    %rax
ffffffff80008586:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff8000858c:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80008590:	eb 00                	jmp    ffffffff80008592 <vmm_destroy_space+0x82>
ffffffff80008592:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008596:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff8000859c:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff800085a0:	eb a4                	jmp    ffffffff80008546 <vmm_destroy_space+0x36>
ffffffff800085a2:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800085a6:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800085aa:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800085ae:	eb 84                	jmp    ffffffff80008534 <vmm_destroy_space+0x24>
ffffffff800085b0:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff800085b4:	31 c0                	xor    %eax,%eax
ffffffff800085b6:	31 c0                	xor    %eax,%eax
ffffffff800085b8:	89 c2                	mov    %eax,%edx
ffffffff800085ba:	48 89 d6             	mov    %rdx,%rsi
ffffffff800085bd:	e8 fe 17 00 00       	call   ffffffff80009dc0 <tlb_shootdown>
ffffffff800085c2:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff800085c6:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff800085ca:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff800085ce:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800085d3:	74 3e                	je     ffffffff80008613 <vmm_destroy_space+0x103>
ffffffff800085d5:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800085d9:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800085dd:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800085e1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800085e5:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff800085ea:	74 0d                	je     ffffffff800085f9 <vmm_destroy_space+0xe9>
ffffffff800085ec:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800085f0:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff800085f4:	e8 57 fe ff ff       	call   ffffffff80008450 <vmo_destroy>
ffffffff800085f9:	48 8b 3d 20 65 33 00 	mov    0x336520(%rip),%rdi        # ffffffff8033eb20 <vma_cache>
ffffffff80008600:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff80008604:	e8 a7 e5 ff ff       	call   ffffffff80006bb0 <kmem_cache_free>
ffffffff80008609:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff8000860d:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff80008611:	eb bb                	jmp    ffffffff800085ce <vmm_destroy_space+0xbe>
ffffffff80008613:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80008617:	48 8b 38             	mov    (%rax),%rdi
ffffffff8000861a:	e8 d1 ed ff ff       	call   ffffffff800073f0 <paging_destroy_pml4>
ffffffff8000861f:	48 8b 3d 02 65 33 00 	mov    0x336502(%rip),%rdi        # ffffffff8033eb28 <vm_space_cache>
ffffffff80008626:	48 8b 75 f8          	mov    -0x8(%rbp),%rsi
ffffffff8000862a:	e8 81 e5 ff ff       	call   ffffffff80006bb0 <kmem_cache_free>
ffffffff8000862f:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80008633:	5d                   	pop    %rbp
ffffffff80008634:	c3                   	ret
ffffffff80008635:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000863c:	00 00 00 00 

ffffffff80008640 <vmm_find_free_region>:
ffffffff80008640:	55                   	push   %rbp
ffffffff80008641:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008644:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff80008648:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000864c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80008650:	48 b8 00 00 00 00 01 	movabs $0x100000000,%rax
ffffffff80008657:	00 00 00 
ffffffff8000865a:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000865e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008662:	48 03 45 e8          	add    -0x18(%rbp),%rax
ffffffff80008666:	48 b9 ff ff ff ff ff 	movabs $0x7fffffffffff,%rcx
ffffffff8000866d:	7f 00 00 
ffffffff80008670:	48 39 c8             	cmp    %rcx,%rax
ffffffff80008673:	0f 87 91 00 00 00    	ja     ffffffff8000870a <vmm_find_free_region+0xca>
ffffffff80008679:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000867d:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff80008681:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
ffffffff80008685:	e8 96 00 00 00       	call   ffffffff80008720 <check_overlap>
ffffffff8000868a:	a8 01                	test   $0x1,%al
ffffffff8000868c:	75 0a                	jne    ffffffff80008698 <vmm_find_free_region+0x58>
ffffffff8000868e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008692:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80008696:	eb 7a                	jmp    ffffffff80008712 <vmm_find_free_region+0xd2>
ffffffff80008698:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000869c:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff800086a0:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800086a4:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800086a8:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff800086ae:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800086b2:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff800086b7:	74 44                	je     ffffffff800086fd <vmm_find_free_region+0xbd>
ffffffff800086b9:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800086bd:	48 8b 00             	mov    (%rax),%rax
ffffffff800086c0:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff800086c4:	48 03 41 08          	add    0x8(%rcx),%rax
ffffffff800086c8:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff800086cc:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800086d0:	48 3b 45 c8          	cmp    -0x38(%rbp),%rax
ffffffff800086d4:	73 19                	jae    ffffffff800086ef <vmm_find_free_region+0xaf>
ffffffff800086d6:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800086da:	48 03 45 e8          	add    -0x18(%rbp),%rax
ffffffff800086de:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff800086e2:	48 3b 01             	cmp    (%rcx),%rax
ffffffff800086e5:	76 08                	jbe    ffffffff800086ef <vmm_find_free_region+0xaf>
ffffffff800086e7:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800086eb:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800086ef:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800086f3:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800086f7:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff800086fb:	eb b5                	jmp    ffffffff800086b2 <vmm_find_free_region+0x72>
ffffffff800086fd:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008701:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80008705:	e9 54 ff ff ff       	jmp    ffffffff8000865e <vmm_find_free_region+0x1e>
ffffffff8000870a:	48 c7 45 f8 00 00 00 	movq   $0x0,-0x8(%rbp)
ffffffff80008711:	00 
ffffffff80008712:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80008716:	48 83 c4 40          	add    $0x40,%rsp
ffffffff8000871a:	5d                   	pop    %rbp
ffffffff8000871b:	c3                   	ret
ffffffff8000871c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80008720 <check_overlap>:
ffffffff80008720:	55                   	push   %rbp
ffffffff80008721:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008724:	48 83 ec 38          	sub    $0x38,%rsp
ffffffff80008728:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000872c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80008730:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff80008734:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008738:	48 03 45 e0          	add    -0x20(%rbp),%rax
ffffffff8000873c:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80008740:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008744:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80008748:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff8000874c:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff80008751:	74 3e                	je     ffffffff80008791 <check_overlap+0x71>
ffffffff80008753:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008757:	48 8b 00             	mov    (%rax),%rax
ffffffff8000875a:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff8000875e:	48 03 41 08          	add    0x8(%rcx),%rax
ffffffff80008762:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80008766:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000876a:	48 3b 45 c8          	cmp    -0x38(%rbp),%rax
ffffffff8000876e:	73 13                	jae    ffffffff80008783 <check_overlap+0x63>
ffffffff80008770:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80008774:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80008778:	48 3b 01             	cmp    (%rcx),%rax
ffffffff8000877b:	76 06                	jbe    ffffffff80008783 <check_overlap+0x63>
ffffffff8000877d:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
ffffffff80008781:	eb 12                	jmp    ffffffff80008795 <check_overlap+0x75>
ffffffff80008783:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008787:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff8000878b:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff8000878f:	eb bb                	jmp    ffffffff8000874c <check_overlap+0x2c>
ffffffff80008791:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff80008795:	8a 45 ff             	mov    -0x1(%rbp),%al
ffffffff80008798:	24 01                	and    $0x1,%al
ffffffff8000879a:	48 83 c4 38          	add    $0x38,%rsp
ffffffff8000879e:	5d                   	pop    %rbp
ffffffff8000879f:	c3                   	ret

ffffffff800087a0 <vmm_map>:
ffffffff800087a0:	55                   	push   %rbp
ffffffff800087a1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800087a4:	48 81 ec 90 00 00 00 	sub    $0x90,%rsp
ffffffff800087ab:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800087af:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff800087b3:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff800087b7:	89 4d dc             	mov    %ecx,-0x24(%rbp)
ffffffff800087ba:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
ffffffff800087be:	4c 89 4d c8          	mov    %r9,-0x38(%rbp)
ffffffff800087c2:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800087c7:	74 07                	je     ffffffff800087d0 <vmm_map+0x30>
ffffffff800087c9:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff800087ce:	75 0c                	jne    ffffffff800087dc <vmm_map+0x3c>
ffffffff800087d0:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff800087d7:	e9 0e 03 00 00       	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff800087dc:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff800087e1:	74 10                	je     ffffffff800087f3 <vmm_map+0x53>
ffffffff800087e3:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800087e7:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff800087ed:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff800087f1:	74 0c                	je     ffffffff800087ff <vmm_map+0x5f>
ffffffff800087f3:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff800087fa:	e9 eb 02 00 00       	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff800087ff:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008803:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80008809:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff8000880d:	74 0c                	je     ffffffff8000881b <vmm_map+0x7b>
ffffffff8000880f:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff80008816:	e9 cf 02 00 00       	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff8000881b:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000881f:	e8 dc 02 00 00       	call   ffffffff80008b00 <is_canonical_address>
ffffffff80008824:	a8 01                	test   $0x1,%al
ffffffff80008826:	75 02                	jne    ffffffff8000882a <vmm_map+0x8a>
ffffffff80008828:	eb 15                	jmp    ffffffff8000883f <vmm_map+0x9f>
ffffffff8000882a:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000882e:	48 03 7d e0          	add    -0x20(%rbp),%rdi
ffffffff80008832:	48 83 ef 01          	sub    $0x1,%rdi
ffffffff80008836:	e8 c5 02 00 00       	call   ffffffff80008b00 <is_canonical_address>
ffffffff8000883b:	a8 01                	test   $0x1,%al
ffffffff8000883d:	75 0c                	jne    ffffffff8000884b <vmm_map+0xab>
ffffffff8000883f:	c7 45 fc fc ff ff ff 	movl   $0xfffffffc,-0x4(%rbp)
ffffffff80008846:	e9 9f 02 00 00       	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff8000884b:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff8000884e:	83 e0 02             	and    $0x2,%eax
ffffffff80008851:	83 f8 00             	cmp    $0x0,%eax
ffffffff80008854:	74 17                	je     ffffffff8000886d <vmm_map+0xcd>
ffffffff80008856:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80008859:	83 e0 04             	and    $0x4,%eax
ffffffff8000885c:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000885f:	74 0c                	je     ffffffff8000886d <vmm_map+0xcd>
ffffffff80008861:	c7 45 fc fb ff ff ff 	movl   $0xfffffffb,-0x4(%rbp)
ffffffff80008868:	e9 7d 02 00 00       	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff8000886d:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008871:	48 03 45 e0          	add    -0x20(%rbp),%rax
ffffffff80008875:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80008879:	48 3b 41 18          	cmp    0x18(%rcx),%rax
ffffffff8000887d:	76 0c                	jbe    ffffffff8000888b <vmm_map+0xeb>
ffffffff8000887f:	c7 45 fc fa ff ff ff 	movl   $0xfffffffa,-0x4(%rbp)
ffffffff80008886:	e9 5f 02 00 00       	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff8000888b:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000888f:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008893:	e8 a8 02 00 00       	call   ffffffff80008b40 <spinlock_acquire>
ffffffff80008898:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000889c:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff800088a0:	48 8b 55 e0          	mov    -0x20(%rbp),%rdx
ffffffff800088a4:	e8 77 fe ff ff       	call   ffffffff80008720 <check_overlap>
ffffffff800088a9:	a8 01                	test   $0x1,%al
ffffffff800088ab:	75 02                	jne    ffffffff800088af <vmm_map+0x10f>
ffffffff800088ad:	eb 19                	jmp    ffffffff800088c8 <vmm_map+0x128>
ffffffff800088af:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800088b3:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800088b7:	e8 c4 02 00 00       	call   ffffffff80008b80 <spinlock_release>
ffffffff800088bc:	c7 45 fc f9 ff ff ff 	movl   $0xfffffff9,-0x4(%rbp)
ffffffff800088c3:	e9 22 02 00 00       	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff800088c8:	48 8b 3d 51 62 33 00 	mov    0x336251(%rip),%rdi        # ffffffff8033eb20 <vma_cache>
ffffffff800088cf:	e8 1c dc ff ff       	call   ffffffff800064f0 <kmem_cache_alloc>
ffffffff800088d4:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff800088d8:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff800088dd:	75 19                	jne    ffffffff800088f8 <vmm_map+0x158>
ffffffff800088df:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800088e3:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800088e7:	e8 94 02 00 00       	call   ffffffff80008b80 <spinlock_release>
ffffffff800088ec:	c7 45 fc f8 ff ff ff 	movl   $0xfffffff8,-0x4(%rbp)
ffffffff800088f3:	e9 f2 01 00 00       	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff800088f8:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff800088fc:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80008900:	48 89 08             	mov    %rcx,(%rax)
ffffffff80008903:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff80008907:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000890b:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff8000890f:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff80008912:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80008916:	89 48 10             	mov    %ecx,0x10(%rax)
ffffffff80008919:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff8000891d:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80008921:	48 89 48 18          	mov    %rcx,0x18(%rax)
ffffffff80008925:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff80008929:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000892d:	48 89 48 20          	mov    %rcx,0x20(%rax)
ffffffff80008931:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff80008935:	e8 66 8e ff ff       	call   ffffffff800017a0 <kobject_retain>
ffffffff8000893a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000893e:	48 8b 48 10          	mov    0x10(%rax),%rcx
ffffffff80008942:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80008946:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff8000894a:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
ffffffff8000894e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008952:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff80008956:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
ffffffff8000895a:	0f 84 76 01 00 00    	je     ffffffff80008ad6 <vmm_map+0x336>
ffffffff80008960:	48 c7 45 b8 00 00 00 	movq   $0x0,-0x48(%rbp)
ffffffff80008967:	00 
ffffffff80008968:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff8000896c:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
ffffffff80008970:	0f 83 5e 01 00 00    	jae    ffffffff80008ad4 <vmm_map+0x334>
ffffffff80008976:	48 c7 45 b0 00 00 00 	movq   $0x0,-0x50(%rbp)
ffffffff8000897d:	00 
ffffffff8000897e:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff80008981:	89 45 ac             	mov    %eax,-0x54(%rbp)
ffffffff80008984:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008988:	83 78 10 01          	cmpl   $0x1,0x10(%rax)
ffffffff8000898c:	75 19                	jne    ffffffff800089a7 <vmm_map+0x207>
ffffffff8000898e:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008992:	48 8b 40 40          	mov    0x40(%rax),%rax
ffffffff80008996:	48 03 45 c8          	add    -0x38(%rbp),%rax
ffffffff8000899a:	48 03 45 b8          	add    -0x48(%rbp),%rax
ffffffff8000899e:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff800089a2:	e9 b1 00 00 00       	jmp    ffffffff80008a58 <vmm_map+0x2b8>
ffffffff800089a7:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800089ab:	48 03 45 b8          	add    -0x48(%rbp),%rax
ffffffff800089af:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff800089b3:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff800089b7:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff800089bb:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800089bf:	48 8b 4d a0          	mov    -0x60(%rbp),%rcx
ffffffff800089c3:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800089c7:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff800089cb:	48 83 7d b0 00       	cmpq   $0x0,-0x50(%rbp)
ffffffff800089d0:	0f 85 80 00 00 00    	jne    ffffffff80008a56 <vmm_map+0x2b6>
ffffffff800089d6:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff800089da:	48 83 78 38 00       	cmpq   $0x0,0x38(%rax)
ffffffff800089df:	74 75                	je     ffffffff80008a56 <vmm_map+0x2b6>
ffffffff800089e1:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff800089e5:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff800089e9:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff800089ed:	31 c0                	xor    %eax,%eax
ffffffff800089ef:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff800089f4:	88 85 7f ff ff ff    	mov    %al,-0x81(%rbp)
ffffffff800089fa:	74 1a                	je     ffffffff80008a16 <vmm_map+0x276>
ffffffff800089fc:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80008a00:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80008a04:	48 8b 4d a0          	mov    -0x60(%rbp),%rcx
ffffffff80008a08:	48 83 3c c8 00       	cmpq   $0x0,(%rax,%rcx,8)
ffffffff80008a0d:	0f 94 c0             	sete   %al
ffffffff80008a10:	88 85 7f ff ff ff    	mov    %al,-0x81(%rbp)
ffffffff80008a16:	8a 85 7f ff ff ff    	mov    -0x81(%rbp),%al
ffffffff80008a1c:	a8 01                	test   $0x1,%al
ffffffff80008a1e:	75 02                	jne    ffffffff80008a22 <vmm_map+0x282>
ffffffff80008a20:	eb 0e                	jmp    ffffffff80008a30 <vmm_map+0x290>
ffffffff80008a22:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80008a26:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff80008a2a:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff80008a2e:	eb bd                	jmp    ffffffff800089ed <vmm_map+0x24d>
ffffffff80008a30:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff80008a35:	74 1d                	je     ffffffff80008a54 <vmm_map+0x2b4>
ffffffff80008a37:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80008a3b:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80008a3f:	48 8b 4d a0          	mov    -0x60(%rbp),%rcx
ffffffff80008a43:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff80008a47:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff80008a4b:	8b 45 ac             	mov    -0x54(%rbp),%eax
ffffffff80008a4e:	83 e0 fd             	and    $0xfffffffd,%eax
ffffffff80008a51:	89 45 ac             	mov    %eax,-0x54(%rbp)
ffffffff80008a54:	eb 00                	jmp    ffffffff80008a56 <vmm_map+0x2b6>
ffffffff80008a56:	eb 00                	jmp    ffffffff80008a58 <vmm_map+0x2b8>
ffffffff80008a58:	48 83 7d b0 00       	cmpq   $0x0,-0x50(%rbp)
ffffffff80008a5d:	74 60                	je     ffffffff80008abf <vmm_map+0x31f>
ffffffff80008a5f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008a63:	48 8b 38             	mov    (%rax),%rdi
ffffffff80008a66:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80008a6a:	48 03 75 b8          	add    -0x48(%rbp),%rsi
ffffffff80008a6e:	48 8b 55 b0          	mov    -0x50(%rbp),%rdx
ffffffff80008a72:	8b 4d ac             	mov    -0x54(%rbp),%ecx
ffffffff80008a75:	e8 16 eb ff ff       	call   ffffffff80007590 <paging_map>
ffffffff80008a7a:	89 45 94             	mov    %eax,-0x6c(%rbp)
ffffffff80008a7d:	83 7d 94 00          	cmpl   $0x0,-0x6c(%rbp)
ffffffff80008a81:	75 1c                	jne    ffffffff80008a9f <vmm_map+0x2ff>
ffffffff80008a83:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80008a87:	48 c7 45 88 01 00 00 	movq   $0x1,-0x78(%rbp)
ffffffff80008a8e:	00 
ffffffff80008a8f:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff80008a93:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff80008a99:	48 89 45 80          	mov    %rax,-0x80(%rbp)
ffffffff80008a9d:	eb 1e                	jmp    ffffffff80008abd <vmm_map+0x31d>
ffffffff80008a9f:	83 7d 94 00          	cmpl   $0x0,-0x6c(%rbp)
ffffffff80008aa3:	7d 16                	jge    ffffffff80008abb <vmm_map+0x31b>
ffffffff80008aa5:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008aa9:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008aad:	e8 ce 00 00 00       	call   ffffffff80008b80 <spinlock_release>
ffffffff80008ab2:	c7 45 fc f7 ff ff ff 	movl   $0xfffffff7,-0x4(%rbp)
ffffffff80008ab9:	eb 2f                	jmp    ffffffff80008aea <vmm_map+0x34a>
ffffffff80008abb:	eb 00                	jmp    ffffffff80008abd <vmm_map+0x31d>
ffffffff80008abd:	eb 00                	jmp    ffffffff80008abf <vmm_map+0x31f>
ffffffff80008abf:	eb 00                	jmp    ffffffff80008ac1 <vmm_map+0x321>
ffffffff80008ac1:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80008ac5:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff80008acb:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80008acf:	e9 94 fe ff ff       	jmp    ffffffff80008968 <vmm_map+0x1c8>
ffffffff80008ad4:	eb 00                	jmp    ffffffff80008ad6 <vmm_map+0x336>
ffffffff80008ad6:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008ada:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008ade:	e8 9d 00 00 00       	call   ffffffff80008b80 <spinlock_release>
ffffffff80008ae3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80008aea:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80008aed:	48 81 c4 90 00 00 00 	add    $0x90,%rsp
ffffffff80008af4:	5d                   	pop    %rbp
ffffffff80008af5:	c3                   	ret
ffffffff80008af6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80008afd:	00 00 00 

ffffffff80008b00 <is_canonical_address>:
ffffffff80008b00:	55                   	push   %rbp
ffffffff80008b01:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008b04:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80008b08:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80008b0c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80008b10:	e8 8b 10 00 00       	call   ffffffff80009ba0 <is_user_address>
ffffffff80008b15:	88 c1                	mov    %al,%cl
ffffffff80008b17:	b0 01                	mov    $0x1,%al
ffffffff80008b19:	f6 c1 01             	test   $0x1,%cl
ffffffff80008b1c:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80008b1f:	75 0c                	jne    ffffffff80008b2d <is_canonical_address+0x2d>
ffffffff80008b21:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80008b25:	e8 b6 10 00 00       	call   ffffffff80009be0 <is_kernel_address>
ffffffff80008b2a:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80008b2d:	8a 45 f7             	mov    -0x9(%rbp),%al
ffffffff80008b30:	24 01                	and    $0x1,%al
ffffffff80008b32:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80008b36:	5d                   	pop    %rbp
ffffffff80008b37:	c3                   	ret
ffffffff80008b38:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
ffffffff80008b3f:	00 

ffffffff80008b40 <spinlock_acquire>:
ffffffff80008b40:	55                   	push   %rbp
ffffffff80008b41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008b44:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80008b48:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80008b4c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80008b50:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80008b55:	e8 c6 10 00 00       	call   ffffffff80009c20 <atomic_fetch_add_u32>
ffffffff80008b5a:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80008b5d:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80008b61:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80008b65:	e8 e6 10 00 00       	call   ffffffff80009c50 <atomic_load_u32>
ffffffff80008b6a:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff80008b6d:	74 07                	je     ffffffff80008b76 <spinlock_acquire+0x36>
ffffffff80008b6f:	e8 fc 10 00 00       	call   ffffffff80009c70 <cpu_relax>
ffffffff80008b74:	eb e7                	jmp    ffffffff80008b5d <spinlock_acquire+0x1d>
ffffffff80008b76:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80008b7a:	5d                   	pop    %rbp
ffffffff80008b7b:	c3                   	ret
ffffffff80008b7c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80008b80 <spinlock_release>:
ffffffff80008b80:	55                   	push   %rbp
ffffffff80008b81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008b84:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80008b88:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80008b8c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80008b90:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80008b94:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80008b99:	e8 82 10 00 00       	call   ffffffff80009c20 <atomic_fetch_add_u32>
ffffffff80008b9e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80008ba2:	5d                   	pop    %rbp
ffffffff80008ba3:	c3                   	ret
ffffffff80008ba4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80008bab:	00 00 00 00 00 

ffffffff80008bb0 <vmm_unmap>:
ffffffff80008bb0:	55                   	push   %rbp
ffffffff80008bb1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008bb4:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff80008bb8:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80008bbc:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80008bc0:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff80008bc4:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80008bc9:	75 0c                	jne    ffffffff80008bd7 <vmm_unmap+0x27>
ffffffff80008bcb:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff80008bd2:	e9 92 01 00 00       	jmp    ffffffff80008d69 <vmm_unmap+0x1b9>
ffffffff80008bd7:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80008bdc:	74 10                	je     ffffffff80008bee <vmm_unmap+0x3e>
ffffffff80008bde:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008be2:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80008be8:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80008bec:	74 0c                	je     ffffffff80008bfa <vmm_unmap+0x4a>
ffffffff80008bee:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff80008bf5:	e9 6f 01 00 00       	jmp    ffffffff80008d69 <vmm_unmap+0x1b9>
ffffffff80008bfa:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008bfe:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80008c04:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80008c08:	74 0c                	je     ffffffff80008c16 <vmm_unmap+0x66>
ffffffff80008c0a:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff80008c11:	e9 53 01 00 00       	jmp    ffffffff80008d69 <vmm_unmap+0x1b9>
ffffffff80008c16:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008c1a:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008c1e:	e8 1d ff ff ff       	call   ffffffff80008b40 <spinlock_acquire>
ffffffff80008c23:	48 c7 45 d8 00 00 00 	movq   $0x0,-0x28(%rbp)
ffffffff80008c2a:	00 
ffffffff80008c2b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008c2f:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80008c33:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80008c37:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff80008c3c:	0f 84 13 01 00 00    	je     ffffffff80008d55 <vmm_unmap+0x1a5>
ffffffff80008c42:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008c46:	48 8b 00             	mov    (%rax),%rax
ffffffff80008c49:	48 3b 45 e8          	cmp    -0x18(%rbp),%rax
ffffffff80008c4d:	0f 85 e9 00 00 00    	jne    ffffffff80008d3c <vmm_unmap+0x18c>
ffffffff80008c53:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008c57:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff80008c5b:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
ffffffff80008c5f:	0f 85 d7 00 00 00    	jne    ffffffff80008d3c <vmm_unmap+0x18c>
ffffffff80008c65:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff80008c6a:	74 12                	je     ffffffff80008c7e <vmm_unmap+0xce>
ffffffff80008c6c:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008c70:	48 8b 48 28          	mov    0x28(%rax),%rcx
ffffffff80008c74:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80008c78:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff80008c7c:	eb 10                	jmp    ffffffff80008c8e <vmm_unmap+0xde>
ffffffff80008c7e:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008c82:	48 8b 48 28          	mov    0x28(%rax),%rcx
ffffffff80008c86:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008c8a:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff80008c8e:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008c92:	48 8b 00             	mov    (%rax),%rax
ffffffff80008c95:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80008c99:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008c9d:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80008ca1:	48 8b 09             	mov    (%rcx),%rcx
ffffffff80008ca4:	48 8b 55 d0          	mov    -0x30(%rbp),%rdx
ffffffff80008ca8:	48 03 4a 08          	add    0x8(%rdx),%rcx
ffffffff80008cac:	48 39 c8             	cmp    %rcx,%rax
ffffffff80008caf:	73 44                	jae    ffffffff80008cf5 <vmm_unmap+0x145>
ffffffff80008cb1:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008cb5:	48 8b 38             	mov    (%rax),%rdi
ffffffff80008cb8:	48 8b 75 c8          	mov    -0x38(%rbp),%rsi
ffffffff80008cbc:	e8 6f ed ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff80008cc1:	83 f8 00             	cmp    $0x0,%eax
ffffffff80008cc4:	75 1d                	jne    ffffffff80008ce3 <vmm_unmap+0x133>
ffffffff80008cc6:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80008cca:	48 c7 45 c0 01 00 00 	movq   $0x1,-0x40(%rbp)
ffffffff80008cd1:	00 
ffffffff80008cd2:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80008cd6:	48 f7 d8             	neg    %rax
ffffffff80008cd9:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff80008cdf:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80008ce3:	eb 00                	jmp    ffffffff80008ce5 <vmm_unmap+0x135>
ffffffff80008ce5:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008ce9:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff80008cef:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80008cf3:	eb a4                	jmp    ffffffff80008c99 <vmm_unmap+0xe9>
ffffffff80008cf5:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008cf9:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008cfd:	48 8b 30             	mov    (%rax),%rsi
ffffffff80008d00:	48 8b 50 08          	mov    0x8(%rax),%rdx
ffffffff80008d04:	e8 b7 10 00 00       	call   ffffffff80009dc0 <tlb_shootdown>
ffffffff80008d09:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008d0d:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff80008d11:	e8 3a f7 ff ff       	call   ffffffff80008450 <vmo_destroy>
ffffffff80008d16:	48 8b 3d 03 5e 33 00 	mov    0x335e03(%rip),%rdi        # ffffffff8033eb20 <vma_cache>
ffffffff80008d1d:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80008d21:	e8 8a de ff ff       	call   ffffffff80006bb0 <kmem_cache_free>
ffffffff80008d26:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008d2a:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008d2e:	e8 4d fe ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80008d33:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80008d3a:	eb 2d                	jmp    ffffffff80008d69 <vmm_unmap+0x1b9>
ffffffff80008d3c:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008d40:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80008d44:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008d48:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80008d4c:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80008d50:	e9 e2 fe ff ff       	jmp    ffffffff80008c37 <vmm_unmap+0x87>
ffffffff80008d55:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008d59:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008d5d:	e8 1e fe ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80008d62:	c7 45 fc fc ff ff ff 	movl   $0xfffffffc,-0x4(%rbp)
ffffffff80008d69:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80008d6c:	48 83 c4 50          	add    $0x50,%rsp
ffffffff80008d70:	5d                   	pop    %rbp
ffffffff80008d71:	c3                   	ret
ffffffff80008d72:	66 66 66 66 66 2e 0f 	data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80008d79:	1f 84 00 00 00 00 00 

ffffffff80008d80 <vmm_remap>:
ffffffff80008d80:	55                   	push   %rbp
ffffffff80008d81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80008d84:	48 81 ec a0 00 00 00 	sub    $0xa0,%rsp
ffffffff80008d8b:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff80008d8f:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff80008d93:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff80008d97:	48 89 4d d8          	mov    %rcx,-0x28(%rbp)
ffffffff80008d9b:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
ffffffff80008d9f:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff80008da4:	75 0c                	jne    ffffffff80008db2 <vmm_remap+0x32>
ffffffff80008da6:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff80008dad:	e9 c7 03 00 00       	jmp    ffffffff80009179 <vmm_remap+0x3f9>
ffffffff80008db2:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff80008db7:	74 27                	je     ffffffff80008de0 <vmm_remap+0x60>
ffffffff80008db9:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff80008dbe:	74 20                	je     ffffffff80008de0 <vmm_remap+0x60>
ffffffff80008dc0:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff80008dc4:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80008dca:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80008dce:	75 10                	jne    ffffffff80008de0 <vmm_remap+0x60>
ffffffff80008dd0:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80008dd4:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80008dda:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80008dde:	74 0c                	je     ffffffff80008dec <vmm_remap+0x6c>
ffffffff80008de0:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff80008de7:	e9 8d 03 00 00       	jmp    ffffffff80009179 <vmm_remap+0x3f9>
ffffffff80008dec:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008df0:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80008df6:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80008dfa:	75 10                	jne    ffffffff80008e0c <vmm_remap+0x8c>
ffffffff80008dfc:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80008e00:	48 25 ff 0f 00 00    	and    $0xfff,%rax
ffffffff80008e06:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80008e0a:	74 0c                	je     ffffffff80008e18 <vmm_remap+0x98>
ffffffff80008e0c:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff80008e13:	e9 61 03 00 00       	jmp    ffffffff80009179 <vmm_remap+0x3f9>
ffffffff80008e18:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008e1c:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008e20:	e8 1b fd ff ff       	call   ffffffff80008b40 <spinlock_acquire>
ffffffff80008e25:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008e29:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff80008e2d:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80008e31:	48 c7 45 c0 00 00 00 	movq   $0x0,-0x40(%rbp)
ffffffff80008e38:	00 
ffffffff80008e39:	48 83 7d c8 00       	cmpq   $0x0,-0x38(%rbp)
ffffffff80008e3e:	74 33                	je     ffffffff80008e73 <vmm_remap+0xf3>
ffffffff80008e40:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008e44:	48 8b 00             	mov    (%rax),%rax
ffffffff80008e47:	48 3b 45 e8          	cmp    -0x18(%rbp),%rax
ffffffff80008e4b:	75 10                	jne    ffffffff80008e5d <vmm_remap+0xdd>
ffffffff80008e4d:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008e51:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff80008e55:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
ffffffff80008e59:	75 02                	jne    ffffffff80008e5d <vmm_remap+0xdd>
ffffffff80008e5b:	eb 16                	jmp    ffffffff80008e73 <vmm_remap+0xf3>
ffffffff80008e5d:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008e61:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80008e65:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008e69:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80008e6d:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff80008e71:	eb c6                	jmp    ffffffff80008e39 <vmm_remap+0xb9>
ffffffff80008e73:	48 83 7d c8 00       	cmpq   $0x0,-0x38(%rbp)
ffffffff80008e78:	75 19                	jne    ffffffff80008e93 <vmm_remap+0x113>
ffffffff80008e7a:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008e7e:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008e82:	e8 f9 fc ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80008e87:	c7 45 fc fc ff ff ff 	movl   $0xfffffffc,-0x4(%rbp)
ffffffff80008e8e:	e9 e6 02 00 00       	jmp    ffffffff80009179 <vmm_remap+0x3f9>
ffffffff80008e93:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008e97:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80008e9b:	48 03 45 d0          	add    -0x30(%rbp),%rax
ffffffff80008e9f:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff80008ea3:	48 8b 49 18          	mov    0x18(%rcx),%rcx
ffffffff80008ea7:	48 3b 41 18          	cmp    0x18(%rcx),%rax
ffffffff80008eab:	76 19                	jbe    ffffffff80008ec6 <vmm_remap+0x146>
ffffffff80008ead:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008eb1:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008eb5:	e8 c6 fc ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80008eba:	c7 45 fc fb ff ff ff 	movl   $0xfffffffb,-0x4(%rbp)
ffffffff80008ec1:	e9 b3 02 00 00       	jmp    ffffffff80009179 <vmm_remap+0x3f9>
ffffffff80008ec6:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff80008ecb:	74 12                	je     ffffffff80008edf <vmm_remap+0x15f>
ffffffff80008ecd:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008ed1:	48 8b 48 28          	mov    0x28(%rax),%rcx
ffffffff80008ed5:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80008ed9:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff80008edd:	eb 10                	jmp    ffffffff80008eef <vmm_remap+0x16f>
ffffffff80008edf:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008ee3:	48 8b 48 28          	mov    0x28(%rax),%rcx
ffffffff80008ee7:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008eeb:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff80008eef:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008ef3:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff80008ef7:	48 8b 55 d0          	mov    -0x30(%rbp),%rdx
ffffffff80008efb:	e8 20 f8 ff ff       	call   ffffffff80008720 <check_overlap>
ffffffff80008f00:	a8 01                	test   $0x1,%al
ffffffff80008f02:	75 02                	jne    ffffffff80008f06 <vmm_remap+0x186>
ffffffff80008f04:	eb 35                	jmp    ffffffff80008f3b <vmm_remap+0x1bb>
ffffffff80008f06:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008f0a:	48 8b 48 10          	mov    0x10(%rax),%rcx
ffffffff80008f0e:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008f12:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff80008f16:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff80008f1a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008f1e:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff80008f22:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008f26:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80008f2a:	e8 51 fc ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80008f2f:	c7 45 fc fa ff ff ff 	movl   $0xfffffffa,-0x4(%rbp)
ffffffff80008f36:	e9 3e 02 00 00       	jmp    ffffffff80009179 <vmm_remap+0x3f9>
ffffffff80008f3b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80008f3f:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80008f43:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80008f47:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff80008f4b:	48 03 4d e0          	add    -0x20(%rbp),%rcx
ffffffff80008f4f:	48 39 c8             	cmp    %rcx,%rax
ffffffff80008f52:	73 44                	jae    ffffffff80008f98 <vmm_remap+0x218>
ffffffff80008f54:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80008f58:	48 8b 38             	mov    (%rax),%rdi
ffffffff80008f5b:	48 8b 75 b8          	mov    -0x48(%rbp),%rsi
ffffffff80008f5f:	e8 cc ea ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff80008f64:	83 f8 00             	cmp    $0x0,%eax
ffffffff80008f67:	75 1d                	jne    ffffffff80008f86 <vmm_remap+0x206>
ffffffff80008f69:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80008f6d:	48 c7 45 b0 01 00 00 	movq   $0x1,-0x50(%rbp)
ffffffff80008f74:	00 
ffffffff80008f75:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff80008f79:	48 f7 d8             	neg    %rax
ffffffff80008f7c:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff80008f82:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff80008f86:	eb 00                	jmp    ffffffff80008f88 <vmm_remap+0x208>
ffffffff80008f88:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80008f8c:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff80008f92:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80008f96:	eb ab                	jmp    ffffffff80008f43 <vmm_remap+0x1c3>
ffffffff80008f98:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80008f9c:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80008fa0:	48 8b 55 e0          	mov    -0x20(%rbp),%rdx
ffffffff80008fa4:	e8 17 0e 00 00       	call   ffffffff80009dc0 <tlb_shootdown>
ffffffff80008fa9:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff80008fad:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008fb1:	48 89 08             	mov    %rcx,(%rax)
ffffffff80008fb4:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
ffffffff80008fb8:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008fbc:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff80008fc0:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008fc4:	83 78 10 00          	cmpl   $0x0,0x10(%rax)
ffffffff80008fc8:	0f 84 7b 01 00 00    	je     ffffffff80009149 <vmm_remap+0x3c9>
ffffffff80008fce:	48 c7 45 a0 00 00 00 	movq   $0x0,-0x60(%rbp)
ffffffff80008fd5:	00 
ffffffff80008fd6:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80008fda:	48 3b 45 d0          	cmp    -0x30(%rbp),%rax
ffffffff80008fde:	0f 83 63 01 00 00    	jae    ffffffff80009147 <vmm_remap+0x3c7>
ffffffff80008fe4:	48 c7 45 98 00 00 00 	movq   $0x0,-0x68(%rbp)
ffffffff80008feb:	00 
ffffffff80008fec:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008ff0:	8b 40 10             	mov    0x10(%rax),%eax
ffffffff80008ff3:	89 45 94             	mov    %eax,-0x6c(%rbp)
ffffffff80008ff6:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80008ffa:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80008ffe:	83 78 10 01          	cmpl   $0x1,0x10(%rax)
ffffffff80009002:	75 21                	jne    ffffffff80009025 <vmm_remap+0x2a5>
ffffffff80009004:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80009008:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff8000900c:	48 8b 40 40          	mov    0x40(%rax),%rax
ffffffff80009010:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff80009014:	48 03 41 20          	add    0x20(%rcx),%rax
ffffffff80009018:	48 03 45 a0          	add    -0x60(%rbp),%rax
ffffffff8000901c:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff80009020:	e9 c1 00 00 00       	jmp    ffffffff800090e6 <vmm_remap+0x366>
ffffffff80009025:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80009029:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff8000902d:	48 03 45 a0          	add    -0x60(%rbp),%rax
ffffffff80009031:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff80009035:	48 89 45 88          	mov    %rax,-0x78(%rbp)
ffffffff80009039:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff8000903d:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80009041:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80009045:	48 8b 4d 88          	mov    -0x78(%rbp),%rcx
ffffffff80009049:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff8000904d:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff80009051:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff80009056:	0f 85 88 00 00 00    	jne    ffffffff800090e4 <vmm_remap+0x364>
ffffffff8000905c:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80009060:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80009064:	48 83 78 38 00       	cmpq   $0x0,0x38(%rax)
ffffffff80009069:	74 79                	je     ffffffff800090e4 <vmm_remap+0x364>
ffffffff8000906b:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff8000906f:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80009073:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff80009077:	48 89 45 80          	mov    %rax,-0x80(%rbp)
ffffffff8000907b:	31 c0                	xor    %eax,%eax
ffffffff8000907d:	48 83 7d 80 00       	cmpq   $0x0,-0x80(%rbp)
ffffffff80009082:	88 85 6f ff ff ff    	mov    %al,-0x91(%rbp)
ffffffff80009088:	74 1a                	je     ffffffff800090a4 <vmm_remap+0x324>
ffffffff8000908a:	48 8b 45 80          	mov    -0x80(%rbp),%rax
ffffffff8000908e:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80009092:	48 8b 4d 88          	mov    -0x78(%rbp),%rcx
ffffffff80009096:	48 83 3c c8 00       	cmpq   $0x0,(%rax,%rcx,8)
ffffffff8000909b:	0f 94 c0             	sete   %al
ffffffff8000909e:	88 85 6f ff ff ff    	mov    %al,-0x91(%rbp)
ffffffff800090a4:	8a 85 6f ff ff ff    	mov    -0x91(%rbp),%al
ffffffff800090aa:	a8 01                	test   $0x1,%al
ffffffff800090ac:	75 02                	jne    ffffffff800090b0 <vmm_remap+0x330>
ffffffff800090ae:	eb 0e                	jmp    ffffffff800090be <vmm_remap+0x33e>
ffffffff800090b0:	48 8b 45 80          	mov    -0x80(%rbp),%rax
ffffffff800090b4:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff800090b8:	48 89 45 80          	mov    %rax,-0x80(%rbp)
ffffffff800090bc:	eb bd                	jmp    ffffffff8000907b <vmm_remap+0x2fb>
ffffffff800090be:	48 83 7d 80 00       	cmpq   $0x0,-0x80(%rbp)
ffffffff800090c3:	74 1d                	je     ffffffff800090e2 <vmm_remap+0x362>
ffffffff800090c5:	48 8b 45 80          	mov    -0x80(%rbp),%rax
ffffffff800090c9:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800090cd:	48 8b 4d 88          	mov    -0x78(%rbp),%rcx
ffffffff800090d1:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800090d5:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff800090d9:	8b 45 94             	mov    -0x6c(%rbp),%eax
ffffffff800090dc:	83 e0 fd             	and    $0xfffffffd,%eax
ffffffff800090df:	89 45 94             	mov    %eax,-0x6c(%rbp)
ffffffff800090e2:	eb 00                	jmp    ffffffff800090e4 <vmm_remap+0x364>
ffffffff800090e4:	eb 00                	jmp    ffffffff800090e6 <vmm_remap+0x366>
ffffffff800090e6:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff800090eb:	74 45                	je     ffffffff80009132 <vmm_remap+0x3b2>
ffffffff800090ed:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800090f1:	48 8b 38             	mov    (%rax),%rdi
ffffffff800090f4:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff800090f8:	48 03 75 a0          	add    -0x60(%rbp),%rsi
ffffffff800090fc:	48 8b 55 98          	mov    -0x68(%rbp),%rdx
ffffffff80009100:	8b 4d 94             	mov    -0x6c(%rbp),%ecx
ffffffff80009103:	e8 88 e4 ff ff       	call   ffffffff80007590 <paging_map>
ffffffff80009108:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000910b:	75 23                	jne    ffffffff80009130 <vmm_remap+0x3b0>
ffffffff8000910d:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80009111:	48 c7 85 78 ff ff ff 	movq   $0x1,-0x88(%rbp)
ffffffff80009118:	01 00 00 00 
ffffffff8000911c:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80009123:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff80009129:	48 89 85 70 ff ff ff 	mov    %rax,-0x90(%rbp)
ffffffff80009130:	eb 00                	jmp    ffffffff80009132 <vmm_remap+0x3b2>
ffffffff80009132:	eb 00                	jmp    ffffffff80009134 <vmm_remap+0x3b4>
ffffffff80009134:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff80009138:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff8000913e:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff80009142:	e9 8f fe ff ff       	jmp    ffffffff80008fd6 <vmm_remap+0x256>
ffffffff80009147:	eb 00                	jmp    ffffffff80009149 <vmm_remap+0x3c9>
ffffffff80009149:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000914d:	48 8b 48 10          	mov    0x10(%rax),%rcx
ffffffff80009151:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80009155:	48 89 48 28          	mov    %rcx,0x28(%rax)
ffffffff80009159:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
ffffffff8000915d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80009161:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff80009165:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80009169:	48 83 c7 08          	add    $0x8,%rdi
ffffffff8000916d:	e8 0e fa ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009172:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80009179:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff8000917c:	48 81 c4 a0 00 00 00 	add    $0xa0,%rsp
ffffffff80009183:	5d                   	pop    %rbp
ffffffff80009184:	c3                   	ret
ffffffff80009185:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000918c:	00 00 00 00 

ffffffff80009190 <vmm_protect>:
ffffffff80009190:	55                   	push   %rbp
ffffffff80009191:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009194:	48 81 ec 80 00 00 00 	sub    $0x80,%rsp
ffffffff8000919b:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000919f:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff800091a3:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff800091a7:	89 4d dc             	mov    %ecx,-0x24(%rbp)
ffffffff800091aa:	48 83 7d f0 00       	cmpq   $0x0,-0x10(%rbp)
ffffffff800091af:	75 0c                	jne    ffffffff800091bd <vmm_protect+0x2d>
ffffffff800091b1:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff800091b8:	e9 e3 01 00 00       	jmp    ffffffff800093a0 <vmm_protect+0x210>
ffffffff800091bd:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800091c0:	83 e0 02             	and    $0x2,%eax
ffffffff800091c3:	83 f8 00             	cmp    $0x0,%eax
ffffffff800091c6:	74 17                	je     ffffffff800091df <vmm_protect+0x4f>
ffffffff800091c8:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff800091cb:	83 e0 04             	and    $0x4,%eax
ffffffff800091ce:	83 f8 00             	cmp    $0x0,%eax
ffffffff800091d1:	74 0c                	je     ffffffff800091df <vmm_protect+0x4f>
ffffffff800091d3:	c7 45 fc fb ff ff ff 	movl   $0xfffffffb,-0x4(%rbp)
ffffffff800091da:	e9 c1 01 00 00       	jmp    ffffffff800093a0 <vmm_protect+0x210>
ffffffff800091df:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800091e3:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800091e7:	e8 54 f9 ff ff       	call   ffffffff80008b40 <spinlock_acquire>
ffffffff800091ec:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800091f0:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff800091f4:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff800091f8:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff800091fd:	0f 84 89 01 00 00    	je     ffffffff8000938c <vmm_protect+0x1fc>
ffffffff80009203:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80009207:	48 8b 00             	mov    (%rax),%rax
ffffffff8000920a:	48 3b 45 e8          	cmp    -0x18(%rbp),%rax
ffffffff8000920e:	0f 85 67 01 00 00    	jne    ffffffff8000937b <vmm_protect+0x1eb>
ffffffff80009214:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80009218:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff8000921c:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
ffffffff80009220:	0f 85 55 01 00 00    	jne    ffffffff8000937b <vmm_protect+0x1eb>
ffffffff80009226:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff80009229:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff8000922d:	89 48 10             	mov    %ecx,0x10(%rax)
ffffffff80009230:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
ffffffff80009234:	0f 84 be 00 00 00    	je     ffffffff800092f8 <vmm_protect+0x168>
ffffffff8000923a:	48 c7 45 c8 00 00 00 	movq   $0x0,-0x38(%rbp)
ffffffff80009241:	00 
ffffffff80009242:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff80009246:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
ffffffff8000924a:	0f 83 a6 00 00 00    	jae    ffffffff800092f6 <vmm_protect+0x166>
ffffffff80009250:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80009254:	48 8b 38             	mov    (%rax),%rdi
ffffffff80009257:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000925b:	48 03 75 c8          	add    -0x38(%rbp),%rsi
ffffffff8000925f:	e8 9c e9 ff ff       	call   ffffffff80007c00 <paging_get_phys>
ffffffff80009264:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80009268:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff8000926d:	74 72                	je     ffffffff800092e1 <vmm_protect+0x151>
ffffffff8000926f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80009273:	48 8b 38             	mov    (%rax),%rdi
ffffffff80009276:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000927a:	48 03 75 c8          	add    -0x38(%rbp),%rsi
ffffffff8000927e:	e8 ad e7 ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff80009283:	83 f8 00             	cmp    $0x0,%eax
ffffffff80009286:	75 1d                	jne    ffffffff800092a5 <vmm_protect+0x115>
ffffffff80009288:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff8000928c:	48 c7 45 b8 01 00 00 	movq   $0x1,-0x48(%rbp)
ffffffff80009293:	00 
ffffffff80009294:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff80009298:	48 f7 d8             	neg    %rax
ffffffff8000929b:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff800092a1:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff800092a5:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff800092a9:	48 8b 38             	mov    (%rax),%rdi
ffffffff800092ac:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff800092b0:	48 03 75 c8          	add    -0x38(%rbp),%rsi
ffffffff800092b4:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
ffffffff800092b8:	8b 4d dc             	mov    -0x24(%rbp),%ecx
ffffffff800092bb:	e8 d0 e2 ff ff       	call   ffffffff80007590 <paging_map>
ffffffff800092c0:	83 f8 00             	cmp    $0x0,%eax
ffffffff800092c3:	75 1a                	jne    ffffffff800092df <vmm_protect+0x14f>
ffffffff800092c5:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff800092c9:	48 c7 45 a8 01 00 00 	movq   $0x1,-0x58(%rbp)
ffffffff800092d0:	00 
ffffffff800092d1:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff800092d5:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff800092db:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff800092df:	eb 00                	jmp    ffffffff800092e1 <vmm_protect+0x151>
ffffffff800092e1:	eb 00                	jmp    ffffffff800092e3 <vmm_protect+0x153>
ffffffff800092e3:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff800092e7:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff800092ed:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff800092f1:	e9 4c ff ff ff       	jmp    ffffffff80009242 <vmm_protect+0xb2>
ffffffff800092f6:	eb 5c                	jmp    ffffffff80009354 <vmm_protect+0x1c4>
ffffffff800092f8:	48 c7 45 98 00 00 00 	movq   $0x0,-0x68(%rbp)
ffffffff800092ff:	00 
ffffffff80009300:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80009304:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
ffffffff80009308:	73 48                	jae    ffffffff80009352 <vmm_protect+0x1c2>
ffffffff8000930a:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000930e:	48 8b 38             	mov    (%rax),%rdi
ffffffff80009311:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80009315:	48 03 75 98          	add    -0x68(%rbp),%rsi
ffffffff80009319:	e8 12 e7 ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff8000931e:	83 f8 00             	cmp    $0x0,%eax
ffffffff80009321:	75 1d                	jne    ffffffff80009340 <vmm_protect+0x1b0>
ffffffff80009323:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff80009327:	48 c7 45 90 01 00 00 	movq   $0x1,-0x70(%rbp)
ffffffff8000932e:	00 
ffffffff8000932f:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff80009333:	48 f7 d8             	neg    %rax
ffffffff80009336:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff8000933c:	48 89 45 88          	mov    %rax,-0x78(%rbp)
ffffffff80009340:	eb 00                	jmp    ffffffff80009342 <vmm_protect+0x1b2>
ffffffff80009342:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80009346:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff8000934c:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff80009350:	eb ae                	jmp    ffffffff80009300 <vmm_protect+0x170>
ffffffff80009352:	eb 00                	jmp    ffffffff80009354 <vmm_protect+0x1c4>
ffffffff80009354:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80009358:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000935c:	48 8b 55 e0          	mov    -0x20(%rbp),%rdx
ffffffff80009360:	e8 5b 0a 00 00       	call   ffffffff80009dc0 <tlb_shootdown>
ffffffff80009365:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80009369:	48 83 c7 08          	add    $0x8,%rdi
ffffffff8000936d:	e8 0e f8 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009372:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80009379:	eb 25                	jmp    ffffffff800093a0 <vmm_protect+0x210>
ffffffff8000937b:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff8000937f:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80009383:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80009387:	e9 6c fe ff ff       	jmp    ffffffff800091f8 <vmm_protect+0x68>
ffffffff8000938c:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80009390:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80009394:	e8 e7 f7 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009399:	c7 45 fc fc ff ff ff 	movl   $0xfffffffc,-0x4(%rbp)
ffffffff800093a0:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff800093a3:	48 81 c4 80 00 00 00 	add    $0x80,%rsp
ffffffff800093aa:	5d                   	pop    %rbp
ffffffff800093ab:	c3                   	ret
ffffffff800093ac:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff800093b0 <page_fault_handler>:
ffffffff800093b0:	55                   	push   %rbp
ffffffff800093b1:	48 89 e5             	mov    %rsp,%rbp
ffffffff800093b4:	48 81 ec 20 01 00 00 	sub    $0x120,%rsp
ffffffff800093bb:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff800093bf:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff800093c3:	e8 38 b3 ff ff       	call   ffffffff80004700 <thread_get_current>
ffffffff800093c8:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff800093cc:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff800093d1:	74 0b                	je     ffffffff800093de <page_fault_handler+0x2e>
ffffffff800093d3:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800093d7:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
ffffffff800093dc:	75 18                	jne    ffffffff800093f6 <page_fault_handler+0x46>
ffffffff800093de:	48 c7 c7 bc c0 00 80 	mov    $0xffffffff8000c0bc,%rdi
ffffffff800093e5:	e8 86 7c ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800093ea:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff800093f1:	e9 6e 07 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff800093f6:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff800093fa:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff800093fe:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff80009402:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80009406:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff8000940b:	75 42                	jne    ffffffff8000944f <page_fault_handler+0x9f>
ffffffff8000940d:	48 c7 c7 a3 b9 00 80 	mov    $0xffffffff8000b9a3,%rdi
ffffffff80009414:	e8 57 7c ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80009419:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000941d:	e8 7e 7b ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80009422:	48 c7 c7 1f b9 00 80 	mov    $0xffffffff8000b91f,%rdi
ffffffff80009429:	e8 42 7c ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000942e:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff80009432:	e8 69 7b ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff80009437:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff8000943e:	e8 2d 7c ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80009443:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000944a:	e9 15 07 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff8000944f:	48 b8 00 f0 ff ff ff 	movabs $0xffffffffff000,%rax
ffffffff80009456:	ff 0f 00 
ffffffff80009459:	48 23 45 f0          	and    -0x10(%rbp),%rax
ffffffff8000945d:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80009461:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80009465:	48 83 e0 02          	and    $0x2,%rax
ffffffff80009469:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff8000946d:	0f 95 c0             	setne  %al
ffffffff80009470:	24 01                	and    $0x1,%al
ffffffff80009472:	88 45 cf             	mov    %al,-0x31(%rbp)
ffffffff80009475:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80009479:	48 83 e0 04          	and    $0x4,%rax
ffffffff8000947d:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80009481:	0f 95 c0             	setne  %al
ffffffff80009484:	24 01                	and    $0x1,%al
ffffffff80009486:	88 45 ce             	mov    %al,-0x32(%rbp)
ffffffff80009489:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000948d:	48 83 e0 10          	and    $0x10,%rax
ffffffff80009491:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80009495:	0f 95 c0             	setne  %al
ffffffff80009498:	24 01                	and    $0x1,%al
ffffffff8000949a:	88 45 cd             	mov    %al,-0x33(%rbp)
ffffffff8000949d:	48 c7 c7 c9 b9 00 80 	mov    $0xffffffff8000b9c9,%rdi
ffffffff800094a4:	e8 c7 7b ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800094a9:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff800094ad:	e8 ee 7a ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff800094b2:	48 c7 c7 1f b9 00 80 	mov    $0xffffffff8000b91f,%rdi
ffffffff800094b9:	e8 b2 7b ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800094be:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff800094c2:	e8 d9 7a ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff800094c7:	48 c7 c7 77 be 00 80 	mov    $0xffffffff8000be77,%rdi
ffffffff800094ce:	e8 9d 7b ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800094d3:	8a 45 cf             	mov    -0x31(%rbp),%al
ffffffff800094d6:	24 01                	and    $0x1,%al
ffffffff800094d8:	0f b6 c0             	movzbl %al,%eax
ffffffff800094db:	89 c7                	mov    %eax,%edi
ffffffff800094dd:	e8 be 7a ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff800094e2:	48 c7 c7 25 b9 00 80 	mov    $0xffffffff8000b925,%rdi
ffffffff800094e9:	e8 82 7b ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800094ee:	8a 45 ce             	mov    -0x32(%rbp),%al
ffffffff800094f1:	24 01                	and    $0x1,%al
ffffffff800094f3:	0f b6 c0             	movzbl %al,%eax
ffffffff800094f6:	89 c7                	mov    %eax,%edi
ffffffff800094f8:	e8 a3 7a ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff800094fd:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff80009504:	e8 67 7b ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80009509:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000950d:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80009511:	e8 2a f6 ff ff       	call   ffffffff80008b40 <spinlock_acquire>
ffffffff80009516:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000951a:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff8000951e:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80009522:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff80009527:	0f 84 17 06 00 00    	je     ffffffff80009b44 <page_fault_handler+0x794>
ffffffff8000952d:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80009531:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
ffffffff80009535:	48 3b 01             	cmp    (%rcx),%rax
ffffffff80009538:	0f 82 f5 05 00 00    	jb     ffffffff80009b33 <page_fault_handler+0x783>
ffffffff8000953e:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80009542:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
ffffffff80009546:	48 8b 09             	mov    (%rcx),%rcx
ffffffff80009549:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
ffffffff8000954d:	48 03 4a 08          	add    0x8(%rdx),%rcx
ffffffff80009551:	48 39 c8             	cmp    %rcx,%rax
ffffffff80009554:	0f 83 d9 05 00 00    	jae    ffffffff80009b33 <page_fault_handler+0x783>
ffffffff8000955a:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000955e:	83 78 10 00          	cmpl   $0x0,0x10(%rax)
ffffffff80009562:	75 25                	jne    ffffffff80009589 <page_fault_handler+0x1d9>
ffffffff80009564:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009568:	48 83 c7 08          	add    $0x8,%rdi
ffffffff8000956c:	e8 0f f6 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009571:	48 c7 c7 7e b1 00 80 	mov    $0xffffffff8000b17e,%rdi
ffffffff80009578:	e8 f3 7a ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000957d:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff80009584:	e9 db 05 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff80009589:	f6 45 cf 01          	testb  $0x1,-0x31(%rbp)
ffffffff8000958d:	74 34                	je     ffffffff800095c3 <page_fault_handler+0x213>
ffffffff8000958f:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009593:	8b 40 10             	mov    0x10(%rax),%eax
ffffffff80009596:	83 e0 02             	and    $0x2,%eax
ffffffff80009599:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000959c:	75 25                	jne    ffffffff800095c3 <page_fault_handler+0x213>
ffffffff8000959e:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff800095a2:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800095a6:	e8 d5 f5 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff800095ab:	48 c7 c7 c6 bb 00 80 	mov    $0xffffffff8000bbc6,%rdi
ffffffff800095b2:	e8 b9 7a ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800095b7:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff800095be:	e9 a1 05 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff800095c3:	f6 45 cd 01          	testb  $0x1,-0x33(%rbp)
ffffffff800095c7:	74 34                	je     ffffffff800095fd <page_fault_handler+0x24d>
ffffffff800095c9:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800095cd:	8b 40 10             	mov    0x10(%rax),%eax
ffffffff800095d0:	83 e0 04             	and    $0x4,%eax
ffffffff800095d3:	83 f8 00             	cmp    $0x0,%eax
ffffffff800095d6:	75 25                	jne    ffffffff800095fd <page_fault_handler+0x24d>
ffffffff800095d8:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff800095dc:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800095e0:	e8 9b f5 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff800095e5:	48 c7 c7 af bc 00 80 	mov    $0xffffffff8000bcaf,%rdi
ffffffff800095ec:	e8 7f 7a ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff800095f1:	c7 45 fc fc ff ff ff 	movl   $0xfffffffc,-0x4(%rbp)
ffffffff800095f8:	e9 67 05 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff800095fd:	f6 45 ce 01          	testb  $0x1,-0x32(%rbp)
ffffffff80009601:	74 34                	je     ffffffff80009637 <page_fault_handler+0x287>
ffffffff80009603:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009607:	8b 40 10             	mov    0x10(%rax),%eax
ffffffff8000960a:	83 e0 08             	and    $0x8,%eax
ffffffff8000960d:	83 f8 00             	cmp    $0x0,%eax
ffffffff80009610:	75 25                	jne    ffffffff80009637 <page_fault_handler+0x287>
ffffffff80009612:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009616:	48 83 c7 08          	add    $0x8,%rdi
ffffffff8000961a:	e8 61 f5 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff8000961f:	48 c7 c7 76 bf 00 80 	mov    $0xffffffff8000bf76,%rdi
ffffffff80009626:	e8 45 7a ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000962b:	c7 45 fc f9 ff ff ff 	movl   $0xfffffff9,-0x4(%rbp)
ffffffff80009632:	e9 2d 05 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff80009637:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff8000963b:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
ffffffff8000963f:	48 2b 01             	sub    (%rcx),%rax
ffffffff80009642:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff80009646:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000964a:	48 8b 40 20          	mov    0x20(%rax),%rax
ffffffff8000964e:	48 03 45 b8          	add    -0x48(%rbp),%rax
ffffffff80009652:	48 c1 e8 0c          	shr    $0xc,%rax
ffffffff80009656:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff8000965a:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000965e:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80009662:	83 78 10 00          	cmpl   $0x0,0x10(%rax)
ffffffff80009666:	0f 85 c9 03 00 00    	jne    ffffffff80009a35 <page_fault_handler+0x685>
ffffffff8000966c:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009670:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff80009674:	48 83 c7 20          	add    $0x20,%rdi
ffffffff80009678:	e8 c3 f4 ff ff       	call   ffffffff80008b40 <spinlock_acquire>
ffffffff8000967d:	48 c7 45 a8 00 00 00 	movq   $0x0,-0x58(%rbp)
ffffffff80009684:	00 
ffffffff80009685:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009689:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff8000968d:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff80009691:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff80009695:	31 c0                	xor    %eax,%eax
ffffffff80009697:	48 83 7d a0 00       	cmpq   $0x0,-0x60(%rbp)
ffffffff8000969c:	88 85 ef fe ff ff    	mov    %al,-0x111(%rbp)
ffffffff800096a2:	74 1a                	je     ffffffff800096be <page_fault_handler+0x30e>
ffffffff800096a4:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800096a8:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800096ac:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff800096b0:	48 83 3c c8 00       	cmpq   $0x0,(%rax,%rcx,8)
ffffffff800096b5:	0f 94 c0             	sete   %al
ffffffff800096b8:	88 85 ef fe ff ff    	mov    %al,-0x111(%rbp)
ffffffff800096be:	8a 85 ef fe ff ff    	mov    -0x111(%rbp),%al
ffffffff800096c4:	a8 01                	test   $0x1,%al
ffffffff800096c6:	75 02                	jne    ffffffff800096ca <page_fault_handler+0x31a>
ffffffff800096c8:	eb 0e                	jmp    ffffffff800096d8 <page_fault_handler+0x328>
ffffffff800096ca:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800096ce:	48 8b 40 38          	mov    0x38(%rax),%rax
ffffffff800096d2:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff800096d6:	eb bd                	jmp    ffffffff80009695 <page_fault_handler+0x2e5>
ffffffff800096d8:	48 83 7d a0 00       	cmpq   $0x0,-0x60(%rbp)
ffffffff800096dd:	74 14                	je     ffffffff800096f3 <page_fault_handler+0x343>
ffffffff800096df:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff800096e3:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800096e7:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff800096eb:	48 8b 04 c8          	mov    (%rax,%rcx,8),%rax
ffffffff800096ef:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff800096f3:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800096f7:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff800096fb:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800096ff:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff80009703:	48 83 3c c8 00       	cmpq   $0x0,(%rax,%rcx,8)
ffffffff80009708:	0f 85 6e 02 00 00    	jne    ffffffff8000997c <page_fault_handler+0x5cc>
ffffffff8000970e:	f6 45 cf 01          	testb  $0x1,-0x31(%rbp)
ffffffff80009712:	75 0b                	jne    ffffffff8000971f <page_fault_handler+0x36f>
ffffffff80009714:	48 83 7d a8 00       	cmpq   $0x0,-0x58(%rbp)
ffffffff80009719:	0f 85 a5 01 00 00    	jne    ffffffff800098c4 <page_fault_handler+0x514>
ffffffff8000971f:	e8 5c c4 ff ff       	call   ffffffff80005b80 <pmm_alloc>
ffffffff80009724:	48 89 45 98          	mov    %rax,-0x68(%rbp)
ffffffff80009728:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
ffffffff8000972d:	75 36                	jne    ffffffff80009765 <page_fault_handler+0x3b5>
ffffffff8000972f:	48 c7 c7 36 b2 00 80 	mov    $0xffffffff8000b236,%rdi
ffffffff80009736:	e8 35 79 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000973b:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000973f:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff80009743:	48 83 c7 20          	add    $0x20,%rdi
ffffffff80009747:	e8 34 f4 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff8000974c:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009750:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80009754:	e8 27 f4 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009759:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff80009760:	e9 ff 03 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff80009765:	48 8b 45 98          	mov    -0x68(%rbp),%rax
ffffffff80009769:	48 8b 0d 30 4a 00 00 	mov    0x4a30(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80009770:	48 01 c8             	add    %rcx,%rax
ffffffff80009773:	48 89 45 90          	mov    %rax,-0x70(%rbp)
ffffffff80009777:	48 83 7d a8 00       	cmpq   $0x0,-0x58(%rbp)
ffffffff8000977c:	74 47                	je     ffffffff800097c5 <page_fault_handler+0x415>
ffffffff8000977e:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff80009782:	48 8b 0d 17 4a 00 00 	mov    0x4a17(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80009789:	48 01 c8             	add    %rcx,%rax
ffffffff8000978c:	48 89 45 88          	mov    %rax,-0x78(%rbp)
ffffffff80009790:	c7 45 84 00 00 00 00 	movl   $0x0,-0x7c(%rbp)
ffffffff80009797:	81 7d 84 00 02 00 00 	cmpl   $0x200,-0x7c(%rbp)
ffffffff8000979e:	7d 23                	jge    ffffffff800097c3 <page_fault_handler+0x413>
ffffffff800097a0:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff800097a4:	48 63 4d 84          	movslq -0x7c(%rbp),%rcx
ffffffff800097a8:	48 8b 14 c8          	mov    (%rax,%rcx,8),%rdx
ffffffff800097ac:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff800097b0:	48 63 4d 84          	movslq -0x7c(%rbp),%rcx
ffffffff800097b4:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff800097b8:	8b 45 84             	mov    -0x7c(%rbp),%eax
ffffffff800097bb:	83 c0 01             	add    $0x1,%eax
ffffffff800097be:	89 45 84             	mov    %eax,-0x7c(%rbp)
ffffffff800097c1:	eb d4                	jmp    ffffffff80009797 <page_fault_handler+0x3e7>
ffffffff800097c3:	eb 2d                	jmp    ffffffff800097f2 <page_fault_handler+0x442>
ffffffff800097c5:	c7 45 80 00 00 00 00 	movl   $0x0,-0x80(%rbp)
ffffffff800097cc:	81 7d 80 00 02 00 00 	cmpl   $0x200,-0x80(%rbp)
ffffffff800097d3:	7d 1b                	jge    ffffffff800097f0 <page_fault_handler+0x440>
ffffffff800097d5:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff800097d9:	48 63 4d 80          	movslq -0x80(%rbp),%rcx
ffffffff800097dd:	48 c7 04 c8 00 00 00 	movq   $0x0,(%rax,%rcx,8)
ffffffff800097e4:	00 
ffffffff800097e5:	8b 45 80             	mov    -0x80(%rbp),%eax
ffffffff800097e8:	83 c0 01             	add    $0x1,%eax
ffffffff800097eb:	89 45 80             	mov    %eax,-0x80(%rbp)
ffffffff800097ee:	eb dc                	jmp    ffffffff800097cc <page_fault_handler+0x41c>
ffffffff800097f0:	eb 00                	jmp    ffffffff800097f2 <page_fault_handler+0x442>
ffffffff800097f2:	48 8b 55 98          	mov    -0x68(%rbp),%rdx
ffffffff800097f6:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800097fa:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff800097fe:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80009802:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff80009806:	48 89 14 c8          	mov    %rdx,(%rax,%rcx,8)
ffffffff8000980a:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000980e:	48 8b 78 18          	mov    0x18(%rax),%rdi
ffffffff80009812:	48 83 c7 20          	add    $0x20,%rdi
ffffffff80009816:	e8 65 f3 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff8000981b:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000981f:	48 8b 38             	mov    (%rax),%rdi
ffffffff80009822:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80009826:	e8 05 e2 ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff8000982b:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000982e:	75 26                	jne    ffffffff80009856 <page_fault_handler+0x4a6>
ffffffff80009830:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff80009834:	48 c7 85 78 ff ff ff 	movq   $0x1,-0x88(%rbp)
ffffffff8000983b:	01 00 00 00 
ffffffff8000983f:	48 8b 85 78 ff ff ff 	mov    -0x88(%rbp),%rax
ffffffff80009846:	48 f7 d8             	neg    %rax
ffffffff80009849:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff8000984f:	48 89 85 70 ff ff ff 	mov    %rax,-0x90(%rbp)
ffffffff80009856:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000985a:	48 8b 38             	mov    (%rax),%rdi
ffffffff8000985d:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80009861:	48 8b 55 98          	mov    -0x68(%rbp),%rdx
ffffffff80009865:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009869:	8b 48 10             	mov    0x10(%rax),%ecx
ffffffff8000986c:	e8 1f dd ff ff       	call   ffffffff80007590 <paging_map>
ffffffff80009871:	83 f8 00             	cmp    $0x0,%eax
ffffffff80009874:	75 23                	jne    ffffffff80009899 <page_fault_handler+0x4e9>
ffffffff80009876:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff8000987a:	48 c7 85 68 ff ff ff 	movq   $0x1,-0x98(%rbp)
ffffffff80009881:	01 00 00 00 
ffffffff80009885:	48 8b 85 68 ff ff ff 	mov    -0x98(%rbp),%rax
ffffffff8000988c:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff80009892:	48 89 85 60 ff ff ff 	mov    %rax,-0xa0(%rbp)
ffffffff80009899:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000989d:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff800098a1:	ba 00 10 00 00       	mov    $0x1000,%edx
ffffffff800098a6:	e8 15 05 00 00       	call   ffffffff80009dc0 <tlb_shootdown>
ffffffff800098ab:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff800098af:	48 83 c7 08          	add    $0x8,%rdi
ffffffff800098b3:	e8 c8 f2 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff800098b8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff800098bf:	e9 a0 02 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff800098c4:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800098c8:	48 8b 38             	mov    (%rax),%rdi
ffffffff800098cb:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff800098cf:	e8 5c e1 ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff800098d4:	83 f8 00             	cmp    $0x0,%eax
ffffffff800098d7:	75 26                	jne    ffffffff800098ff <page_fault_handler+0x54f>
ffffffff800098d9:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff800098dd:	48 c7 85 58 ff ff ff 	movq   $0x1,-0xa8(%rbp)
ffffffff800098e4:	01 00 00 00 
ffffffff800098e8:	48 8b 85 58 ff ff ff 	mov    -0xa8(%rbp),%rax
ffffffff800098ef:	48 f7 d8             	neg    %rax
ffffffff800098f2:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff800098f8:	48 89 85 50 ff ff ff 	mov    %rax,-0xb0(%rbp)
ffffffff800098ff:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009903:	8b 40 10             	mov    0x10(%rax),%eax
ffffffff80009906:	83 e0 fd             	and    $0xfffffffd,%eax
ffffffff80009909:	89 85 4c ff ff ff    	mov    %eax,-0xb4(%rbp)
ffffffff8000990f:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80009913:	48 8b 38             	mov    (%rax),%rdi
ffffffff80009916:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff8000991a:	48 8b 55 a8          	mov    -0x58(%rbp),%rdx
ffffffff8000991e:	8b 8d 4c ff ff ff    	mov    -0xb4(%rbp),%ecx
ffffffff80009924:	e8 67 dc ff ff       	call   ffffffff80007590 <paging_map>
ffffffff80009929:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000992c:	75 23                	jne    ffffffff80009951 <page_fault_handler+0x5a1>
ffffffff8000992e:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff80009932:	48 c7 85 40 ff ff ff 	movq   $0x1,-0xc0(%rbp)
ffffffff80009939:	01 00 00 00 
ffffffff8000993d:	48 8b 85 40 ff ff ff 	mov    -0xc0(%rbp),%rax
ffffffff80009944:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff8000994a:	48 89 85 38 ff ff ff 	mov    %rax,-0xc8(%rbp)
ffffffff80009951:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009955:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80009959:	ba 00 10 00 00       	mov    $0x1000,%edx
ffffffff8000995e:	e8 5d 04 00 00       	call   ffffffff80009dc0 <tlb_shootdown>
ffffffff80009963:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009967:	48 83 c7 08          	add    $0x8,%rdi
ffffffff8000996b:	e8 10 f2 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009970:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80009977:	e9 e8 01 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff8000997c:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80009980:	48 8b 38             	mov    (%rax),%rdi
ffffffff80009983:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80009987:	e8 a4 e0 ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff8000998c:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000998f:	75 26                	jne    ffffffff800099b7 <page_fault_handler+0x607>
ffffffff80009991:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff80009995:	48 c7 85 30 ff ff ff 	movq   $0x1,-0xd0(%rbp)
ffffffff8000999c:	01 00 00 00 
ffffffff800099a0:	48 8b 85 30 ff ff ff 	mov    -0xd0(%rbp),%rax
ffffffff800099a7:	48 f7 d8             	neg    %rax
ffffffff800099aa:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff800099b0:	48 89 85 28 ff ff ff 	mov    %rax,-0xd8(%rbp)
ffffffff800099b7:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff800099bb:	48 8b 38             	mov    (%rax),%rdi
ffffffff800099be:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff800099c2:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800099c6:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff800099ca:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff800099ce:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
ffffffff800099d2:	48 8b 14 c8          	mov    (%rax,%rcx,8),%rdx
ffffffff800099d6:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff800099da:	8b 48 10             	mov    0x10(%rax),%ecx
ffffffff800099dd:	e8 ae db ff ff       	call   ffffffff80007590 <paging_map>
ffffffff800099e2:	83 f8 00             	cmp    $0x0,%eax
ffffffff800099e5:	75 23                	jne    ffffffff80009a0a <page_fault_handler+0x65a>
ffffffff800099e7:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff800099eb:	48 c7 85 20 ff ff ff 	movq   $0x1,-0xe0(%rbp)
ffffffff800099f2:	01 00 00 00 
ffffffff800099f6:	48 8b 85 20 ff ff ff 	mov    -0xe0(%rbp),%rax
ffffffff800099fd:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff80009a03:	48 89 85 18 ff ff ff 	mov    %rax,-0xe8(%rbp)
ffffffff80009a0a:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009a0e:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80009a12:	ba 00 10 00 00       	mov    $0x1000,%edx
ffffffff80009a17:	e8 a4 03 00 00       	call   ffffffff80009dc0 <tlb_shootdown>
ffffffff80009a1c:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009a20:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80009a24:	e8 57 f1 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009a29:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80009a30:	e9 2f 01 00 00       	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff80009a35:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009a39:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80009a3d:	83 78 10 01          	cmpl   $0x1,0x10(%rax)
ffffffff80009a41:	0f 85 c8 00 00 00    	jne    ffffffff80009b0f <page_fault_handler+0x75f>
ffffffff80009a47:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009a4b:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff80009a4f:	48 8b 40 40          	mov    0x40(%rax),%rax
ffffffff80009a53:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
ffffffff80009a57:	48 03 41 20          	add    0x20(%rcx),%rax
ffffffff80009a5b:	48 03 45 b8          	add    -0x48(%rbp),%rax
ffffffff80009a5f:	48 89 85 10 ff ff ff 	mov    %rax,-0xf0(%rbp)
ffffffff80009a66:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80009a6a:	48 8b 38             	mov    (%rax),%rdi
ffffffff80009a6d:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80009a71:	e8 ba df ff ff       	call   ffffffff80007a30 <paging_unmap>
ffffffff80009a76:	83 f8 00             	cmp    $0x0,%eax
ffffffff80009a79:	75 26                	jne    ffffffff80009aa1 <page_fault_handler+0x6f1>
ffffffff80009a7b:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff80009a7f:	48 c7 85 08 ff ff ff 	movq   $0x1,-0xf8(%rbp)
ffffffff80009a86:	01 00 00 00 
ffffffff80009a8a:	48 8b 85 08 ff ff ff 	mov    -0xf8(%rbp),%rax
ffffffff80009a91:	48 f7 d8             	neg    %rax
ffffffff80009a94:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff80009a9a:	48 89 85 00 ff ff ff 	mov    %rax,-0x100(%rbp)
ffffffff80009aa1:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80009aa5:	48 8b 38             	mov    (%rax),%rdi
ffffffff80009aa8:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80009aac:	48 8b 95 10 ff ff ff 	mov    -0xf0(%rbp),%rdx
ffffffff80009ab3:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009ab7:	8b 48 10             	mov    0x10(%rax),%ecx
ffffffff80009aba:	e8 d1 da ff ff       	call   ffffffff80007590 <paging_map>
ffffffff80009abf:	83 f8 00             	cmp    $0x0,%eax
ffffffff80009ac2:	75 23                	jne    ffffffff80009ae7 <page_fault_handler+0x737>
ffffffff80009ac4:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
ffffffff80009ac8:	48 c7 85 f8 fe ff ff 	movq   $0x1,-0x108(%rbp)
ffffffff80009acf:	01 00 00 00 
ffffffff80009ad3:	48 8b 85 f8 fe ff ff 	mov    -0x108(%rbp),%rax
ffffffff80009ada:	f0 48 0f c1 41 18    	lock xadd %rax,0x18(%rcx)
ffffffff80009ae0:	48 89 85 f0 fe ff ff 	mov    %rax,-0x110(%rbp)
ffffffff80009ae7:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009aeb:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff80009aef:	ba 00 10 00 00       	mov    $0x1000,%edx
ffffffff80009af4:	e8 c7 02 00 00       	call   ffffffff80009dc0 <tlb_shootdown>
ffffffff80009af9:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009afd:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80009b01:	e8 7a f0 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009b06:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff80009b0d:	eb 55                	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff80009b0f:	eb 00                	jmp    ffffffff80009b11 <page_fault_handler+0x761>
ffffffff80009b11:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009b15:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80009b19:	e8 62 f0 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009b1e:	48 c7 c7 31 b5 00 80 	mov    $0xffffffff8000b531,%rdi
ffffffff80009b25:	e8 46 75 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80009b2a:	c7 45 fc fb ff ff ff 	movl   $0xfffffffb,-0x4(%rbp)
ffffffff80009b31:	eb 31                	jmp    ffffffff80009b64 <page_fault_handler+0x7b4>
ffffffff80009b33:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff80009b37:	48 8b 40 28          	mov    0x28(%rax),%rax
ffffffff80009b3b:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff80009b3f:	e9 de f9 ff ff       	jmp    ffffffff80009522 <page_fault_handler+0x172>
ffffffff80009b44:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff80009b48:	48 83 c7 08          	add    $0x8,%rdi
ffffffff80009b4c:	e8 2f f0 ff ff       	call   ffffffff80008b80 <spinlock_release>
ffffffff80009b51:	48 c7 c7 f5 b6 00 80 	mov    $0xffffffff8000b6f5,%rdi
ffffffff80009b58:	e8 13 75 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80009b5d:	c7 45 fc fa ff ff ff 	movl   $0xfffffffa,-0x4(%rbp)
ffffffff80009b64:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff80009b67:	48 81 c4 20 01 00 00 	add    $0x120,%rsp
ffffffff80009b6e:	5d                   	pop    %rbp
ffffffff80009b6f:	c3                   	ret

ffffffff80009b70 <atomic_store_u32>:
ffffffff80009b70:	55                   	push   %rbp
ffffffff80009b71:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009b74:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80009b78:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009b7c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff80009b7f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009b83:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff80009b86:	89 4d f0             	mov    %ecx,-0x10(%rbp)
ffffffff80009b89:	8b 4d f0             	mov    -0x10(%rbp),%ecx
ffffffff80009b8c:	89 08                	mov    %ecx,(%rax)
ffffffff80009b8e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80009b92:	5d                   	pop    %rbp
ffffffff80009b93:	c3                   	ret
ffffffff80009b94:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80009b9b:	00 00 00 00 00 

ffffffff80009ba0 <is_user_address>:
ffffffff80009ba0:	55                   	push   %rbp
ffffffff80009ba1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009ba4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80009ba8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009bac:	31 c0                	xor    %eax,%eax
ffffffff80009bae:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80009bb3:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80009bb6:	72 14                	jb     ffffffff80009bcc <is_user_address+0x2c>
ffffffff80009bb8:	48 b8 ff ff ff ff ff 	movabs $0x7fffffffffff,%rax
ffffffff80009bbf:	7f 00 00 
ffffffff80009bc2:	48 39 45 f8          	cmp    %rax,-0x8(%rbp)
ffffffff80009bc6:	0f 96 c0             	setbe  %al
ffffffff80009bc9:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80009bcc:	8a 45 f7             	mov    -0x9(%rbp),%al
ffffffff80009bcf:	24 01                	and    $0x1,%al
ffffffff80009bd1:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80009bd5:	5d                   	pop    %rbp
ffffffff80009bd6:	c3                   	ret
ffffffff80009bd7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
ffffffff80009bde:	00 00 

ffffffff80009be0 <is_kernel_address>:
ffffffff80009be0:	55                   	push   %rbp
ffffffff80009be1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009be4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80009be8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009bec:	31 c0                	xor    %eax,%eax
ffffffff80009bee:	48 b9 00 00 00 00 00 	movabs $0xffff800000000000,%rcx
ffffffff80009bf5:	80 ff ff 
ffffffff80009bf8:	48 39 4d f8          	cmp    %rcx,-0x8(%rbp)
ffffffff80009bfc:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80009bff:	72 0b                	jb     ffffffff80009c0c <is_kernel_address+0x2c>
ffffffff80009c01:	48 83 7d f8 ff       	cmpq   $0xffffffffffffffff,-0x8(%rbp)
ffffffff80009c06:	0f 96 c0             	setbe  %al
ffffffff80009c09:	88 45 f7             	mov    %al,-0x9(%rbp)
ffffffff80009c0c:	8a 45 f7             	mov    -0x9(%rbp),%al
ffffffff80009c0f:	24 01                	and    $0x1,%al
ffffffff80009c11:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80009c15:	5d                   	pop    %rbp
ffffffff80009c16:	c3                   	ret
ffffffff80009c17:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
ffffffff80009c1e:	00 00 

ffffffff80009c20 <atomic_fetch_add_u32>:
ffffffff80009c20:	55                   	push   %rbp
ffffffff80009c21:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009c24:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80009c28:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009c2c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff80009c2f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80009c33:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80009c36:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80009c39:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff80009c3c:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80009c40:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80009c43:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80009c46:	48 83 c4 18          	add    $0x18,%rsp
ffffffff80009c4a:	5d                   	pop    %rbp
ffffffff80009c4b:	c3                   	ret
ffffffff80009c4c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80009c50 <atomic_load_u32>:
ffffffff80009c50:	55                   	push   %rbp
ffffffff80009c51:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009c54:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80009c58:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009c5c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009c60:	8b 00                	mov    (%rax),%eax
ffffffff80009c62:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80009c65:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80009c68:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80009c6c:	5d                   	pop    %rbp
ffffffff80009c6d:	c3                   	ret
ffffffff80009c6e:	66 90                	xchg   %ax,%ax

ffffffff80009c70 <cpu_relax>:
ffffffff80009c70:	55                   	push   %rbp
ffffffff80009c71:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009c74:	f3 90                	pause
ffffffff80009c76:	5d                   	pop    %rbp
ffffffff80009c77:	c3                   	ret
ffffffff80009c78:	cc                   	int3
ffffffff80009c79:	cc                   	int3
ffffffff80009c7a:	cc                   	int3
ffffffff80009c7b:	cc                   	int3
ffffffff80009c7c:	cc                   	int3
ffffffff80009c7d:	cc                   	int3
ffffffff80009c7e:	cc                   	int3
ffffffff80009c7f:	cc                   	int3

ffffffff80009c80 <tlb_invalidate_local>:
ffffffff80009c80:	55                   	push   %rbp
ffffffff80009c81:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009c84:	50                   	push   %rax
ffffffff80009c85:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009c89:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009c8d:	0f 01 38             	invlpg (%rax)
ffffffff80009c90:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80009c94:	5d                   	pop    %rbp
ffffffff80009c95:	c3                   	ret
ffffffff80009c96:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80009c9d:	00 00 00 

ffffffff80009ca0 <tlb_invalidate_all_local>:
ffffffff80009ca0:	55                   	push   %rbp
ffffffff80009ca1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009ca4:	50                   	push   %rax
ffffffff80009ca5:	0f 20 d8             	mov    %cr3,%rax
ffffffff80009ca8:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80009cac:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009cb0:	0f 22 d8             	mov    %rax,%cr3
ffffffff80009cb3:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80009cb7:	5d                   	pop    %rbp
ffffffff80009cb8:	c3                   	ret
ffffffff80009cb9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff80009cc0 <tlb_invalidate_range_local>:
ffffffff80009cc0:	55                   	push   %rbp
ffffffff80009cc1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009cc4:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80009cc8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009ccc:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80009cd0:	48 81 7d f0 00 00 40 	cmpq   $0x400000,-0x10(%rbp)
ffffffff80009cd7:	00 
ffffffff80009cd8:	76 07                	jbe    ffffffff80009ce1 <tlb_invalidate_range_local+0x21>
ffffffff80009cda:	e8 c1 ff ff ff       	call   ffffffff80009ca0 <tlb_invalidate_all_local>
ffffffff80009cdf:	eb 2f                	jmp    ffffffff80009d10 <tlb_invalidate_range_local+0x50>
ffffffff80009ce1:	48 c7 45 e8 00 00 00 	movq   $0x0,-0x18(%rbp)
ffffffff80009ce8:	00 
ffffffff80009ce9:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80009ced:	48 3b 45 f0          	cmp    -0x10(%rbp),%rax
ffffffff80009cf1:	73 1d                	jae    ffffffff80009d10 <tlb_invalidate_range_local+0x50>
ffffffff80009cf3:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80009cf7:	48 03 7d e8          	add    -0x18(%rbp),%rdi
ffffffff80009cfb:	e8 80 ff ff ff       	call   ffffffff80009c80 <tlb_invalidate_local>
ffffffff80009d00:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80009d04:	48 05 00 10 00 00    	add    $0x1000,%rax
ffffffff80009d0a:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80009d0e:	eb d9                	jmp    ffffffff80009ce9 <tlb_invalidate_range_local+0x29>
ffffffff80009d10:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80009d14:	5d                   	pop    %rbp
ffffffff80009d15:	c3                   	ret
ffffffff80009d16:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80009d1d:	00 00 00 

ffffffff80009d20 <tlb_shootdown_handler>:
ffffffff80009d20:	55                   	push   %rbp
ffffffff80009d21:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009d24:	48 83 ec 20          	sub    $0x20,%rsp
ffffffff80009d28:	48 c7 c7 f5 b5 00 80 	mov    $0xffffffff8000b5f5,%rdi
ffffffff80009d2f:	e8 3c 73 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff80009d34:	0f 20 d8             	mov    %cr3,%rax
ffffffff80009d37:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80009d3b:	48 8b 05 ee 4d 33 00 	mov    0x334dee(%rip),%rax        # ffffffff8033eb30 <tlb_target_pml4>
ffffffff80009d42:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80009d46:	74 10                	je     ffffffff80009d58 <tlb_shootdown_handler+0x38>
ffffffff80009d48:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009d4c:	48 8b 0d dd 4d 33 00 	mov    0x334ddd(%rip),%rcx        # ffffffff8033eb30 <tlb_target_pml4>
ffffffff80009d53:	48 39 c8             	cmp    %rcx,%rax
ffffffff80009d56:	75 29                	jne    ffffffff80009d81 <tlb_shootdown_handler+0x61>
ffffffff80009d58:	48 8b 05 d9 4d 33 00 	mov    0x334dd9(%rip),%rax        # ffffffff8033eb38 <tlb_target_size>
ffffffff80009d5f:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80009d63:	75 07                	jne    ffffffff80009d6c <tlb_shootdown_handler+0x4c>
ffffffff80009d65:	e8 36 ff ff ff       	call   ffffffff80009ca0 <tlb_invalidate_all_local>
ffffffff80009d6a:	eb 13                	jmp    ffffffff80009d7f <tlb_shootdown_handler+0x5f>
ffffffff80009d6c:	48 8b 3d cd 4d 33 00 	mov    0x334dcd(%rip),%rdi        # ffffffff8033eb40 <tlb_target_vaddr>
ffffffff80009d73:	48 8b 35 be 4d 33 00 	mov    0x334dbe(%rip),%rsi        # ffffffff8033eb38 <tlb_target_size>
ffffffff80009d7a:	e8 41 ff ff ff       	call   ffffffff80009cc0 <tlb_invalidate_range_local>
ffffffff80009d7f:	eb 00                	jmp    ffffffff80009d81 <tlb_shootdown_handler+0x61>
ffffffff80009d81:	48 c7 45 f0 01 00 00 	movq   $0x1,-0x10(%rbp)
ffffffff80009d88:	00 
ffffffff80009d89:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80009d8d:	48 f7 d8             	neg    %rax
ffffffff80009d90:	f0 48 0f c1 05 af 4d 	lock xadd %rax,0x334daf(%rip)        # ffffffff8033eb48 <tlb_ack_count>
ffffffff80009d97:	33 00 
ffffffff80009d99:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff80009d9d:	31 c0                	xor    %eax,%eax
ffffffff80009d9f:	bf b0 00 00 00       	mov    $0xb0,%edi
ffffffff80009da4:	31 f6                	xor    %esi,%esi
ffffffff80009da6:	e8 b5 70 ff ff       	call   ffffffff80000e60 <lapic_write>
ffffffff80009dab:	48 83 c4 20          	add    $0x20,%rsp
ffffffff80009daf:	5d                   	pop    %rbp
ffffffff80009db0:	c3                   	ret
ffffffff80009db1:	66 66 66 66 66 66 2e 	data16 data16 data16 data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80009db8:	0f 1f 84 00 00 00 00 
ffffffff80009dbf:	00 

ffffffff80009dc0 <tlb_shootdown>:
ffffffff80009dc0:	55                   	push   %rbp
ffffffff80009dc1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009dc4:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff80009dc8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009dcc:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff80009dd0:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
ffffffff80009dd4:	48 8b 05 f5 43 00 00 	mov    0x43f5(%rip),%rax        # ffffffff8000e1d0 <active_cpu_count>
ffffffff80009ddb:	48 83 f8 01          	cmp    $0x1,%rax
ffffffff80009ddf:	77 20                	ja     ffffffff80009e01 <tlb_shootdown+0x41>
ffffffff80009de1:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80009de6:	75 07                	jne    ffffffff80009def <tlb_shootdown+0x2f>
ffffffff80009de8:	e8 b3 fe ff ff       	call   ffffffff80009ca0 <tlb_invalidate_all_local>
ffffffff80009ded:	eb 0d                	jmp    ffffffff80009dfc <tlb_shootdown+0x3c>
ffffffff80009def:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80009df3:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80009df7:	e8 c4 fe ff ff       	call   ffffffff80009cc0 <tlb_invalidate_range_local>
ffffffff80009dfc:	e9 ce 00 00 00       	jmp    ffffffff80009ecf <tlb_shootdown+0x10f>
ffffffff80009e01:	48 c7 c7 50 eb 33 80 	mov    $0xffffffff8033eb50,%rdi
ffffffff80009e08:	e8 d3 00 00 00       	call   ffffffff80009ee0 <spinlock_acquire>
ffffffff80009e0d:	e8 0e 01 00 00       	call   ffffffff80009f20 <spinlock_irq_save>
ffffffff80009e12:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff80009e16:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
ffffffff80009e1b:	74 0d                	je     ffffffff80009e2a <tlb_shootdown+0x6a>
ffffffff80009e1d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009e21:	48 8b 00             	mov    (%rax),%rax
ffffffff80009e24:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80009e28:	eb 08                	jmp    ffffffff80009e32 <tlb_shootdown+0x72>
ffffffff80009e2a:	31 c0                	xor    %eax,%eax
ffffffff80009e2c:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff80009e30:	eb 00                	jmp    ffffffff80009e32 <tlb_shootdown+0x72>
ffffffff80009e32:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff80009e36:	48 89 05 f3 4c 33 00 	mov    %rax,0x334cf3(%rip)        # ffffffff8033eb30 <tlb_target_pml4>
ffffffff80009e3d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff80009e41:	48 89 05 f8 4c 33 00 	mov    %rax,0x334cf8(%rip)        # ffffffff8033eb40 <tlb_target_vaddr>
ffffffff80009e48:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff80009e4c:	48 89 05 e5 4c 33 00 	mov    %rax,0x334ce5(%rip)        # ffffffff8033eb38 <tlb_target_size>
ffffffff80009e53:	48 8b 05 76 43 00 00 	mov    0x4376(%rip),%rax        # ffffffff8000e1d0 <active_cpu_count>
ffffffff80009e5a:	48 ff c8             	dec    %rax
ffffffff80009e5d:	48 89 05 e4 4c 33 00 	mov    %rax,0x334ce4(%rip)        # ffffffff8033eb48 <tlb_ack_count>
ffffffff80009e64:	0f ae f0             	mfence
ffffffff80009e67:	48 8b 05 5a 43 00 00 	mov    0x435a(%rip),%rax        # ffffffff8000e1c8 <lapic_addr>
ffffffff80009e6e:	48 8b 0d 2b 43 00 00 	mov    0x432b(%rip),%rcx        # ffffffff8000e1a0 <hhdm_offset>
ffffffff80009e75:	48 01 c8             	add    %rcx,%rax
ffffffff80009e78:	48 05 00 03 00 00    	add    $0x300,%rax
ffffffff80009e7e:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff80009e82:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff80009e86:	c7 00 fd 40 0c 00    	movl   $0xc40fd,(%rax)
ffffffff80009e8c:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff80009e91:	75 07                	jne    ffffffff80009e9a <tlb_shootdown+0xda>
ffffffff80009e93:	e8 08 fe ff ff       	call   ffffffff80009ca0 <tlb_invalidate_all_local>
ffffffff80009e98:	eb 0d                	jmp    ffffffff80009ea7 <tlb_shootdown+0xe7>
ffffffff80009e9a:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff80009e9e:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff80009ea2:	e8 19 fe ff ff       	call   ffffffff80009cc0 <tlb_invalidate_range_local>
ffffffff80009ea7:	eb 00                	jmp    ffffffff80009ea9 <tlb_shootdown+0xe9>
ffffffff80009ea9:	48 8b 05 98 4c 33 00 	mov    0x334c98(%rip),%rax        # ffffffff8033eb48 <tlb_ack_count>
ffffffff80009eb0:	48 83 f8 00          	cmp    $0x0,%rax
ffffffff80009eb4:	76 04                	jbe    ffffffff80009eba <tlb_shootdown+0xfa>
ffffffff80009eb6:	f3 90                	pause
ffffffff80009eb8:	eb ef                	jmp    ffffffff80009ea9 <tlb_shootdown+0xe9>
ffffffff80009eba:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff80009ebe:	e8 7d 00 00 00       	call   ffffffff80009f40 <spinlock_irq_restore>
ffffffff80009ec3:	48 c7 c7 50 eb 33 80 	mov    $0xffffffff8033eb50,%rdi
ffffffff80009eca:	e8 91 00 00 00       	call   ffffffff80009f60 <spinlock_release>
ffffffff80009ecf:	48 83 c4 30          	add    $0x30,%rsp
ffffffff80009ed3:	5d                   	pop    %rbp
ffffffff80009ed4:	c3                   	ret
ffffffff80009ed5:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80009edc:	00 00 00 00 

ffffffff80009ee0 <spinlock_acquire>:
ffffffff80009ee0:	55                   	push   %rbp
ffffffff80009ee1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009ee4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80009ee8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009eec:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80009ef0:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80009ef5:	e8 96 00 00 00       	call   ffffffff80009f90 <atomic_fetch_add_u32>
ffffffff80009efa:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80009efd:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80009f01:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80009f05:	e8 b6 00 00 00       	call   ffffffff80009fc0 <atomic_load_u32>
ffffffff80009f0a:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff80009f0d:	74 07                	je     ffffffff80009f16 <spinlock_acquire+0x36>
ffffffff80009f0f:	e8 cc 00 00 00       	call   ffffffff80009fe0 <cpu_relax>
ffffffff80009f14:	eb e7                	jmp    ffffffff80009efd <spinlock_acquire+0x1d>
ffffffff80009f16:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80009f1a:	5d                   	pop    %rbp
ffffffff80009f1b:	c3                   	ret
ffffffff80009f1c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80009f20 <spinlock_irq_save>:
ffffffff80009f20:	55                   	push   %rbp
ffffffff80009f21:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009f24:	50                   	push   %rax
ffffffff80009f25:	9c                   	pushf
ffffffff80009f26:	58                   	pop    %rax
ffffffff80009f27:	fa                   	cli
ffffffff80009f28:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
ffffffff80009f2c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009f30:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80009f34:	5d                   	pop    %rbp
ffffffff80009f35:	c3                   	ret
ffffffff80009f36:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80009f3d:	00 00 00 

ffffffff80009f40 <spinlock_irq_restore>:
ffffffff80009f40:	55                   	push   %rbp
ffffffff80009f41:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009f44:	50                   	push   %rax
ffffffff80009f45:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009f49:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009f4d:	50                   	push   %rax
ffffffff80009f4e:	9d                   	popf
ffffffff80009f4f:	48 83 c4 08          	add    $0x8,%rsp
ffffffff80009f53:	5d                   	pop    %rbp
ffffffff80009f54:	c3                   	ret
ffffffff80009f55:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80009f5c:	00 00 00 00 

ffffffff80009f60 <spinlock_release>:
ffffffff80009f60:	55                   	push   %rbp
ffffffff80009f61:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009f64:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80009f68:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009f6c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff80009f70:	48 83 c7 04          	add    $0x4,%rdi
ffffffff80009f74:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff80009f79:	e8 12 00 00 00       	call   ffffffff80009f90 <atomic_fetch_add_u32>
ffffffff80009f7e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80009f82:	5d                   	pop    %rbp
ffffffff80009f83:	c3                   	ret
ffffffff80009f84:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff80009f8b:	00 00 00 00 00 

ffffffff80009f90 <atomic_fetch_add_u32>:
ffffffff80009f90:	55                   	push   %rbp
ffffffff80009f91:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009f94:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff80009f98:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009f9c:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff80009f9f:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff80009fa3:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80009fa6:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff80009fa9:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff80009fac:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff80009fb0:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff80009fb3:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff80009fb6:	48 83 c4 18          	add    $0x18,%rsp
ffffffff80009fba:	5d                   	pop    %rbp
ffffffff80009fbb:	c3                   	ret
ffffffff80009fbc:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff80009fc0 <atomic_load_u32>:
ffffffff80009fc0:	55                   	push   %rbp
ffffffff80009fc1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009fc4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff80009fc8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff80009fcc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff80009fd0:	8b 00                	mov    (%rax),%eax
ffffffff80009fd2:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff80009fd5:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff80009fd8:	48 83 c4 10          	add    $0x10,%rsp
ffffffff80009fdc:	5d                   	pop    %rbp
ffffffff80009fdd:	c3                   	ret
ffffffff80009fde:	66 90                	xchg   %ax,%ax

ffffffff80009fe0 <cpu_relax>:
ffffffff80009fe0:	55                   	push   %rbp
ffffffff80009fe1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009fe4:	f3 90                	pause
ffffffff80009fe6:	5d                   	pop    %rbp
ffffffff80009fe7:	c3                   	ret
ffffffff80009fe8:	cc                   	int3
ffffffff80009fe9:	cc                   	int3
ffffffff80009fea:	cc                   	int3
ffffffff80009feb:	cc                   	int3
ffffffff80009fec:	cc                   	int3
ffffffff80009fed:	cc                   	int3
ffffffff80009fee:	cc                   	int3
ffffffff80009fef:	cc                   	int3

ffffffff80009ff0 <ipc_init>:
ffffffff80009ff0:	55                   	push   %rbp
ffffffff80009ff1:	48 89 e5             	mov    %rsp,%rbp
ffffffff80009ff4:	5d                   	pop    %rbp
ffffffff80009ff5:	c3                   	ret
ffffffff80009ff6:	66 2e 0f 1f 84 00 00 	cs nopw 0x0(%rax,%rax,1)
ffffffff80009ffd:	00 00 00 

ffffffff8000a000 <sys_ipc_create>:
ffffffff8000a000:	55                   	push   %rbp
ffffffff8000a001:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a004:	48 83 ec 50          	sub    $0x50,%rsp
ffffffff8000a008:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000a00c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff8000a010:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000a014:	be 04 00 00 00       	mov    $0x4,%esi
ffffffff8000a019:	e8 c2 ac ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000a01e:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000a021:	74 13                	je     ffffffff8000a036 <sys_ipc_create+0x36>
ffffffff8000a023:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000a027:	be 04 00 00 00       	mov    $0x4,%esi
ffffffff8000a02c:	e8 af ac ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000a031:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000a034:	75 0c                	jne    ffffffff8000a042 <sys_ipc_create+0x42>
ffffffff8000a036:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000a03d:	e9 73 02 00 00       	jmp    ffffffff8000a2b5 <sys_ipc_create+0x2b5>
ffffffff8000a042:	bf 40 00 00 00       	mov    $0x40,%edi
ffffffff8000a047:	e8 84 ce ff ff       	call   ffffffff80006ed0 <kmalloc>
ffffffff8000a04c:	48 89 45 e0          	mov    %rax,-0x20(%rbp)
ffffffff8000a050:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff8000a055:	75 0c                	jne    ffffffff8000a063 <sys_ipc_create+0x63>
ffffffff8000a057:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff8000a05e:	e9 52 02 00 00       	jmp    ffffffff8000a2b5 <sys_ipc_create+0x2b5>
ffffffff8000a063:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff8000a067:	e8 54 02 00 00       	call   ffffffff8000a2c0 <spinlock_init>
ffffffff8000a06c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a070:	c6 40 08 01          	movb   $0x1,0x8(%rax)
ffffffff8000a074:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a078:	c6 40 09 01          	movb   $0x1,0x9(%rax)
ffffffff8000a07c:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a080:	48 c7 40 18 00 00 00 	movq   $0x0,0x18(%rax)
ffffffff8000a087:	00 
ffffffff8000a088:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a08c:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
ffffffff8000a093:	00 
ffffffff8000a094:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a098:	c7 40 24 00 00 00 00 	movl   $0x0,0x24(%rax)
ffffffff8000a09f:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a0a3:	c7 40 20 00 00 00 00 	movl   $0x0,0x20(%rax)
ffffffff8000a0aa:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a0ae:	48 c7 40 30 00 00 00 	movq   $0x0,0x30(%rax)
ffffffff8000a0b5:	00 
ffffffff8000a0b6:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a0ba:	48 c7 40 28 00 00 00 	movq   $0x0,0x28(%rax)
ffffffff8000a0c1:	00 
ffffffff8000a0c2:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a0c6:	c7 40 3c 00 00 00 00 	movl   $0x0,0x3c(%rax)
ffffffff8000a0cd:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
ffffffff8000a0d1:	c7 40 38 00 00 00 00 	movl   $0x0,0x38(%rax)
ffffffff8000a0d8:	bf 20 00 00 00       	mov    $0x20,%edi
ffffffff8000a0dd:	e8 ee cd ff ff       	call   ffffffff80006ed0 <kmalloc>
ffffffff8000a0e2:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff8000a0e6:	bf 20 00 00 00       	mov    $0x20,%edi
ffffffff8000a0eb:	e8 e0 cd ff ff       	call   ffffffff80006ed0 <kmalloc>
ffffffff8000a0f0:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff8000a0f4:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff8000a0f9:	74 07                	je     ffffffff8000a102 <sys_ipc_create+0x102>
ffffffff8000a0fb:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff8000a100:	75 35                	jne    ffffffff8000a137 <sys_ipc_create+0x137>
ffffffff8000a102:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff8000a107:	74 09                	je     ffffffff8000a112 <sys_ipc_create+0x112>
ffffffff8000a109:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000a10d:	e8 0e c8 ff ff       	call   ffffffff80006920 <kfree>
ffffffff8000a112:	48 83 7d d0 00       	cmpq   $0x0,-0x30(%rbp)
ffffffff8000a117:	74 09                	je     ffffffff8000a122 <sys_ipc_create+0x122>
ffffffff8000a119:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff8000a11d:	e8 fe c7 ff ff       	call   ffffffff80006920 <kfree>
ffffffff8000a122:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff8000a126:	e8 f5 c7 ff ff       	call   ffffffff80006920 <kfree>
ffffffff8000a12b:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff8000a132:	e9 7e 01 00 00       	jmp    ffffffff8000a2b5 <sys_ipc_create+0x2b5>
ffffffff8000a137:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000a13b:	48 c7 c2 f0 a2 00 80 	mov    $0xffffffff8000a2f0,%rdx
ffffffff8000a142:	be 08 00 00 00       	mov    $0x8,%esi
ffffffff8000a147:	e8 04 76 ff ff       	call   ffffffff80001750 <kobject_init>
ffffffff8000a14c:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff8000a150:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000a154:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff8000a158:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000a15c:	c7 40 18 00 00 00 00 	movl   $0x0,0x18(%rax)
ffffffff8000a163:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff8000a167:	48 c7 c2 f0 a2 00 80 	mov    $0xffffffff8000a2f0,%rdx
ffffffff8000a16e:	be 08 00 00 00       	mov    $0x8,%esi
ffffffff8000a173:	e8 d8 75 ff ff       	call   ffffffff80001750 <kobject_init>
ffffffff8000a178:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff8000a17c:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff8000a180:	48 89 48 10          	mov    %rcx,0x10(%rax)
ffffffff8000a184:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff8000a188:	c7 40 18 01 00 00 00 	movl   $0x1,0x18(%rax)
ffffffff8000a18f:	e8 6c a5 ff ff       	call   ffffffff80004700 <thread_get_current>
ffffffff8000a194:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff8000a198:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff8000a19c:	c7 45 c4 3b 00 00 00 	movl   $0x3b,-0x3c(%rbp)
ffffffff8000a1a3:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a1a7:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000a1ab:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff8000a1af:	8b 55 c4             	mov    -0x3c(%rbp),%edx
ffffffff8000a1b2:	e8 e9 77 ff ff       	call   ffffffff800019a0 <handle_create>
ffffffff8000a1b7:	89 45 c0             	mov    %eax,-0x40(%rbp)
ffffffff8000a1ba:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a1be:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000a1c2:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
ffffffff8000a1c6:	8b 55 c4             	mov    -0x3c(%rbp),%edx
ffffffff8000a1c9:	e8 d2 77 ff ff       	call   ffffffff800019a0 <handle_create>
ffffffff8000a1ce:	89 45 bc             	mov    %eax,-0x44(%rbp)
ffffffff8000a1d1:	83 7d c0 00          	cmpl   $0x0,-0x40(%rbp)
ffffffff8000a1d5:	74 06                	je     ffffffff8000a1dd <sys_ipc_create+0x1dd>
ffffffff8000a1d7:	83 7d bc 00          	cmpl   $0x0,-0x44(%rbp)
ffffffff8000a1db:	75 56                	jne    ffffffff8000a233 <sys_ipc_create+0x233>
ffffffff8000a1dd:	83 7d c0 00          	cmpl   $0x0,-0x40(%rbp)
ffffffff8000a1e1:	74 10                	je     ffffffff8000a1f3 <sys_ipc_create+0x1f3>
ffffffff8000a1e3:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a1e7:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000a1eb:	8b 75 c0             	mov    -0x40(%rbp),%esi
ffffffff8000a1ee:	e8 5d 7e ff ff       	call   ffffffff80002050 <handle_close>
ffffffff8000a1f3:	83 7d bc 00          	cmpl   $0x0,-0x44(%rbp)
ffffffff8000a1f7:	74 10                	je     ffffffff8000a209 <sys_ipc_create+0x209>
ffffffff8000a1f9:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a1fd:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000a201:	8b 75 bc             	mov    -0x44(%rbp),%esi
ffffffff8000a204:	e8 47 7e ff ff       	call   ffffffff80002050 <handle_close>
ffffffff8000a209:	83 7d c0 00          	cmpl   $0x0,-0x40(%rbp)
ffffffff8000a20d:	75 09                	jne    ffffffff8000a218 <sys_ipc_create+0x218>
ffffffff8000a20f:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000a213:	e8 d8 00 00 00       	call   ffffffff8000a2f0 <ipc_endpoint_destroy>
ffffffff8000a218:	83 7d bc 00          	cmpl   $0x0,-0x44(%rbp)
ffffffff8000a21c:	75 09                	jne    ffffffff8000a227 <sys_ipc_create+0x227>
ffffffff8000a21e:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff8000a222:	e8 c9 00 00 00       	call   ffffffff8000a2f0 <ipc_endpoint_destroy>
ffffffff8000a227:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff8000a22e:	e9 82 00 00 00       	jmp    ffffffff8000a2b5 <sys_ipc_create+0x2b5>
ffffffff8000a233:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000a237:	48 8d 75 c0          	lea    -0x40(%rbp),%rsi
ffffffff8000a23b:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000a240:	e8 db 01 00 00       	call   ffffffff8000a420 <copy_to_user>
ffffffff8000a245:	a8 01                	test   $0x1,%al
ffffffff8000a247:	75 02                	jne    ffffffff8000a24b <sys_ipc_create+0x24b>
ffffffff8000a249:	eb 16                	jmp    ffffffff8000a261 <sys_ipc_create+0x261>
ffffffff8000a24b:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000a24f:	48 8d 75 bc          	lea    -0x44(%rbp),%rsi
ffffffff8000a253:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000a258:	e8 c3 01 00 00       	call   ffffffff8000a420 <copy_to_user>
ffffffff8000a25d:	a8 01                	test   $0x1,%al
ffffffff8000a25f:	75 3b                	jne    ffffffff8000a29c <sys_ipc_create+0x29c>
ffffffff8000a261:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a265:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000a269:	8b 75 c0             	mov    -0x40(%rbp),%esi
ffffffff8000a26c:	e8 df 7d ff ff       	call   ffffffff80002050 <handle_close>
ffffffff8000a271:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a275:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000a279:	8b 75 bc             	mov    -0x44(%rbp),%esi
ffffffff8000a27c:	e8 cf 7d ff ff       	call   ffffffff80002050 <handle_close>
ffffffff8000a281:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000a285:	e8 d6 75 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a28a:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff8000a28e:	e8 cd 75 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a293:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000a29a:	eb 19                	jmp    ffffffff8000a2b5 <sys_ipc_create+0x2b5>
ffffffff8000a29c:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000a2a0:	e8 bb 75 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a2a5:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff8000a2a9:	e8 b2 75 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a2ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff8000a2b5:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff8000a2b8:	48 83 c4 50          	add    $0x50,%rsp
ffffffff8000a2bc:	5d                   	pop    %rbp
ffffffff8000a2bd:	c3                   	ret
ffffffff8000a2be:	66 90                	xchg   %ax,%ax

ffffffff8000a2c0 <spinlock_init>:
ffffffff8000a2c0:	55                   	push   %rbp
ffffffff8000a2c1:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a2c4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff8000a2c8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000a2cc:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000a2d0:	31 c0                	xor    %eax,%eax
ffffffff8000a2d2:	31 f6                	xor    %esi,%esi
ffffffff8000a2d4:	e8 c7 0b 00 00       	call   ffffffff8000aea0 <atomic_store_u32>
ffffffff8000a2d9:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000a2dd:	48 83 c7 04          	add    $0x4,%rdi
ffffffff8000a2e1:	31 c0                	xor    %eax,%eax
ffffffff8000a2e3:	31 f6                	xor    %esi,%esi
ffffffff8000a2e5:	e8 b6 0b 00 00       	call   ffffffff8000aea0 <atomic_store_u32>
ffffffff8000a2ea:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000a2ee:	5d                   	pop    %rbp
ffffffff8000a2ef:	c3                   	ret

ffffffff8000a2f0 <ipc_endpoint_destroy>:
ffffffff8000a2f0:	55                   	push   %rbp
ffffffff8000a2f1:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a2f4:	48 83 ec 40          	sub    $0x40,%rsp
ffffffff8000a2f8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000a2fc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000a300:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
ffffffff8000a304:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
ffffffff8000a308:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff8000a30c:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
ffffffff8000a310:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000a314:	e8 27 06 00 00       	call   ffffffff8000a940 <spinlock_acquire>
ffffffff8000a319:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000a31d:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
ffffffff8000a321:	8b 49 18             	mov    0x18(%rcx),%ecx
ffffffff8000a324:	c6 44 08 08 00       	movb   $0x0,0x8(%rax,%rcx,1)
ffffffff8000a329:	48 8b 4d e8          	mov    -0x18(%rbp),%rcx
ffffffff8000a32d:	31 c0                	xor    %eax,%eax
ffffffff8000a32f:	f6 41 08 01          	testb  $0x1,0x8(%rcx)
ffffffff8000a333:	88 45 cf             	mov    %al,-0x31(%rbp)
ffffffff8000a336:	75 0c                	jne    ffffffff8000a344 <ipc_endpoint_destroy+0x54>
ffffffff8000a338:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000a33c:	8a 40 09             	mov    0x9(%rax),%al
ffffffff8000a33f:	34 ff                	xor    $0xff,%al
ffffffff8000a341:	88 45 cf             	mov    %al,-0x31(%rbp)
ffffffff8000a344:	8a 45 cf             	mov    -0x31(%rbp),%al
ffffffff8000a347:	24 01                	and    $0x1,%al
ffffffff8000a349:	88 45 e7             	mov    %al,-0x19(%rbp)
ffffffff8000a34c:	f6 45 e7 01          	testb  $0x1,-0x19(%rbp)
ffffffff8000a350:	0f 84 a7 00 00 00    	je     ffffffff8000a3fd <ipc_endpoint_destroy+0x10d>
ffffffff8000a356:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%rbp)
ffffffff8000a35d:	83 7d e0 02          	cmpl   $0x2,-0x20(%rbp)
ffffffff8000a361:	0f 8d 82 00 00 00    	jge    ffffffff8000a3e9 <ipc_endpoint_destroy+0xf9>
ffffffff8000a367:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000a36b:	48 83 c0 10          	add    $0x10,%rax
ffffffff8000a36f:	48 63 4d e0          	movslq -0x20(%rbp),%rcx
ffffffff8000a373:	48 6b c9 18          	imul   $0x18,%rcx,%rcx
ffffffff8000a377:	48 01 c8             	add    %rcx,%rax
ffffffff8000a37a:	48 8b 00             	mov    (%rax),%rax
ffffffff8000a37d:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff8000a381:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff8000a386:	74 1e                	je     ffffffff8000a3a6 <ipc_endpoint_destroy+0xb6>
ffffffff8000a388:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
ffffffff8000a38c:	48 8b 00             	mov    (%rax),%rax
ffffffff8000a38f:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff8000a393:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000a397:	e8 54 05 00 00       	call   ffffffff8000a8f0 <free_message>
ffffffff8000a39c:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
ffffffff8000a3a0:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
ffffffff8000a3a4:	eb db                	jmp    ffffffff8000a381 <ipc_endpoint_destroy+0x91>
ffffffff8000a3a6:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000a3aa:	48 83 c0 10          	add    $0x10,%rax
ffffffff8000a3ae:	48 63 4d e0          	movslq -0x20(%rbp),%rcx
ffffffff8000a3b2:	48 6b c9 18          	imul   $0x18,%rcx,%rcx
ffffffff8000a3b6:	48 01 c8             	add    %rcx,%rax
ffffffff8000a3b9:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
ffffffff8000a3c0:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
ffffffff8000a3c4:	48 83 c0 10          	add    $0x10,%rax
ffffffff8000a3c8:	48 63 4d e0          	movslq -0x20(%rbp),%rcx
ffffffff8000a3cc:	48 6b c9 18          	imul   $0x18,%rcx,%rcx
ffffffff8000a3d0:	48 01 c8             	add    %rcx,%rax
ffffffff8000a3d3:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
ffffffff8000a3da:	00 
ffffffff8000a3db:	8b 45 e0             	mov    -0x20(%rbp),%eax
ffffffff8000a3de:	83 c0 01             	add    $0x1,%eax
ffffffff8000a3e1:	89 45 e0             	mov    %eax,-0x20(%rbp)
ffffffff8000a3e4:	e9 74 ff ff ff       	jmp    ffffffff8000a35d <ipc_endpoint_destroy+0x6d>
ffffffff8000a3e9:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000a3ed:	e8 8e 05 00 00       	call   ffffffff8000a980 <spinlock_release>
ffffffff8000a3f2:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000a3f6:	e8 25 c5 ff ff       	call   ffffffff80006920 <kfree>
ffffffff8000a3fb:	eb 09                	jmp    ffffffff8000a406 <ipc_endpoint_destroy+0x116>
ffffffff8000a3fd:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000a401:	e8 7a 05 00 00       	call   ffffffff8000a980 <spinlock_release>
ffffffff8000a406:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000a40a:	e8 11 c5 ff ff       	call   ffffffff80006920 <kfree>
ffffffff8000a40f:	48 83 c4 40          	add    $0x40,%rsp
ffffffff8000a413:	5d                   	pop    %rbp
ffffffff8000a414:	c3                   	ret
ffffffff8000a415:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000a41c:	00 00 00 00 

ffffffff8000a420 <copy_to_user>:
ffffffff8000a420:	55                   	push   %rbp
ffffffff8000a421:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a424:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff8000a428:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000a42c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff8000a430:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff8000a434:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff8000a439:	75 06                	jne    ffffffff8000a441 <copy_to_user+0x21>
ffffffff8000a43b:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
ffffffff8000a43f:	eb 7d                	jmp    ffffffff8000a4be <copy_to_user+0x9e>
ffffffff8000a441:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000a445:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff8000a449:	e8 92 a8 ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000a44e:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000a451:	75 06                	jne    ffffffff8000a459 <copy_to_user+0x39>
ffffffff8000a453:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff8000a457:	eb 65                	jmp    ffffffff8000a4be <copy_to_user+0x9e>
ffffffff8000a459:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
ffffffff8000a460:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff8000a463:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000a467:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000a46b:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff8000a46f:	48 8d 15 1a 00 00 00 	lea    0x1a(%rip),%rdx        # ffffffff8000a490 <copy_to_user+0x70>
ffffffff8000a476:	65 48 89 14 25 28 10 	mov    %rdx,%gs:0x1028
ffffffff8000a47d:	00 00 
ffffffff8000a47f:	f3 a4                	rep movsb (%rsi),(%rdi)
ffffffff8000a481:	65 48 c7 04 25 28 10 	movq   $0x0,%gs:0x1028
ffffffff8000a488:	00 00 00 00 00 00 
ffffffff8000a48e:	eb 0f                	jmp    ffffffff8000a49f <copy_to_user+0x7f>
ffffffff8000a490:	89 c0                	mov    %eax,%eax
ffffffff8000a492:	65 48 c7 04 25 28 10 	movq   $0x0,%gs:0x1028
ffffffff8000a499:	00 00 00 00 00 00 
ffffffff8000a49f:	48 89 55 d0          	mov    %rdx,-0x30(%rbp)
ffffffff8000a4a3:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff8000a4a6:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000a4aa:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff8000a4ae:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
ffffffff8000a4b2:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
ffffffff8000a4b6:	0f 94 c0             	sete   %al
ffffffff8000a4b9:	24 01                	and    $0x1,%al
ffffffff8000a4bb:	88 45 ff             	mov    %al,-0x1(%rbp)
ffffffff8000a4be:	8a 45 ff             	mov    -0x1(%rbp),%al
ffffffff8000a4c1:	24 01                	and    $0x1,%al
ffffffff8000a4c3:	48 83 c4 30          	add    $0x30,%rsp
ffffffff8000a4c7:	5d                   	pop    %rbp
ffffffff8000a4c8:	c3                   	ret
ffffffff8000a4c9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff8000a4d0 <sys_ipc_send>:
ffffffff8000a4d0:	55                   	push   %rbp
ffffffff8000a4d1:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a4d4:	48 81 ec 80 00 00 00 	sub    $0x80,%rsp
ffffffff8000a4db:	89 7d f8             	mov    %edi,-0x8(%rbp)
ffffffff8000a4de:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff8000a4e2:	89 55 ec             	mov    %edx,-0x14(%rbp)
ffffffff8000a4e5:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
ffffffff8000a4e9:	44 89 45 dc          	mov    %r8d,-0x24(%rbp)
ffffffff8000a4ed:	48 c7 c7 56 b3 00 80 	mov    $0xffffffff8000b356,%rdi
ffffffff8000a4f4:	e8 77 6b ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000a4f9:	81 7d ec 00 10 00 00 	cmpl   $0x1000,-0x14(%rbp)
ffffffff8000a500:	77 06                	ja     ffffffff8000a508 <sys_ipc_send+0x38>
ffffffff8000a502:	83 7d dc 10          	cmpl   $0x10,-0x24(%rbp)
ffffffff8000a506:	76 0c                	jbe    ffffffff8000a514 <sys_ipc_send+0x44>
ffffffff8000a508:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000a50f:	e9 15 03 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a514:	83 7d ec 00          	cmpl   $0x0,-0x14(%rbp)
ffffffff8000a518:	76 1f                	jbe    ffffffff8000a539 <sys_ipc_send+0x69>
ffffffff8000a51a:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000a51e:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff8000a521:	89 c6                	mov    %eax,%esi
ffffffff8000a523:	e8 b8 a7 ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000a528:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000a52b:	75 0c                	jne    ffffffff8000a539 <sys_ipc_send+0x69>
ffffffff8000a52d:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000a534:	e9 f0 02 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a539:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
ffffffff8000a53d:	76 23                	jbe    ffffffff8000a562 <sys_ipc_send+0x92>
ffffffff8000a53f:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff8000a543:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff8000a546:	89 c6                	mov    %eax,%esi
ffffffff8000a548:	48 c1 e6 02          	shl    $0x2,%rsi
ffffffff8000a54c:	e8 8f a7 ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000a551:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000a554:	75 0c                	jne    ffffffff8000a562 <sys_ipc_send+0x92>
ffffffff8000a556:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000a55d:	e9 c7 02 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a562:	e8 99 a1 ff ff       	call   ffffffff80004700 <thread_get_current>
ffffffff8000a567:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff8000a56b:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
ffffffff8000a56f:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff8000a573:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000a577:	8b 75 f8             	mov    -0x8(%rbp),%esi
ffffffff8000a57a:	ba 02 00 00 00       	mov    $0x2,%edx
ffffffff8000a57f:	e8 2c 79 ff ff       	call   ffffffff80001eb0 <handle_lookup>
ffffffff8000a584:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff8000a588:	48 83 7d c8 00       	cmpq   $0x0,-0x38(%rbp)
ffffffff8000a58d:	75 0c                	jne    ffffffff8000a59b <sys_ipc_send+0xcb>
ffffffff8000a58f:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff8000a596:	e9 8e 02 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a59b:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff8000a59f:	83 38 08             	cmpl   $0x8,(%rax)
ffffffff8000a5a2:	74 15                	je     ffffffff8000a5b9 <sys_ipc_send+0xe9>
ffffffff8000a5a4:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a5a8:	e8 b3 72 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a5ad:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000a5b4:	e9 70 02 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a5b9:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
ffffffff8000a5bd:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff8000a5c1:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000a5c5:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff8000a5c9:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff8000a5cd:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000a5d1:	8b 40 18             	mov    0x18(%rax),%eax
ffffffff8000a5d4:	83 f0 01             	xor    $0x1,%eax
ffffffff8000a5d7:	89 45 b4             	mov    %eax,-0x4c(%rbp)
ffffffff8000a5da:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff8000a5dd:	89 c7                	mov    %eax,%edi
ffffffff8000a5df:	48 81 c7 90 00 00 00 	add    $0x90,%rdi
ffffffff8000a5e6:	e8 e5 c8 ff ff       	call   ffffffff80006ed0 <kmalloc>
ffffffff8000a5eb:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
ffffffff8000a5ef:	48 83 7d a8 00       	cmpq   $0x0,-0x58(%rbp)
ffffffff8000a5f4:	75 15                	jne    ffffffff8000a60b <sys_ipc_send+0x13b>
ffffffff8000a5f6:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a5fa:	e8 61 72 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a5ff:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff8000a606:	e9 1e 02 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a60b:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000a60f:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
ffffffff8000a616:	8b 4d ec             	mov    -0x14(%rbp),%ecx
ffffffff8000a619:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000a61d:	89 48 08             	mov    %ecx,0x8(%rax)
ffffffff8000a620:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000a624:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%rax)
ffffffff8000a62b:	83 7d ec 00          	cmpl   $0x0,-0x14(%rbp)
ffffffff8000a62f:	76 3d                	jbe    ffffffff8000a66e <sys_ipc_send+0x19e>
ffffffff8000a631:	48 8b 7d a8          	mov    -0x58(%rbp),%rdi
ffffffff8000a635:	48 81 c7 90 00 00 00 	add    $0x90,%rdi
ffffffff8000a63c:	48 8b 75 f0          	mov    -0x10(%rbp),%rsi
ffffffff8000a640:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff8000a643:	89 c2                	mov    %eax,%edx
ffffffff8000a645:	e8 f6 01 00 00       	call   ffffffff8000a840 <copy_from_user>
ffffffff8000a64a:	a8 01                	test   $0x1,%al
ffffffff8000a64c:	75 1e                	jne    ffffffff8000a66c <sys_ipc_send+0x19c>
ffffffff8000a64e:	48 8b 7d a8          	mov    -0x58(%rbp),%rdi
ffffffff8000a652:	e8 c9 c2 ff ff       	call   ffffffff80006920 <kfree>
ffffffff8000a657:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a65b:	e8 00 72 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a660:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000a667:	e9 bd 01 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a66c:	eb 00                	jmp    ffffffff8000a66e <sys_ipc_send+0x19e>
ffffffff8000a66e:	c7 45 a4 00 00 00 00 	movl   $0x0,-0x5c(%rbp)
ffffffff8000a675:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
ffffffff8000a679:	0f 86 8e 00 00 00    	jbe    ffffffff8000a70d <sys_ipc_send+0x23d>
ffffffff8000a67f:	c7 45 a0 00 00 00 00 	movl   $0x0,-0x60(%rbp)
ffffffff8000a686:	8b 45 a0             	mov    -0x60(%rbp),%eax
ffffffff8000a689:	3b 45 dc             	cmp    -0x24(%rbp),%eax
ffffffff8000a68c:	73 7d                	jae    ffffffff8000a70b <sys_ipc_send+0x23b>
ffffffff8000a68e:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff8000a692:	8b 45 a0             	mov    -0x60(%rbp),%eax
ffffffff8000a695:	48 c1 e0 02          	shl    $0x2,%rax
ffffffff8000a699:	48 01 c6             	add    %rax,%rsi
ffffffff8000a69c:	48 8d 7d 9c          	lea    -0x64(%rbp),%rdi
ffffffff8000a6a0:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000a6a5:	e8 96 01 00 00       	call   ffffffff8000a840 <copy_from_user>
ffffffff8000a6aa:	a8 01                	test   $0x1,%al
ffffffff8000a6ac:	75 09                	jne    ffffffff8000a6b7 <sys_ipc_send+0x1e7>
ffffffff8000a6ae:	c7 45 a4 ff ff ff ff 	movl   $0xffffffff,-0x5c(%rbp)
ffffffff8000a6b5:	eb 54                	jmp    ffffffff8000a70b <sys_ipc_send+0x23b>
ffffffff8000a6b7:	48 8b 7d d0          	mov    -0x30(%rbp),%rdi
ffffffff8000a6bb:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000a6bf:	8b 75 9c             	mov    -0x64(%rbp),%esi
ffffffff8000a6c2:	ba 10 00 00 00       	mov    $0x10,%edx
ffffffff8000a6c7:	e8 e4 77 ff ff       	call   ffffffff80001eb0 <handle_lookup>
ffffffff8000a6cc:	48 89 45 90          	mov    %rax,-0x70(%rbp)
ffffffff8000a6d0:	48 83 7d 90 00       	cmpq   $0x0,-0x70(%rbp)
ffffffff8000a6d5:	75 09                	jne    ffffffff8000a6e0 <sys_ipc_send+0x210>
ffffffff8000a6d7:	c7 45 a4 fd ff ff ff 	movl   $0xfffffffd,-0x5c(%rbp)
ffffffff8000a6de:	eb 2b                	jmp    ffffffff8000a70b <sys_ipc_send+0x23b>
ffffffff8000a6e0:	48 8b 55 90          	mov    -0x70(%rbp),%rdx
ffffffff8000a6e4:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000a6e8:	8b 4d a0             	mov    -0x60(%rbp),%ecx
ffffffff8000a6eb:	48 89 54 c8 10       	mov    %rdx,0x10(%rax,%rcx,8)
ffffffff8000a6f0:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
ffffffff8000a6f4:	8b 48 0c             	mov    0xc(%rax),%ecx
ffffffff8000a6f7:	83 c1 01             	add    $0x1,%ecx
ffffffff8000a6fa:	89 48 0c             	mov    %ecx,0xc(%rax)
ffffffff8000a6fd:	8b 45 a0             	mov    -0x60(%rbp),%eax
ffffffff8000a700:	83 c0 01             	add    $0x1,%eax
ffffffff8000a703:	89 45 a0             	mov    %eax,-0x60(%rbp)
ffffffff8000a706:	e9 7b ff ff ff       	jmp    ffffffff8000a686 <sys_ipc_send+0x1b6>
ffffffff8000a70b:	eb 00                	jmp    ffffffff8000a70d <sys_ipc_send+0x23d>
ffffffff8000a70d:	83 7d a4 00          	cmpl   $0x0,-0x5c(%rbp)
ffffffff8000a711:	74 1d                	je     ffffffff8000a730 <sys_ipc_send+0x260>
ffffffff8000a713:	48 8b 7d a8          	mov    -0x58(%rbp),%rdi
ffffffff8000a717:	e8 d4 01 00 00       	call   ffffffff8000a8f0 <free_message>
ffffffff8000a71c:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a720:	e8 3b 71 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a725:	8b 45 a4             	mov    -0x5c(%rbp),%eax
ffffffff8000a728:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff8000a72b:	e9 f9 00 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a730:	48 8b 7d b8          	mov    -0x48(%rbp),%rdi
ffffffff8000a734:	e8 07 02 00 00       	call   ffffffff8000a940 <spinlock_acquire>
ffffffff8000a739:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff8000a73d:	8b 4d b4             	mov    -0x4c(%rbp),%ecx
ffffffff8000a740:	f6 44 08 08 01       	testb  $0x1,0x8(%rax,%rcx,1)
ffffffff8000a745:	75 27                	jne    ffffffff8000a76e <sys_ipc_send+0x29e>
ffffffff8000a747:	48 8b 7d b8          	mov    -0x48(%rbp),%rdi
ffffffff8000a74b:	e8 30 02 00 00       	call   ffffffff8000a980 <spinlock_release>
ffffffff8000a750:	48 8b 7d a8          	mov    -0x58(%rbp),%rdi
ffffffff8000a754:	e8 97 01 00 00       	call   ffffffff8000a8f0 <free_message>
ffffffff8000a759:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a75d:	e8 fe 70 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a762:	c7 45 fc f4 ff ff ff 	movl   $0xfffffff4,-0x4(%rbp)
ffffffff8000a769:	e9 bb 00 00 00       	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a76e:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff8000a772:	48 83 c0 10          	add    $0x10,%rax
ffffffff8000a776:	8b 4d b4             	mov    -0x4c(%rbp),%ecx
ffffffff8000a779:	48 6b c9 18          	imul   $0x18,%rcx,%rcx
ffffffff8000a77d:	48 01 c8             	add    %rcx,%rax
ffffffff8000a780:	48 89 45 88          	mov    %rax,-0x78(%rbp)
ffffffff8000a784:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff8000a788:	83 78 10 40          	cmpl   $0x40,0x10(%rax)
ffffffff8000a78c:	73 11                	jae    ffffffff8000a79f <sys_ipc_send+0x2cf>
ffffffff8000a78e:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff8000a792:	8b 40 14             	mov    0x14(%rax),%eax
ffffffff8000a795:	03 45 ec             	add    -0x14(%rbp),%eax
ffffffff8000a798:	3d 00 00 01 00       	cmp    $0x10000,%eax
ffffffff8000a79d:	76 24                	jbe    ffffffff8000a7c3 <sys_ipc_send+0x2f3>
ffffffff8000a79f:	48 8b 7d b8          	mov    -0x48(%rbp),%rdi
ffffffff8000a7a3:	e8 d8 01 00 00       	call   ffffffff8000a980 <spinlock_release>
ffffffff8000a7a8:	48 8b 7d a8          	mov    -0x58(%rbp),%rdi
ffffffff8000a7ac:	e8 3f 01 00 00       	call   ffffffff8000a8f0 <free_message>
ffffffff8000a7b1:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a7b5:	e8 a6 70 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a7ba:	c7 45 fc f5 ff ff ff 	movl   $0xfffffff5,-0x4(%rbp)
ffffffff8000a7c1:	eb 66                	jmp    ffffffff8000a829 <sys_ipc_send+0x359>
ffffffff8000a7c3:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff8000a7c7:	48 83 78 08 00       	cmpq   $0x0,0x8(%rax)
ffffffff8000a7cc:	74 11                	je     ffffffff8000a7df <sys_ipc_send+0x30f>
ffffffff8000a7ce:	48 8b 4d a8          	mov    -0x58(%rbp),%rcx
ffffffff8000a7d2:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff8000a7d6:	48 8b 40 08          	mov    0x8(%rax),%rax
ffffffff8000a7da:	48 89 08             	mov    %rcx,(%rax)
ffffffff8000a7dd:	eb 0b                	jmp    ffffffff8000a7ea <sys_ipc_send+0x31a>
ffffffff8000a7df:	48 8b 4d a8          	mov    -0x58(%rbp),%rcx
ffffffff8000a7e3:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff8000a7e7:	48 89 08             	mov    %rcx,(%rax)
ffffffff8000a7ea:	48 8b 4d a8          	mov    -0x58(%rbp),%rcx
ffffffff8000a7ee:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff8000a7f2:	48 89 48 08          	mov    %rcx,0x8(%rax)
ffffffff8000a7f6:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff8000a7fa:	8b 48 10             	mov    0x10(%rax),%ecx
ffffffff8000a7fd:	83 c1 01             	add    $0x1,%ecx
ffffffff8000a800:	89 48 10             	mov    %ecx,0x10(%rax)
ffffffff8000a803:	8b 4d ec             	mov    -0x14(%rbp),%ecx
ffffffff8000a806:	48 8b 45 88          	mov    -0x78(%rbp),%rax
ffffffff8000a80a:	03 48 14             	add    0x14(%rax),%ecx
ffffffff8000a80d:	89 48 14             	mov    %ecx,0x14(%rax)
ffffffff8000a810:	48 8b 7d b8          	mov    -0x48(%rbp),%rdi
ffffffff8000a814:	e8 67 01 00 00       	call   ffffffff8000a980 <spinlock_release>
ffffffff8000a819:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000a81d:	e8 3e 70 ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a822:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff8000a829:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff8000a82c:	48 81 c4 80 00 00 00 	add    $0x80,%rsp
ffffffff8000a833:	5d                   	pop    %rbp
ffffffff8000a834:	c3                   	ret
ffffffff8000a835:	66 66 2e 0f 1f 84 00 	data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000a83c:	00 00 00 00 

ffffffff8000a840 <copy_from_user>:
ffffffff8000a840:	55                   	push   %rbp
ffffffff8000a841:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a844:	48 83 ec 30          	sub    $0x30,%rsp
ffffffff8000a848:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000a84c:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff8000a850:	48 89 55 e0          	mov    %rdx,-0x20(%rbp)
ffffffff8000a854:	48 83 7d e0 00       	cmpq   $0x0,-0x20(%rbp)
ffffffff8000a859:	75 06                	jne    ffffffff8000a861 <copy_from_user+0x21>
ffffffff8000a85b:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
ffffffff8000a85f:	eb 7d                	jmp    ffffffff8000a8de <copy_from_user+0x9e>
ffffffff8000a861:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000a865:	48 8b 75 e0          	mov    -0x20(%rbp),%rsi
ffffffff8000a869:	e8 72 a4 ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000a86e:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000a871:	75 06                	jne    ffffffff8000a879 <copy_from_user+0x39>
ffffffff8000a873:	c6 45 ff 00          	movb   $0x0,-0x1(%rbp)
ffffffff8000a877:	eb 65                	jmp    ffffffff8000a8de <copy_from_user+0x9e>
ffffffff8000a879:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
ffffffff8000a880:	8b 45 dc             	mov    -0x24(%rbp),%eax
ffffffff8000a883:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000a887:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000a88b:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
ffffffff8000a88f:	48 8d 15 1a 00 00 00 	lea    0x1a(%rip),%rdx        # ffffffff8000a8b0 <copy_from_user+0x70>
ffffffff8000a896:	65 48 89 14 25 28 10 	mov    %rdx,%gs:0x1028
ffffffff8000a89d:	00 00 
ffffffff8000a89f:	f3 a4                	rep movsb (%rsi),(%rdi)
ffffffff8000a8a1:	65 48 c7 04 25 28 10 	movq   $0x0,%gs:0x1028
ffffffff8000a8a8:	00 00 00 00 00 00 
ffffffff8000a8ae:	eb 0f                	jmp    ffffffff8000a8bf <copy_from_user+0x7f>
ffffffff8000a8b0:	89 c0                	mov    %eax,%eax
ffffffff8000a8b2:	65 48 c7 04 25 28 10 	movq   $0x0,%gs:0x1028
ffffffff8000a8b9:	00 00 00 00 00 00 
ffffffff8000a8bf:	48 89 55 d0          	mov    %rdx,-0x30(%rbp)
ffffffff8000a8c3:	89 45 dc             	mov    %eax,-0x24(%rbp)
ffffffff8000a8c6:	48 89 7d f0          	mov    %rdi,-0x10(%rbp)
ffffffff8000a8ca:	48 89 75 e8          	mov    %rsi,-0x18(%rbp)
ffffffff8000a8ce:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
ffffffff8000a8d2:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
ffffffff8000a8d6:	0f 94 c0             	sete   %al
ffffffff8000a8d9:	24 01                	and    $0x1,%al
ffffffff8000a8db:	88 45 ff             	mov    %al,-0x1(%rbp)
ffffffff8000a8de:	8a 45 ff             	mov    -0x1(%rbp),%al
ffffffff8000a8e1:	24 01                	and    $0x1,%al
ffffffff8000a8e3:	48 83 c4 30          	add    $0x30,%rsp
ffffffff8000a8e7:	5d                   	pop    %rbp
ffffffff8000a8e8:	c3                   	ret
ffffffff8000a8e9:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

ffffffff8000a8f0 <free_message>:
ffffffff8000a8f0:	55                   	push   %rbp
ffffffff8000a8f1:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a8f4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff8000a8f8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000a8fc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
ffffffff8000a903:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff8000a906:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff8000a90a:	3b 41 0c             	cmp    0xc(%rcx),%eax
ffffffff8000a90d:	73 1c                	jae    ffffffff8000a92b <free_message+0x3b>
ffffffff8000a90f:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000a913:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff8000a916:	48 8b 7c c8 10       	mov    0x10(%rax,%rcx,8),%rdi
ffffffff8000a91b:	e8 40 6f ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000a920:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff8000a923:	83 c0 01             	add    $0x1,%eax
ffffffff8000a926:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff8000a929:	eb d8                	jmp    ffffffff8000a903 <free_message+0x13>
ffffffff8000a92b:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000a92f:	e8 ec bf ff ff       	call   ffffffff80006920 <kfree>
ffffffff8000a934:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000a938:	5d                   	pop    %rbp
ffffffff8000a939:	c3                   	ret
ffffffff8000a93a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

ffffffff8000a940 <spinlock_acquire>:
ffffffff8000a940:	55                   	push   %rbp
ffffffff8000a941:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a944:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff8000a948:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000a94c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000a950:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff8000a955:	e8 76 05 00 00       	call   ffffffff8000aed0 <atomic_fetch_add_u32>
ffffffff8000a95a:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff8000a95d:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000a961:	48 83 c7 04          	add    $0x4,%rdi
ffffffff8000a965:	e8 96 05 00 00       	call   ffffffff8000af00 <atomic_load_u32>
ffffffff8000a96a:	3b 45 f4             	cmp    -0xc(%rbp),%eax
ffffffff8000a96d:	74 07                	je     ffffffff8000a976 <spinlock_acquire+0x36>
ffffffff8000a96f:	e8 ac 05 00 00       	call   ffffffff8000af20 <cpu_relax>
ffffffff8000a974:	eb e7                	jmp    ffffffff8000a95d <spinlock_acquire+0x1d>
ffffffff8000a976:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000a97a:	5d                   	pop    %rbp
ffffffff8000a97b:	c3                   	ret
ffffffff8000a97c:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff8000a980 <spinlock_release>:
ffffffff8000a980:	55                   	push   %rbp
ffffffff8000a981:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a984:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff8000a988:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000a98c:	48 8b 7d f8          	mov    -0x8(%rbp),%rdi
ffffffff8000a990:	48 83 c7 04          	add    $0x4,%rdi
ffffffff8000a994:	be 01 00 00 00       	mov    $0x1,%esi
ffffffff8000a999:	e8 32 05 00 00       	call   ffffffff8000aed0 <atomic_fetch_add_u32>
ffffffff8000a99e:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000a9a2:	5d                   	pop    %rbp
ffffffff8000a9a3:	c3                   	ret
ffffffff8000a9a4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000a9ab:	00 00 00 00 00 

ffffffff8000a9b0 <sys_ipc_recv>:
ffffffff8000a9b0:	55                   	push   %rbp
ffffffff8000a9b1:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000a9b4:	48 81 ec e0 00 00 00 	sub    $0xe0,%rsp
ffffffff8000a9bb:	89 7d f8             	mov    %edi,-0x8(%rbp)
ffffffff8000a9be:	48 89 75 f0          	mov    %rsi,-0x10(%rbp)
ffffffff8000a9c2:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
ffffffff8000a9c6:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
ffffffff8000a9ca:	4c 89 45 d8          	mov    %r8,-0x28(%rbp)
ffffffff8000a9ce:	48 c7 c7 23 bc 00 80 	mov    $0xffffffff8000bc23,%rdi
ffffffff8000a9d5:	e8 96 66 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000a9da:	48 83 7d e8 00       	cmpq   $0x0,-0x18(%rbp)
ffffffff8000a9df:	74 07                	je     ffffffff8000a9e8 <sys_ipc_recv+0x38>
ffffffff8000a9e1:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
ffffffff8000a9e6:	75 0c                	jne    ffffffff8000a9f4 <sys_ipc_recv+0x44>
ffffffff8000a9e8:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000a9ef:	e9 9d 04 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000a9f4:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%rbp)
ffffffff8000a9fb:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%rbp)
ffffffff8000aa02:	48 8b 75 e8          	mov    -0x18(%rbp),%rsi
ffffffff8000aa06:	48 8d 7d d4          	lea    -0x2c(%rbp),%rdi
ffffffff8000aa0a:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000aa0f:	e8 2c fe ff ff       	call   ffffffff8000a840 <copy_from_user>
ffffffff8000aa14:	a8 01                	test   $0x1,%al
ffffffff8000aa16:	75 0c                	jne    ffffffff8000aa24 <sys_ipc_recv+0x74>
ffffffff8000aa18:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000aa1f:	e9 6d 04 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000aa24:	48 8b 75 d8          	mov    -0x28(%rbp),%rsi
ffffffff8000aa28:	48 8d 7d d0          	lea    -0x30(%rbp),%rdi
ffffffff8000aa2c:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000aa31:	e8 0a fe ff ff       	call   ffffffff8000a840 <copy_from_user>
ffffffff8000aa36:	a8 01                	test   $0x1,%al
ffffffff8000aa38:	75 0c                	jne    ffffffff8000aa46 <sys_ipc_recv+0x96>
ffffffff8000aa3a:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000aa41:	e9 4b 04 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000aa46:	83 7d d4 00          	cmpl   $0x0,-0x2c(%rbp)
ffffffff8000aa4a:	76 1f                	jbe    ffffffff8000aa6b <sys_ipc_recv+0xbb>
ffffffff8000aa4c:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000aa50:	8b 45 d4             	mov    -0x2c(%rbp),%eax
ffffffff8000aa53:	89 c6                	mov    %eax,%esi
ffffffff8000aa55:	e8 86 a2 ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000aa5a:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000aa5d:	75 0c                	jne    ffffffff8000aa6b <sys_ipc_recv+0xbb>
ffffffff8000aa5f:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000aa66:	e9 26 04 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000aa6b:	83 7d d0 00          	cmpl   $0x0,-0x30(%rbp)
ffffffff8000aa6f:	76 23                	jbe    ffffffff8000aa94 <sys_ipc_recv+0xe4>
ffffffff8000aa71:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff8000aa75:	8b 45 d0             	mov    -0x30(%rbp),%eax
ffffffff8000aa78:	89 c6                	mov    %eax,%esi
ffffffff8000aa7a:	48 c1 e6 02          	shl    $0x2,%rsi
ffffffff8000aa7e:	e8 5d a2 ff ff       	call   ffffffff80004ce0 <validate_user_ptr>
ffffffff8000aa83:	83 f8 00             	cmp    $0x0,%eax
ffffffff8000aa86:	75 0c                	jne    ffffffff8000aa94 <sys_ipc_recv+0xe4>
ffffffff8000aa88:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000aa8f:	e9 fd 03 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000aa94:	e8 67 9c ff ff       	call   ffffffff80004700 <thread_get_current>
ffffffff8000aa99:	48 8b 40 18          	mov    0x18(%rax),%rax
ffffffff8000aa9d:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
ffffffff8000aaa1:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000aaa5:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000aaa9:	8b 75 f8             	mov    -0x8(%rbp),%esi
ffffffff8000aaac:	ba 01 00 00 00       	mov    $0x1,%edx
ffffffff8000aab1:	e8 fa 73 ff ff       	call   ffffffff80001eb0 <handle_lookup>
ffffffff8000aab6:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
ffffffff8000aaba:	48 83 7d c0 00       	cmpq   $0x0,-0x40(%rbp)
ffffffff8000aabf:	75 0c                	jne    ffffffff8000aacd <sys_ipc_recv+0x11d>
ffffffff8000aac1:	c7 45 fc fd ff ff ff 	movl   $0xfffffffd,-0x4(%rbp)
ffffffff8000aac8:	e9 c4 03 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000aacd:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000aad1:	83 38 08             	cmpl   $0x8,(%rax)
ffffffff8000aad4:	74 15                	je     ffffffff8000aaeb <sys_ipc_recv+0x13b>
ffffffff8000aad6:	48 8b 7d c0          	mov    -0x40(%rbp),%rdi
ffffffff8000aada:	e8 81 6d ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000aadf:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000aae6:	e9 a6 03 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000aaeb:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
ffffffff8000aaef:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
ffffffff8000aaf3:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff8000aaf7:	48 8b 40 10          	mov    0x10(%rax),%rax
ffffffff8000aafb:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
ffffffff8000aaff:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
ffffffff8000ab03:	8b 40 18             	mov    0x18(%rax),%eax
ffffffff8000ab06:	89 45 ac             	mov    %eax,-0x54(%rbp)
ffffffff8000ab09:	48 8b 7d b0          	mov    -0x50(%rbp),%rdi
ffffffff8000ab0d:	e8 2e fe ff ff       	call   ffffffff8000a940 <spinlock_acquire>
ffffffff8000ab12:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff8000ab16:	48 83 c0 10          	add    $0x10,%rax
ffffffff8000ab1a:	8b 4d ac             	mov    -0x54(%rbp),%ecx
ffffffff8000ab1d:	48 6b c9 18          	imul   $0x18,%rcx,%rcx
ffffffff8000ab21:	48 01 c8             	add    %rcx,%rax
ffffffff8000ab24:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
ffffffff8000ab28:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff8000ab2c:	83 78 10 00          	cmpl   $0x0,0x10(%rax)
ffffffff8000ab30:	75 42                	jne    ffffffff8000ab74 <sys_ipc_recv+0x1c4>
ffffffff8000ab32:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
ffffffff8000ab36:	8b 4d ac             	mov    -0x54(%rbp),%ecx
ffffffff8000ab39:	83 f1 01             	xor    $0x1,%ecx
ffffffff8000ab3c:	89 c9                	mov    %ecx,%ecx
ffffffff8000ab3e:	8a 44 08 08          	mov    0x8(%rax,%rcx,1),%al
ffffffff8000ab42:	24 01                	and    $0x1,%al
ffffffff8000ab44:	88 45 9f             	mov    %al,-0x61(%rbp)
ffffffff8000ab47:	48 8b 7d b0          	mov    -0x50(%rbp),%rdi
ffffffff8000ab4b:	e8 30 fe ff ff       	call   ffffffff8000a980 <spinlock_release>
ffffffff8000ab50:	48 8b 7d c0          	mov    -0x40(%rbp),%rdi
ffffffff8000ab54:	e8 07 6d ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000ab59:	8a 55 9f             	mov    -0x61(%rbp),%dl
ffffffff8000ab5c:	b8 f4 ff ff ff       	mov    $0xfffffff4,%eax
ffffffff8000ab61:	b9 f5 ff ff ff       	mov    $0xfffffff5,%ecx
ffffffff8000ab66:	f6 c2 01             	test   $0x1,%dl
ffffffff8000ab69:	0f 45 c1             	cmovne %ecx,%eax
ffffffff8000ab6c:	89 45 fc             	mov    %eax,-0x4(%rbp)
ffffffff8000ab6f:	e9 1d 03 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000ab74:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff8000ab78:	48 8b 00             	mov    (%rax),%rax
ffffffff8000ab7b:	48 89 45 90          	mov    %rax,-0x70(%rbp)
ffffffff8000ab7f:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ab83:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff8000ab86:	3b 45 d4             	cmp    -0x2c(%rbp),%eax
ffffffff8000ab89:	77 0c                	ja     ffffffff8000ab97 <sys_ipc_recv+0x1e7>
ffffffff8000ab8b:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ab8f:	8b 40 0c             	mov    0xc(%rax),%eax
ffffffff8000ab92:	3b 45 d0             	cmp    -0x30(%rbp),%eax
ffffffff8000ab95:	76 56                	jbe    ffffffff8000abed <sys_ipc_recv+0x23d>
ffffffff8000ab97:	48 8b 7d b0          	mov    -0x50(%rbp),%rdi
ffffffff8000ab9b:	e8 e0 fd ff ff       	call   ffffffff8000a980 <spinlock_release>
ffffffff8000aba0:	48 8b 7d c0          	mov    -0x40(%rbp),%rdi
ffffffff8000aba4:	e8 b7 6c ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000aba9:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000abad:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff8000abb0:	89 45 8c             	mov    %eax,-0x74(%rbp)
ffffffff8000abb3:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000abb7:	8b 40 0c             	mov    0xc(%rax),%eax
ffffffff8000abba:	89 45 88             	mov    %eax,-0x78(%rbp)
ffffffff8000abbd:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000abc1:	48 8d 75 8c          	lea    -0x74(%rbp),%rsi
ffffffff8000abc5:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000abca:	e8 51 f8 ff ff       	call   ffffffff8000a420 <copy_to_user>
ffffffff8000abcf:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000abd3:	48 8d 75 88          	lea    -0x78(%rbp),%rsi
ffffffff8000abd7:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000abdc:	e8 3f f8 ff ff       	call   ffffffff8000a420 <copy_to_user>
ffffffff8000abe1:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000abe8:	e9 a4 02 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000abed:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000abf1:	48 8b 08             	mov    (%rax),%rcx
ffffffff8000abf4:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff8000abf8:	48 89 08             	mov    %rcx,(%rax)
ffffffff8000abfb:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff8000abff:	48 83 38 00          	cmpq   $0x0,(%rax)
ffffffff8000ac03:	75 0c                	jne    ffffffff8000ac11 <sys_ipc_recv+0x261>
ffffffff8000ac05:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff8000ac09:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
ffffffff8000ac10:	00 
ffffffff8000ac11:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff8000ac15:	8b 48 10             	mov    0x10(%rax),%ecx
ffffffff8000ac18:	83 c1 ff             	add    $0xffffffff,%ecx
ffffffff8000ac1b:	89 48 10             	mov    %ecx,0x10(%rax)
ffffffff8000ac1e:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ac22:	8b 50 08             	mov    0x8(%rax),%edx
ffffffff8000ac25:	48 8b 45 a0          	mov    -0x60(%rbp),%rax
ffffffff8000ac29:	8b 48 14             	mov    0x14(%rax),%ecx
ffffffff8000ac2c:	29 d1                	sub    %edx,%ecx
ffffffff8000ac2e:	89 48 14             	mov    %ecx,0x14(%rax)
ffffffff8000ac31:	48 8b 7d b0          	mov    -0x50(%rbp),%rdi
ffffffff8000ac35:	e8 46 fd ff ff       	call   ffffffff8000a980 <spinlock_release>
ffffffff8000ac3a:	48 8b 7d c0          	mov    -0x40(%rbp),%rdi
ffffffff8000ac3e:	e8 1d 6c ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000ac43:	c7 45 84 00 00 00 00 	movl   $0x0,-0x7c(%rbp)
ffffffff8000ac4a:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ac4e:	83 78 08 00          	cmpl   $0x0,0x8(%rax)
ffffffff8000ac52:	76 38                	jbe    ffffffff8000ac8c <sys_ipc_recv+0x2dc>
ffffffff8000ac54:	48 8b 7d f0          	mov    -0x10(%rbp),%rdi
ffffffff8000ac58:	48 8b 75 90          	mov    -0x70(%rbp),%rsi
ffffffff8000ac5c:	48 81 c6 90 00 00 00 	add    $0x90,%rsi
ffffffff8000ac63:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ac67:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff8000ac6a:	89 c2                	mov    %eax,%edx
ffffffff8000ac6c:	e8 af f7 ff ff       	call   ffffffff8000a420 <copy_to_user>
ffffffff8000ac71:	a8 01                	test   $0x1,%al
ffffffff8000ac73:	75 15                	jne    ffffffff8000ac8a <sys_ipc_recv+0x2da>
ffffffff8000ac75:	48 8b 7d 90          	mov    -0x70(%rbp),%rdi
ffffffff8000ac79:	e8 72 fc ff ff       	call   ffffffff8000a8f0 <free_message>
ffffffff8000ac7e:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000ac85:	e9 07 02 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000ac8a:	eb 00                	jmp    ffffffff8000ac8c <sys_ipc_recv+0x2dc>
ffffffff8000ac8c:	c7 45 80 00 00 00 00 	movl   $0x0,-0x80(%rbp)
ffffffff8000ac93:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ac97:	83 78 0c 00          	cmpl   $0x0,0xc(%rax)
ffffffff8000ac9b:	0f 86 ac 01 00 00    	jbe    ffffffff8000ae4d <sys_ipc_recv+0x49d>
ffffffff8000aca1:	c7 85 3c ff ff ff 00 	movl   $0x0,-0xc4(%rbp)
ffffffff8000aca8:	00 00 00 
ffffffff8000acab:	8b 85 3c ff ff ff    	mov    -0xc4(%rbp),%eax
ffffffff8000acb1:	48 8b 4d 90          	mov    -0x70(%rbp),%rcx
ffffffff8000acb5:	3b 41 0c             	cmp    0xc(%rcx),%eax
ffffffff8000acb8:	0f 83 84 01 00 00    	jae    ffffffff8000ae42 <sys_ipc_recv+0x492>
ffffffff8000acbe:	c7 85 38 ff ff ff 7b 	movl   $0x7b,-0xc8(%rbp)
ffffffff8000acc5:	00 00 00 
ffffffff8000acc8:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000accc:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000acd0:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000acd4:	8b 8d 3c ff ff ff    	mov    -0xc4(%rbp),%ecx
ffffffff8000acda:	48 8b 74 c8 10       	mov    0x10(%rax,%rcx,8),%rsi
ffffffff8000acdf:	8b 95 38 ff ff ff    	mov    -0xc8(%rbp),%edx
ffffffff8000ace5:	e8 b6 6c ff ff       	call   ffffffff800019a0 <handle_create>
ffffffff8000acea:	89 85 34 ff ff ff    	mov    %eax,-0xcc(%rbp)
ffffffff8000acf0:	48 c7 c7 37 bb 00 80 	mov    $0xffffffff8000bb37,%rdi
ffffffff8000acf7:	e8 74 63 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000acfc:	8b 85 34 ff ff ff    	mov    -0xcc(%rbp),%eax
ffffffff8000ad02:	89 c7                	mov    %eax,%edi
ffffffff8000ad04:	e8 97 62 ff ff       	call   ffffffff80000fa0 <print_hex>
ffffffff8000ad09:	48 c7 c7 eb b9 00 80 	mov    $0xffffffff8000b9eb,%rdi
ffffffff8000ad10:	e8 5b 63 ff ff       	call   ffffffff80001070 <kernel_print>
ffffffff8000ad15:	83 bd 34 ff ff ff 00 	cmpl   $0x0,-0xcc(%rbp)
ffffffff8000ad1c:	75 55                	jne    ffffffff8000ad73 <sys_ipc_recv+0x3c3>
ffffffff8000ad1e:	c7 85 30 ff ff ff 00 	movl   $0x0,-0xd0(%rbp)
ffffffff8000ad25:	00 00 00 
ffffffff8000ad28:	8b 85 30 ff ff ff    	mov    -0xd0(%rbp),%eax
ffffffff8000ad2e:	3b 45 80             	cmp    -0x80(%rbp),%eax
ffffffff8000ad31:	73 2b                	jae    ffffffff8000ad5e <sys_ipc_recv+0x3ae>
ffffffff8000ad33:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000ad37:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000ad3b:	8b 85 30 ff ff ff    	mov    -0xd0(%rbp),%eax
ffffffff8000ad41:	8b b4 85 40 ff ff ff 	mov    -0xc0(%rbp,%rax,4),%esi
ffffffff8000ad48:	e8 03 73 ff ff       	call   ffffffff80002050 <handle_close>
ffffffff8000ad4d:	8b 85 30 ff ff ff    	mov    -0xd0(%rbp),%eax
ffffffff8000ad53:	83 c0 01             	add    $0x1,%eax
ffffffff8000ad56:	89 85 30 ff ff ff    	mov    %eax,-0xd0(%rbp)
ffffffff8000ad5c:	eb ca                	jmp    ffffffff8000ad28 <sys_ipc_recv+0x378>
ffffffff8000ad5e:	48 8b 7d 90          	mov    -0x70(%rbp),%rdi
ffffffff8000ad62:	e8 89 fb ff ff       	call   ffffffff8000a8f0 <free_message>
ffffffff8000ad67:	c7 45 fc fe ff ff ff 	movl   $0xfffffffe,-0x4(%rbp)
ffffffff8000ad6e:	e9 1e 01 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000ad73:	48 8b 7d e0          	mov    -0x20(%rbp),%rdi
ffffffff8000ad77:	8b 85 3c ff ff ff    	mov    -0xc4(%rbp),%eax
ffffffff8000ad7d:	48 c1 e0 02          	shl    $0x2,%rax
ffffffff8000ad81:	48 01 c7             	add    %rax,%rdi
ffffffff8000ad84:	48 8d b5 34 ff ff ff 	lea    -0xcc(%rbp),%rsi
ffffffff8000ad8b:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000ad90:	e8 8b f6 ff ff       	call   ffffffff8000a420 <copy_to_user>
ffffffff8000ad95:	a8 01                	test   $0x1,%al
ffffffff8000ad97:	75 68                	jne    ffffffff8000ae01 <sys_ipc_recv+0x451>
ffffffff8000ad99:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000ad9d:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000ada1:	8b b5 34 ff ff ff    	mov    -0xcc(%rbp),%esi
ffffffff8000ada7:	e8 a4 72 ff ff       	call   ffffffff80002050 <handle_close>
ffffffff8000adac:	c7 85 2c ff ff ff 00 	movl   $0x0,-0xd4(%rbp)
ffffffff8000adb3:	00 00 00 
ffffffff8000adb6:	8b 85 2c ff ff ff    	mov    -0xd4(%rbp),%eax
ffffffff8000adbc:	3b 45 80             	cmp    -0x80(%rbp),%eax
ffffffff8000adbf:	73 2b                	jae    ffffffff8000adec <sys_ipc_recv+0x43c>
ffffffff8000adc1:	48 8b 7d c8          	mov    -0x38(%rbp),%rdi
ffffffff8000adc5:	48 83 c7 40          	add    $0x40,%rdi
ffffffff8000adc9:	8b 85 2c ff ff ff    	mov    -0xd4(%rbp),%eax
ffffffff8000adcf:	8b b4 85 40 ff ff ff 	mov    -0xc0(%rbp,%rax,4),%esi
ffffffff8000add6:	e8 75 72 ff ff       	call   ffffffff80002050 <handle_close>
ffffffff8000addb:	8b 85 2c ff ff ff    	mov    -0xd4(%rbp),%eax
ffffffff8000ade1:	83 c0 01             	add    $0x1,%eax
ffffffff8000ade4:	89 85 2c ff ff ff    	mov    %eax,-0xd4(%rbp)
ffffffff8000adea:	eb ca                	jmp    ffffffff8000adb6 <sys_ipc_recv+0x406>
ffffffff8000adec:	48 8b 7d 90          	mov    -0x70(%rbp),%rdi
ffffffff8000adf0:	e8 fb fa ff ff       	call   ffffffff8000a8f0 <free_message>
ffffffff8000adf5:	c7 45 fc ff ff ff ff 	movl   $0xffffffff,-0x4(%rbp)
ffffffff8000adfc:	e9 90 00 00 00       	jmp    ffffffff8000ae91 <sys_ipc_recv+0x4e1>
ffffffff8000ae01:	8b 8d 34 ff ff ff    	mov    -0xcc(%rbp),%ecx
ffffffff8000ae07:	8b 45 80             	mov    -0x80(%rbp),%eax
ffffffff8000ae0a:	89 8c 85 40 ff ff ff 	mov    %ecx,-0xc0(%rbp,%rax,4)
ffffffff8000ae11:	8b 45 80             	mov    -0x80(%rbp),%eax
ffffffff8000ae14:	83 c0 01             	add    $0x1,%eax
ffffffff8000ae17:	89 45 80             	mov    %eax,-0x80(%rbp)
ffffffff8000ae1a:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ae1e:	8b 8d 3c ff ff ff    	mov    -0xc4(%rbp),%ecx
ffffffff8000ae24:	48 8b 7c c8 10       	mov    0x10(%rax,%rcx,8),%rdi
ffffffff8000ae29:	e8 32 6a ff ff       	call   ffffffff80001860 <kobject_release>
ffffffff8000ae2e:	8b 85 3c ff ff ff    	mov    -0xc4(%rbp),%eax
ffffffff8000ae34:	83 c0 01             	add    $0x1,%eax
ffffffff8000ae37:	89 85 3c ff ff ff    	mov    %eax,-0xc4(%rbp)
ffffffff8000ae3d:	e9 69 fe ff ff       	jmp    ffffffff8000acab <sys_ipc_recv+0x2fb>
ffffffff8000ae42:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ae46:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%rax)
ffffffff8000ae4d:	48 8b 45 90          	mov    -0x70(%rbp),%rax
ffffffff8000ae51:	8b 40 08             	mov    0x8(%rax),%eax
ffffffff8000ae54:	89 85 28 ff ff ff    	mov    %eax,-0xd8(%rbp)
ffffffff8000ae5a:	48 8b 7d e8          	mov    -0x18(%rbp),%rdi
ffffffff8000ae5e:	48 8d b5 28 ff ff ff 	lea    -0xd8(%rbp),%rsi
ffffffff8000ae65:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000ae6a:	e8 b1 f5 ff ff       	call   ffffffff8000a420 <copy_to_user>
ffffffff8000ae6f:	48 8b 7d d8          	mov    -0x28(%rbp),%rdi
ffffffff8000ae73:	48 8d 75 80          	lea    -0x80(%rbp),%rsi
ffffffff8000ae77:	ba 04 00 00 00       	mov    $0x4,%edx
ffffffff8000ae7c:	e8 9f f5 ff ff       	call   ffffffff8000a420 <copy_to_user>
ffffffff8000ae81:	48 8b 7d 90          	mov    -0x70(%rbp),%rdi
ffffffff8000ae85:	e8 66 fa ff ff       	call   ffffffff8000a8f0 <free_message>
ffffffff8000ae8a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
ffffffff8000ae91:	8b 45 fc             	mov    -0x4(%rbp),%eax
ffffffff8000ae94:	48 81 c4 e0 00 00 00 	add    $0xe0,%rsp
ffffffff8000ae9b:	5d                   	pop    %rbp
ffffffff8000ae9c:	c3                   	ret
ffffffff8000ae9d:	0f 1f 00             	nopl   (%rax)

ffffffff8000aea0 <atomic_store_u32>:
ffffffff8000aea0:	55                   	push   %rbp
ffffffff8000aea1:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000aea4:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff8000aea8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000aeac:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000aeaf:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000aeb3:	8b 4d f4             	mov    -0xc(%rbp),%ecx
ffffffff8000aeb6:	89 4d f0             	mov    %ecx,-0x10(%rbp)
ffffffff8000aeb9:	8b 4d f0             	mov    -0x10(%rbp),%ecx
ffffffff8000aebc:	89 08                	mov    %ecx,(%rax)
ffffffff8000aebe:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000aec2:	5d                   	pop    %rbp
ffffffff8000aec3:	c3                   	ret
ffffffff8000aec4:	66 66 66 2e 0f 1f 84 	data16 data16 cs nopw 0x0(%rax,%rax,1)
ffffffff8000aecb:	00 00 00 00 00 

ffffffff8000aed0 <atomic_fetch_add_u32>:
ffffffff8000aed0:	55                   	push   %rbp
ffffffff8000aed1:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000aed4:	48 83 ec 18          	sub    $0x18,%rsp
ffffffff8000aed8:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000aedc:	89 75 f4             	mov    %esi,-0xc(%rbp)
ffffffff8000aedf:	48 8b 4d f8          	mov    -0x8(%rbp),%rcx
ffffffff8000aee3:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff8000aee6:	89 45 f0             	mov    %eax,-0x10(%rbp)
ffffffff8000aee9:	8b 45 f0             	mov    -0x10(%rbp),%eax
ffffffff8000aeec:	f0 0f c1 01          	lock xadd %eax,(%rcx)
ffffffff8000aef0:	89 45 ec             	mov    %eax,-0x14(%rbp)
ffffffff8000aef3:	8b 45 ec             	mov    -0x14(%rbp),%eax
ffffffff8000aef6:	48 83 c4 18          	add    $0x18,%rsp
ffffffff8000aefa:	5d                   	pop    %rbp
ffffffff8000aefb:	c3                   	ret
ffffffff8000aefc:	0f 1f 40 00          	nopl   0x0(%rax)

ffffffff8000af00 <atomic_load_u32>:
ffffffff8000af00:	55                   	push   %rbp
ffffffff8000af01:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000af04:	48 83 ec 10          	sub    $0x10,%rsp
ffffffff8000af08:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
ffffffff8000af0c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
ffffffff8000af10:	8b 00                	mov    (%rax),%eax
ffffffff8000af12:	89 45 f4             	mov    %eax,-0xc(%rbp)
ffffffff8000af15:	8b 45 f4             	mov    -0xc(%rbp),%eax
ffffffff8000af18:	48 83 c4 10          	add    $0x10,%rsp
ffffffff8000af1c:	5d                   	pop    %rbp
ffffffff8000af1d:	c3                   	ret
ffffffff8000af1e:	66 90                	xchg   %ax,%ax

ffffffff8000af20 <cpu_relax>:
ffffffff8000af20:	55                   	push   %rbp
ffffffff8000af21:	48 89 e5             	mov    %rsp,%rbp
ffffffff8000af24:	f3 90                	pause
ffffffff8000af26:	5d                   	pop    %rbp
ffffffff8000af27:	c3                   	ret
