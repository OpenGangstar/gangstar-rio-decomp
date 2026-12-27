/* _ZN4Data14PlayerGiveCash4readEP11IStreamBase
 * Data::PlayerGiveCash::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20296
 * Address: 0x005f5d94  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerGiveCash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20296
 * Status: analysis listing
 */

005f5d94 <_ZN4Data14PlayerGiveCash4readEP11IStreamBase>:
  5f5d94:	e92d4030 	push	{r4, r5, lr}
  5f5d98:	e1a04001 	mov	r4, r1
  5f5d9c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f5da0:	e2801004 	add	r1, r0, #4	; 0x4
  5f5da4:	e3a03000 	mov	r3, #0	; 0x0
  5f5da8:	e1a05000 	mov	r5, r0
  5f5dac:	e594c000 	ldr	ip, [r4]
  5f5db0:	e1a00004 	mov	r0, r4
  5f5db4:	e3a02004 	mov	r2, #4	; 0x4
  5f5db8:	e1a0e00f 	mov	lr, pc
  5f5dbc:	e59cf014 	ldr	pc, [ip, #20]
  5f5dc0:	e3a03001 	mov	r3, #1	; 0x1
  5f5dc4:	e3530000 	cmp	r3, #0	; 0x0
  5f5dc8:	e58d3004 	str	r3, [sp, #4]
  5f5dcc:	1a00000f 	bne	5f5e10 <_ZN4Data14PlayerGiveCash4readEP11IStreamBase+0x7c>
  5f5dd0:	e2853005 	add	r3, r5, #5	; 0x5
  5f5dd4:	e2852006 	add	r2, r5, #6	; 0x6
  5f5dd8:	e5d20001 	ldrb	r0, [r2, #1]
  5f5ddc:	e1530002 	cmp	r3, r2
  5f5de0:	e5531001 	ldrb	r1, [r3, #-1]
  5f5de4:	e0201001 	eor	r1, r0, r1
  5f5de8:	e5431001 	strb	r1, [r3, #-1]
  5f5dec:	e5d20001 	ldrb	r0, [r2, #1]
  5f5df0:	e0211000 	eor	r1, r1, r0
  5f5df4:	e5c21001 	strb	r1, [r2, #1]
  5f5df8:	e5530001 	ldrb	r0, [r3, #-1]
  5f5dfc:	e2422001 	sub	r2, r2, #1	; 0x1
  5f5e00:	e0211000 	eor	r1, r1, r0
  5f5e04:	e5431001 	strb	r1, [r3, #-1]
  5f5e08:	e2833001 	add	r3, r3, #1	; 0x1
  5f5e0c:	3afffff1 	bcc	5f5dd8 <_ZN4Data14PlayerGiveCash4readEP11IStreamBase+0x44>
  5f5e10:	e2855008 	add	r5, r5, #8	; 0x8
  5f5e14:	e1a00004 	mov	r0, r4
  5f5e18:	e594c000 	ldr	ip, [r4]
  5f5e1c:	e1a01005 	mov	r1, r5
  5f5e20:	e3a02004 	mov	r2, #4	; 0x4
  5f5e24:	e3a03000 	mov	r3, #0	; 0x0
  5f5e28:	e1a0e00f 	mov	lr, pc
  5f5e2c:	e59cf014 	ldr	pc, [ip, #20]
  5f5e30:	e1a00005 	mov	r0, r5
  5f5e34:	ebfd4863 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5e38:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5e3c:	e8bd8030 	pop	{r4, r5, pc}
