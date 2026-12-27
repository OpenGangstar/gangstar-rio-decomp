/* _ZN4Data13ActorSetGuard4readEP11IStreamBase
 * Data::ActorSetGuard::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14627
 * Address: 0x005eff3c  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetGuard
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14627
 * Status: analysis listing
 */

005eff3c <_ZN4Data13ActorSetGuard4readEP11IStreamBase>:
  5eff3c:	e92d4070 	push	{r4, r5, r6, lr}
  5eff40:	e2806004 	add	r6, r0, #4	; 0x4
  5eff44:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eff48:	e591c000 	ldr	ip, [r1]
  5eff4c:	e1a04001 	mov	r4, r1
  5eff50:	e3a02004 	mov	r2, #4	; 0x4
  5eff54:	e3a03000 	mov	r3, #0	; 0x0
  5eff58:	e1a05000 	mov	r5, r0
  5eff5c:	e1a00001 	mov	r0, r1
  5eff60:	e1a01006 	mov	r1, r6
  5eff64:	e1a0e00f 	mov	lr, pc
  5eff68:	e59cf014 	ldr	pc, [ip, #20]
  5eff6c:	e1a00006 	mov	r0, r6
  5eff70:	ebfd6014 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5eff74:	e3a03000 	mov	r3, #0	; 0x0
  5eff78:	e594c000 	ldr	ip, [r4]
  5eff7c:	e1a00004 	mov	r0, r4
  5eff80:	e2851008 	add	r1, r5, #8	; 0x8
  5eff84:	e3a02004 	mov	r2, #4	; 0x4
  5eff88:	e1a0e00f 	mov	lr, pc
  5eff8c:	e59cf014 	ldr	pc, [ip, #20]
  5eff90:	e3a03001 	mov	r3, #1	; 0x1
  5eff94:	e3530000 	cmp	r3, #0	; 0x0
  5eff98:	e58d3000 	str	r3, [sp]
  5eff9c:	1a00000f 	bne	5effe0 <_ZN4Data13ActorSetGuard4readEP11IStreamBase+0xa4>
  5effa0:	e2853009 	add	r3, r5, #9	; 0x9
  5effa4:	e285200a 	add	r2, r5, #10	; 0xa
  5effa8:	e5d20001 	ldrb	r0, [r2, #1]
  5effac:	e1520003 	cmp	r2, r3
  5effb0:	e5531001 	ldrb	r1, [r3, #-1]
  5effb4:	e0201001 	eor	r1, r0, r1
  5effb8:	e5431001 	strb	r1, [r3, #-1]
  5effbc:	e5d20001 	ldrb	r0, [r2, #1]
  5effc0:	e0211000 	eor	r1, r1, r0
  5effc4:	e5c21001 	strb	r1, [r2, #1]
  5effc8:	e5530001 	ldrb	r0, [r3, #-1]
  5effcc:	e2422001 	sub	r2, r2, #1	; 0x1
  5effd0:	e0211000 	eor	r1, r1, r0
  5effd4:	e5431001 	strb	r1, [r3, #-1]
  5effd8:	e2833001 	add	r3, r3, #1	; 0x1
  5effdc:	8afffff1 	bhi	5effa8 <_ZN4Data13ActorSetGuard4readEP11IStreamBase+0x6c>
  5effe0:	e3a03000 	mov	r3, #0	; 0x0
  5effe4:	e594c000 	ldr	ip, [r4]
  5effe8:	e1a00004 	mov	r0, r4
  5effec:	e285100c 	add	r1, r5, #12	; 0xc
  5efff0:	e3a02004 	mov	r2, #4	; 0x4
  5efff4:	e1a0e00f 	mov	lr, pc
  5efff8:	e59cf014 	ldr	pc, [ip, #20]
  5efffc:	e3a03001 	mov	r3, #1	; 0x1
  5f0000:	e3530000 	cmp	r3, #0	; 0x0
  5f0004:	e58d3000 	str	r3, [sp]
  5f0008:	1a00000f 	bne	5f004c <_ZN4Data13ActorSetGuard4readEP11IStreamBase+0x110>
  5f000c:	e285300d 	add	r3, r5, #13	; 0xd
  5f0010:	e285200e 	add	r2, r5, #14	; 0xe
  5f0014:	e5d20001 	ldrb	r0, [r2, #1]
  5f0018:	e1520003 	cmp	r2, r3
  5f001c:	e5531001 	ldrb	r1, [r3, #-1]
  5f0020:	e0201001 	eor	r1, r0, r1
  5f0024:	e5431001 	strb	r1, [r3, #-1]
  5f0028:	e5d20001 	ldrb	r0, [r2, #1]
  5f002c:	e0211000 	eor	r1, r1, r0
  5f0030:	e5c21001 	strb	r1, [r2, #1]
  5f0034:	e5530001 	ldrb	r0, [r3, #-1]
  5f0038:	e2422001 	sub	r2, r2, #1	; 0x1
  5f003c:	e0211000 	eor	r1, r1, r0
  5f0040:	e5431001 	strb	r1, [r3, #-1]
  5f0044:	e2833001 	add	r3, r3, #1	; 0x1
  5f0048:	8afffff1 	bhi	5f0014 <_ZN4Data13ActorSetGuard4readEP11IStreamBase+0xd8>
  5f004c:	e28d6004 	add	r6, sp, #4	; 0x4
  5f0050:	e594c000 	ldr	ip, [r4]
  5f0054:	e3a02001 	mov	r2, #1	; 0x1
  5f0058:	e3a03000 	mov	r3, #0	; 0x0
  5f005c:	e1a00004 	mov	r0, r4
  5f0060:	e2851010 	add	r1, r5, #16	; 0x10
  5f0064:	e1a0e00f 	mov	lr, pc
  5f0068:	e59cf014 	ldr	pc, [ip, #20]
  5f006c:	e3a02004 	mov	r2, #4	; 0x4
  5f0070:	e3a03000 	mov	r3, #0	; 0x0
  5f0074:	e594c000 	ldr	ip, [r4]
  5f0078:	e1a00004 	mov	r0, r4
  5f007c:	e1a01006 	mov	r1, r6
  5f0080:	e1a0e00f 	mov	lr, pc
  5f0084:	e59cf014 	ldr	pc, [ip, #20]
  5f0088:	e2855014 	add	r5, r5, #20	; 0x14
  5f008c:	e1a00006 	mov	r0, r6
  5f0090:	eb009842 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0094:	e59d1004 	ldr	r1, [sp, #4]
  5f0098:	e1a00005 	mov	r0, r5
  5f009c:	ebfd6221 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f00a0:	e1a00005 	mov	r0, r5
  5f00a4:	eb009f8e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f00a8:	e59d2004 	ldr	r2, [sp, #4]
  5f00ac:	e3a03000 	mov	r3, #0	; 0x0
  5f00b0:	e1a01000 	mov	r1, r0
  5f00b4:	e1a00004 	mov	r0, r4
  5f00b8:	ebf67cd8 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f00bc:	e28dd008 	add	sp, sp, #8	; 0x8
  5f00c0:	e8bd8070 	pop	{r4, r5, r6, pc}
