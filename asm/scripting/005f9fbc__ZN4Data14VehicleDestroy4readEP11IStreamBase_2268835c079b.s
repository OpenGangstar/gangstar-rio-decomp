/* _ZN4Data14VehicleDestroy4readEP11IStreamBase
 * Data::VehicleDestroy::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24014
 * Address: 0x005f9fbc  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VehicleDestroy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24014
 * Status: analysis listing
 */

005f9fbc <_ZN4Data14VehicleDestroy4readEP11IStreamBase>:
  5f9fbc:	e92d4070 	push	{r4, r5, r6, lr}
  5f9fc0:	e1a04001 	mov	r4, r1
  5f9fc4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f9fc8:	e2801004 	add	r1, r0, #4	; 0x4
  5f9fcc:	e3a03000 	mov	r3, #0	; 0x0
  5f9fd0:	e1a05000 	mov	r5, r0
  5f9fd4:	e594c000 	ldr	ip, [r4]
  5f9fd8:	e1a00004 	mov	r0, r4
  5f9fdc:	e3a02004 	mov	r2, #4	; 0x4
  5f9fe0:	e1a0e00f 	mov	lr, pc
  5f9fe4:	e59cf014 	ldr	pc, [ip, #20]
  5f9fe8:	e3a03001 	mov	r3, #1	; 0x1
  5f9fec:	e3530000 	cmp	r3, #0	; 0x0
  5f9ff0:	e58d3000 	str	r3, [sp]
  5f9ff4:	1a00000f 	bne	5fa038 <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0x7c>
  5f9ff8:	e2853005 	add	r3, r5, #5	; 0x5
  5f9ffc:	e2852006 	add	r2, r5, #6	; 0x6
  5fa000:	e5d20001 	ldrb	r0, [r2, #1]
  5fa004:	e1530002 	cmp	r3, r2
  5fa008:	e5531001 	ldrb	r1, [r3, #-1]
  5fa00c:	e0201001 	eor	r1, r0, r1
  5fa010:	e5431001 	strb	r1, [r3, #-1]
  5fa014:	e5d20001 	ldrb	r0, [r2, #1]
  5fa018:	e0211000 	eor	r1, r1, r0
  5fa01c:	e5c21001 	strb	r1, [r2, #1]
  5fa020:	e5530001 	ldrb	r0, [r3, #-1]
  5fa024:	e2422001 	sub	r2, r2, #1	; 0x1
  5fa028:	e0211000 	eor	r1, r1, r0
  5fa02c:	e5431001 	strb	r1, [r3, #-1]
  5fa030:	e2833001 	add	r3, r3, #1	; 0x1
  5fa034:	3afffff1 	bcc	5fa000 <_ZN4Data14VehicleDestroy4readEP11IStreamBase+0x44>
  5fa038:	e594c000 	ldr	ip, [r4]
  5fa03c:	e3a02001 	mov	r2, #1	; 0x1
  5fa040:	e3a03000 	mov	r3, #0	; 0x0
  5fa044:	e1a00004 	mov	r0, r4
  5fa048:	e2851008 	add	r1, r5, #8	; 0x8
  5fa04c:	e28d6004 	add	r6, sp, #4	; 0x4
  5fa050:	e1a0e00f 	mov	lr, pc
  5fa054:	e59cf014 	ldr	pc, [ip, #20]
  5fa058:	e594c000 	ldr	ip, [r4]
  5fa05c:	e3a02001 	mov	r2, #1	; 0x1
  5fa060:	e3a03000 	mov	r3, #0	; 0x0
  5fa064:	e1a00004 	mov	r0, r4
  5fa068:	e2851009 	add	r1, r5, #9	; 0x9
  5fa06c:	e1a0e00f 	mov	lr, pc
  5fa070:	e59cf014 	ldr	pc, [ip, #20]
  5fa074:	e3a02004 	mov	r2, #4	; 0x4
  5fa078:	e3a03000 	mov	r3, #0	; 0x0
  5fa07c:	e594c000 	ldr	ip, [r4]
  5fa080:	e1a00004 	mov	r0, r4
  5fa084:	e1a01006 	mov	r1, r6
  5fa088:	e1a0e00f 	mov	lr, pc
  5fa08c:	e59cf014 	ldr	pc, [ip, #20]
  5fa090:	e285500c 	add	r5, r5, #12	; 0xc
  5fa094:	e1a00006 	mov	r0, r6
  5fa098:	eb007040 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5fa09c:	e59d1004 	ldr	r1, [sp, #4]
  5fa0a0:	e1a00005 	mov	r0, r5
  5fa0a4:	ebfd3a1f 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5fa0a8:	e1a00005 	mov	r0, r5
  5fa0ac:	eb00778c 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5fa0b0:	e59d2004 	ldr	r2, [sp, #4]
  5fa0b4:	e3a03000 	mov	r3, #0	; 0x0
  5fa0b8:	e1a01000 	mov	r1, r0
  5fa0bc:	e1a00004 	mov	r0, r4
  5fa0c0:	ebf654d6 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5fa0c4:	e28dd008 	add	sp, sp, #8	; 0x8
  5fa0c8:	e8bd8070 	pop	{r4, r5, r6, pc}
