/* _ZN4Data16ActorLowerWeapon4readEP11IStreamBase
 * Data::ActorLowerWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 798
 * Address: 0x005eec10  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorLowerWeapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 798
 * Status: analysis listing
 */

005eec10 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase>:
  5eec10:	e92d4070 	push	{r4, r5, r6, lr}
  5eec14:	e1a04001 	mov	r4, r1
  5eec18:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eec1c:	e2801004 	add	r1, r0, #4	; 0x4
  5eec20:	e3a03000 	mov	r3, #0	; 0x0
  5eec24:	e1a05000 	mov	r5, r0
  5eec28:	e594c000 	ldr	ip, [r4]
  5eec2c:	e1a00004 	mov	r0, r4
  5eec30:	e3a02004 	mov	r2, #4	; 0x4
  5eec34:	e1a0e00f 	mov	lr, pc
  5eec38:	e59cf014 	ldr	pc, [ip, #20]
  5eec3c:	e3a03001 	mov	r3, #1	; 0x1
  5eec40:	e3530000 	cmp	r3, #0	; 0x0
  5eec44:	e58d3000 	str	r3, [sp]
  5eec48:	1a00000f 	bne	5eec8c <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0x7c>
  5eec4c:	e2853005 	add	r3, r5, #5	; 0x5
  5eec50:	e2852006 	add	r2, r5, #6	; 0x6
  5eec54:	e5d20001 	ldrb	r0, [r2, #1]
  5eec58:	e1530002 	cmp	r3, r2
  5eec5c:	e5531001 	ldrb	r1, [r3, #-1]
  5eec60:	e0201001 	eor	r1, r0, r1
  5eec64:	e5431001 	strb	r1, [r3, #-1]
  5eec68:	e5d20001 	ldrb	r0, [r2, #1]
  5eec6c:	e0211000 	eor	r1, r1, r0
  5eec70:	e5c21001 	strb	r1, [r2, #1]
  5eec74:	e5530001 	ldrb	r0, [r3, #-1]
  5eec78:	e2422001 	sub	r2, r2, #1	; 0x1
  5eec7c:	e0211000 	eor	r1, r1, r0
  5eec80:	e5431001 	strb	r1, [r3, #-1]
  5eec84:	e2833001 	add	r3, r3, #1	; 0x1
  5eec88:	3afffff1 	bcc	5eec54 <_ZN4Data16ActorLowerWeapon4readEP11IStreamBase+0x44>
  5eec8c:	e28d6004 	add	r6, sp, #4	; 0x4
  5eec90:	e3a02004 	mov	r2, #4	; 0x4
  5eec94:	e3a03000 	mov	r3, #0	; 0x0
  5eec98:	e594c000 	ldr	ip, [r4]
  5eec9c:	e1a00004 	mov	r0, r4
  5eeca0:	e1a01006 	mov	r1, r6
  5eeca4:	e1a0e00f 	mov	lr, pc
  5eeca8:	e59cf014 	ldr	pc, [ip, #20]
  5eecac:	e2855008 	add	r5, r5, #8	; 0x8
  5eecb0:	e1a00006 	mov	r0, r6
  5eecb4:	eb009d39 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eecb8:	e59d1004 	ldr	r1, [sp, #4]
  5eecbc:	e1a00005 	mov	r0, r5
  5eecc0:	ebfd6718 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eecc4:	e1a00005 	mov	r0, r5
  5eecc8:	eb00a485 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eeccc:	e59d2004 	ldr	r2, [sp, #4]
  5eecd0:	e3a03000 	mov	r3, #0	; 0x0
  5eecd4:	e1a01000 	mov	r1, r0
  5eecd8:	e1a00004 	mov	r0, r4
  5eecdc:	ebf681cf 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eece0:	e28dd008 	add	sp, sp, #8	; 0x8
  5eece4:	e8bd8070 	pop	{r4, r5, r6, pc}
