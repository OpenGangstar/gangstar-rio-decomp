/* _ZN4Data13SystemPlaySfx4readEP11IStreamBase
 * Data::SystemPlaySfx::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9431
 * Address: 0x005f8cec  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemPlaySfx
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9431
 * Status: analysis listing
 */

005f8cec <_ZN4Data13SystemPlaySfx4readEP11IStreamBase>:
  5f8cec:	e92d4070 	push	{r4, r5, r6, lr}
  5f8cf0:	e1a04001 	mov	r4, r1
  5f8cf4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f8cf8:	e2801004 	add	r1, r0, #4	; 0x4
  5f8cfc:	e3a03000 	mov	r3, #0	; 0x0
  5f8d00:	e1a05000 	mov	r5, r0
  5f8d04:	e594c000 	ldr	ip, [r4]
  5f8d08:	e1a00004 	mov	r0, r4
  5f8d0c:	e3a02004 	mov	r2, #4	; 0x4
  5f8d10:	e1a0e00f 	mov	lr, pc
  5f8d14:	e59cf014 	ldr	pc, [ip, #20]
  5f8d18:	e3a03001 	mov	r3, #1	; 0x1
  5f8d1c:	e3530000 	cmp	r3, #0	; 0x0
  5f8d20:	e58d3000 	str	r3, [sp]
  5f8d24:	1a00000f 	bne	5f8d68 <_ZN4Data13SystemPlaySfx4readEP11IStreamBase+0x7c>
  5f8d28:	e2853005 	add	r3, r5, #5	; 0x5
  5f8d2c:	e2852006 	add	r2, r5, #6	; 0x6
  5f8d30:	e5d20001 	ldrb	r0, [r2, #1]
  5f8d34:	e1530002 	cmp	r3, r2
  5f8d38:	e5531001 	ldrb	r1, [r3, #-1]
  5f8d3c:	e0201001 	eor	r1, r0, r1
  5f8d40:	e5431001 	strb	r1, [r3, #-1]
  5f8d44:	e5d20001 	ldrb	r0, [r2, #1]
  5f8d48:	e0211000 	eor	r1, r1, r0
  5f8d4c:	e5c21001 	strb	r1, [r2, #1]
  5f8d50:	e5530001 	ldrb	r0, [r3, #-1]
  5f8d54:	e2422001 	sub	r2, r2, #1	; 0x1
  5f8d58:	e0211000 	eor	r1, r1, r0
  5f8d5c:	e5431001 	strb	r1, [r3, #-1]
  5f8d60:	e2833001 	add	r3, r3, #1	; 0x1
  5f8d64:	3afffff1 	bcc	5f8d30 <_ZN4Data13SystemPlaySfx4readEP11IStreamBase+0x44>
  5f8d68:	e28d6004 	add	r6, sp, #4	; 0x4
  5f8d6c:	e3a02004 	mov	r2, #4	; 0x4
  5f8d70:	e3a03000 	mov	r3, #0	; 0x0
  5f8d74:	e594c000 	ldr	ip, [r4]
  5f8d78:	e1a00004 	mov	r0, r4
  5f8d7c:	e1a01006 	mov	r1, r6
  5f8d80:	e1a0e00f 	mov	lr, pc
  5f8d84:	e59cf014 	ldr	pc, [ip, #20]
  5f8d88:	e2855008 	add	r5, r5, #8	; 0x8
  5f8d8c:	e1a00006 	mov	r0, r6
  5f8d90:	eb007502 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8d94:	e59d1004 	ldr	r1, [sp, #4]
  5f8d98:	e1a00005 	mov	r0, r5
  5f8d9c:	ebfd3ee1 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8da0:	e1a00005 	mov	r0, r5
  5f8da4:	eb007c4e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8da8:	e59d2004 	ldr	r2, [sp, #4]
  5f8dac:	e3a03000 	mov	r3, #0	; 0x0
  5f8db0:	e1a01000 	mov	r1, r0
  5f8db4:	e1a00004 	mov	r0, r4
  5f8db8:	ebf65998 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8dbc:	e28dd008 	add	sp, sp, #8	; 0x8
  5f8dc0:	e8bd8070 	pop	{r4, r5, r6, pc}
