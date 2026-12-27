/* _ZN4Data15ActorMeleeReset4readEP11IStreamBase
 * Data::ActorMeleeReset::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35765
 * Address: 0x005eef70  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorMeleeReset
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35765
 * Status: analysis listing
 */

005eef70 <_ZN4Data15ActorMeleeReset4readEP11IStreamBase>:
  5eef70:	e92d4070 	push	{r4, r5, r6, lr}
  5eef74:	e1a04001 	mov	r4, r1
  5eef78:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eef7c:	e2801004 	add	r1, r0, #4	; 0x4
  5eef80:	e3a03000 	mov	r3, #0	; 0x0
  5eef84:	e1a05000 	mov	r5, r0
  5eef88:	e594c000 	ldr	ip, [r4]
  5eef8c:	e1a00004 	mov	r0, r4
  5eef90:	e3a02004 	mov	r2, #4	; 0x4
  5eef94:	e1a0e00f 	mov	lr, pc
  5eef98:	e59cf014 	ldr	pc, [ip, #20]
  5eef9c:	e3a03001 	mov	r3, #1	; 0x1
  5eefa0:	e3530000 	cmp	r3, #0	; 0x0
  5eefa4:	e58d3000 	str	r3, [sp]
  5eefa8:	1a00000f 	bne	5eefec <_ZN4Data15ActorMeleeReset4readEP11IStreamBase+0x7c>
  5eefac:	e2853005 	add	r3, r5, #5	; 0x5
  5eefb0:	e2852006 	add	r2, r5, #6	; 0x6
  5eefb4:	e5d20001 	ldrb	r0, [r2, #1]
  5eefb8:	e1530002 	cmp	r3, r2
  5eefbc:	e5531001 	ldrb	r1, [r3, #-1]
  5eefc0:	e0201001 	eor	r1, r0, r1
  5eefc4:	e5431001 	strb	r1, [r3, #-1]
  5eefc8:	e5d20001 	ldrb	r0, [r2, #1]
  5eefcc:	e0211000 	eor	r1, r1, r0
  5eefd0:	e5c21001 	strb	r1, [r2, #1]
  5eefd4:	e5530001 	ldrb	r0, [r3, #-1]
  5eefd8:	e2422001 	sub	r2, r2, #1	; 0x1
  5eefdc:	e0211000 	eor	r1, r1, r0
  5eefe0:	e5431001 	strb	r1, [r3, #-1]
  5eefe4:	e2833001 	add	r3, r3, #1	; 0x1
  5eefe8:	3afffff1 	bcc	5eefb4 <_ZN4Data15ActorMeleeReset4readEP11IStreamBase+0x44>
  5eefec:	e28d6004 	add	r6, sp, #4	; 0x4
  5eeff0:	e3a02004 	mov	r2, #4	; 0x4
  5eeff4:	e3a03000 	mov	r3, #0	; 0x0
  5eeff8:	e594c000 	ldr	ip, [r4]
  5eeffc:	e1a00004 	mov	r0, r4
  5ef000:	e1a01006 	mov	r1, r6
  5ef004:	e1a0e00f 	mov	lr, pc
  5ef008:	e59cf014 	ldr	pc, [ip, #20]
  5ef00c:	e2855008 	add	r5, r5, #8	; 0x8
  5ef010:	e1a00006 	mov	r0, r6
  5ef014:	eb009c61 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef018:	e59d1004 	ldr	r1, [sp, #4]
  5ef01c:	e1a00005 	mov	r0, r5
  5ef020:	ebfd6640 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef024:	e1a00005 	mov	r0, r5
  5ef028:	eb00a3ad 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef02c:	e59d2004 	ldr	r2, [sp, #4]
  5ef030:	e3a03000 	mov	r3, #0	; 0x0
  5ef034:	e1a01000 	mov	r1, r0
  5ef038:	e1a00004 	mov	r0, r4
  5ef03c:	ebf680f7 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef040:	e28dd008 	add	sp, sp, #8	; 0x8
  5ef044:	e8bd8070 	pop	{r4, r5, r6, pc}
