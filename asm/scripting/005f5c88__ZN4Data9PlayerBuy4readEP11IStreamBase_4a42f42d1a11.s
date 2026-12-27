/* _ZN4Data9PlayerBuy4readEP11IStreamBase
 * Data::PlayerBuy::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26728
 * Address: 0x005f5c88  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerBuy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26728
 * Status: analysis listing
 */

005f5c88 <_ZN4Data9PlayerBuy4readEP11IStreamBase>:
  5f5c88:	e92d4030 	push	{r4, r5, lr}
  5f5c8c:	e1a04001 	mov	r4, r1
  5f5c90:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f5c94:	e2801004 	add	r1, r0, #4	; 0x4
  5f5c98:	e3a03000 	mov	r3, #0	; 0x0
  5f5c9c:	e1a05000 	mov	r5, r0
  5f5ca0:	e594c000 	ldr	ip, [r4]
  5f5ca4:	e1a00004 	mov	r0, r4
  5f5ca8:	e3a02004 	mov	r2, #4	; 0x4
  5f5cac:	e1a0e00f 	mov	lr, pc
  5f5cb0:	e59cf014 	ldr	pc, [ip, #20]
  5f5cb4:	e3a03001 	mov	r3, #1	; 0x1
  5f5cb8:	e3530000 	cmp	r3, #0	; 0x0
  5f5cbc:	e58d3004 	str	r3, [sp, #4]
  5f5cc0:	1a00000f 	bne	5f5d04 <_ZN4Data9PlayerBuy4readEP11IStreamBase+0x7c>
  5f5cc4:	e2853005 	add	r3, r5, #5	; 0x5
  5f5cc8:	e2852006 	add	r2, r5, #6	; 0x6
  5f5ccc:	e5d20001 	ldrb	r0, [r2, #1]
  5f5cd0:	e1530002 	cmp	r3, r2
  5f5cd4:	e5531001 	ldrb	r1, [r3, #-1]
  5f5cd8:	e0201001 	eor	r1, r0, r1
  5f5cdc:	e5431001 	strb	r1, [r3, #-1]
  5f5ce0:	e5d20001 	ldrb	r0, [r2, #1]
  5f5ce4:	e0211000 	eor	r1, r1, r0
  5f5ce8:	e5c21001 	strb	r1, [r2, #1]
  5f5cec:	e5530001 	ldrb	r0, [r3, #-1]
  5f5cf0:	e2422001 	sub	r2, r2, #1	; 0x1
  5f5cf4:	e0211000 	eor	r1, r1, r0
  5f5cf8:	e5431001 	strb	r1, [r3, #-1]
  5f5cfc:	e2833001 	add	r3, r3, #1	; 0x1
  5f5d00:	3afffff1 	bcc	5f5ccc <_ZN4Data9PlayerBuy4readEP11IStreamBase+0x44>
  5f5d04:	e2855008 	add	r5, r5, #8	; 0x8
  5f5d08:	e1a00004 	mov	r0, r4
  5f5d0c:	e594c000 	ldr	ip, [r4]
  5f5d10:	e1a01005 	mov	r1, r5
  5f5d14:	e3a02004 	mov	r2, #4	; 0x4
  5f5d18:	e3a03000 	mov	r3, #0	; 0x0
  5f5d1c:	e1a0e00f 	mov	lr, pc
  5f5d20:	e59cf014 	ldr	pc, [ip, #20]
  5f5d24:	e1a00005 	mov	r0, r5
  5f5d28:	ebfd48a6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5d2c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5d30:	e8bd8030 	pop	{r4, r5, pc}
