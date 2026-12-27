/* _ZN4Data13BehaviorDebug4readEP11IStreamBase
 * Data::BehaviorDebug::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4952
 * Address: 0x005f1fac  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::BehaviorDebug
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4952
 * Status: analysis listing
 */

005f1fac <_ZN4Data13BehaviorDebug4readEP11IStreamBase>:
  5f1fac:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f1fb0:	e1a04001 	mov	r4, r1
  5f1fb4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f1fb8:	e2801004 	add	r1, r0, #4	; 0x4
  5f1fbc:	e3a03000 	mov	r3, #0	; 0x0
  5f1fc0:	e1a05000 	mov	r5, r0
  5f1fc4:	e594c000 	ldr	ip, [r4]
  5f1fc8:	e1a00004 	mov	r0, r4
  5f1fcc:	e3a02004 	mov	r2, #4	; 0x4
  5f1fd0:	e1a0e00f 	mov	lr, pc
  5f1fd4:	e59cf014 	ldr	pc, [ip, #20]
  5f1fd8:	e3a03001 	mov	r3, #1	; 0x1
  5f1fdc:	e3530000 	cmp	r3, #0	; 0x0
  5f1fe0:	e58d3000 	str	r3, [sp]
  5f1fe4:	1a00000f 	bne	5f2028 <_ZN4Data13BehaviorDebug4readEP11IStreamBase+0x7c>
  5f1fe8:	e2853005 	add	r3, r5, #5	; 0x5
  5f1fec:	e2852006 	add	r2, r5, #6	; 0x6
  5f1ff0:	e5d20001 	ldrb	r0, [r2, #1]
  5f1ff4:	e1530002 	cmp	r3, r2
  5f1ff8:	e5531001 	ldrb	r1, [r3, #-1]
  5f1ffc:	e0201001 	eor	r1, r0, r1
  5f2000:	e5431001 	strb	r1, [r3, #-1]
  5f2004:	e5d20001 	ldrb	r0, [r2, #1]
  5f2008:	e0211000 	eor	r1, r1, r0
  5f200c:	e5c21001 	strb	r1, [r2, #1]
  5f2010:	e5530001 	ldrb	r0, [r3, #-1]
  5f2014:	e2422001 	sub	r2, r2, #1	; 0x1
  5f2018:	e0211000 	eor	r1, r1, r0
  5f201c:	e5431001 	strb	r1, [r3, #-1]
  5f2020:	e2833001 	add	r3, r3, #1	; 0x1
  5f2024:	3afffff1 	bcc	5f1ff0 <_ZN4Data13BehaviorDebug4readEP11IStreamBase+0x44>
  5f2028:	e28d7004 	add	r7, sp, #4	; 0x4
  5f202c:	e594c000 	ldr	ip, [r4]
  5f2030:	e3a02004 	mov	r2, #4	; 0x4
  5f2034:	e3a03000 	mov	r3, #0	; 0x0
  5f2038:	e1a00004 	mov	r0, r4
  5f203c:	e1a01007 	mov	r1, r7
  5f2040:	e1a0e00f 	mov	lr, pc
  5f2044:	e59cf014 	ldr	pc, [ip, #20]
  5f2048:	e2856008 	add	r6, r5, #8	; 0x8
  5f204c:	e1a00007 	mov	r0, r7
  5f2050:	e285500c 	add	r5, r5, #12	; 0xc
  5f2054:	eb009051 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2058:	e59d1004 	ldr	r1, [sp, #4]
  5f205c:	e1a00006 	mov	r0, r6
  5f2060:	ebfd5a30 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2064:	e1a00006 	mov	r0, r6
  5f2068:	eb00979d 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f206c:	e59d2004 	ldr	r2, [sp, #4]
  5f2070:	e3a03000 	mov	r3, #0	; 0x0
  5f2074:	e1a01000 	mov	r1, r0
  5f2078:	e1a00004 	mov	r0, r4
  5f207c:	ebf674e7 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2080:	e1a00004 	mov	r0, r4
  5f2084:	e594c000 	ldr	ip, [r4]
  5f2088:	e1a01005 	mov	r1, r5
  5f208c:	e3a02004 	mov	r2, #4	; 0x4
  5f2090:	e3a03000 	mov	r3, #0	; 0x0
  5f2094:	e1a0e00f 	mov	lr, pc
  5f2098:	e59cf014 	ldr	pc, [ip, #20]
  5f209c:	e1a00005 	mov	r0, r5
  5f20a0:	ebfd57c8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f20a4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f20a8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
