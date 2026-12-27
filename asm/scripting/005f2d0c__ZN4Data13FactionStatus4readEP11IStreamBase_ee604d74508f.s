/* _ZN4Data13FactionStatus4readEP11IStreamBase
 * Data::FactionStatus::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27101
 * Address: 0x005f2d0c  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::FactionStatus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27101
 * Status: analysis listing
 */

005f2d0c <_ZN4Data13FactionStatus4readEP11IStreamBase>:
  5f2d0c:	e92d4070 	push	{r4, r5, r6, lr}
  5f2d10:	e1a04001 	mov	r4, r1
  5f2d14:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f2d18:	e2801004 	add	r1, r0, #4	; 0x4
  5f2d1c:	e3a03000 	mov	r3, #0	; 0x0
  5f2d20:	e1a05000 	mov	r5, r0
  5f2d24:	e594c000 	ldr	ip, [r4]
  5f2d28:	e1a00004 	mov	r0, r4
  5f2d2c:	e3a02004 	mov	r2, #4	; 0x4
  5f2d30:	e1a0e00f 	mov	lr, pc
  5f2d34:	e59cf014 	ldr	pc, [ip, #20]
  5f2d38:	e3a03001 	mov	r3, #1	; 0x1
  5f2d3c:	e3530000 	cmp	r3, #0	; 0x0
  5f2d40:	e58d3004 	str	r3, [sp, #4]
  5f2d44:	1a00000f 	bne	5f2d88 <_ZN4Data13FactionStatus4readEP11IStreamBase+0x7c>
  5f2d48:	e2853005 	add	r3, r5, #5	; 0x5
  5f2d4c:	e2852006 	add	r2, r5, #6	; 0x6
  5f2d50:	e5d20001 	ldrb	r0, [r2, #1]
  5f2d54:	e1530002 	cmp	r3, r2
  5f2d58:	e5531001 	ldrb	r1, [r3, #-1]
  5f2d5c:	e0201001 	eor	r1, r0, r1
  5f2d60:	e5431001 	strb	r1, [r3, #-1]
  5f2d64:	e5d20001 	ldrb	r0, [r2, #1]
  5f2d68:	e0211000 	eor	r1, r1, r0
  5f2d6c:	e5c21001 	strb	r1, [r2, #1]
  5f2d70:	e5530001 	ldrb	r0, [r3, #-1]
  5f2d74:	e2422001 	sub	r2, r2, #1	; 0x1
  5f2d78:	e0211000 	eor	r1, r1, r0
  5f2d7c:	e5431001 	strb	r1, [r3, #-1]
  5f2d80:	e2833001 	add	r3, r3, #1	; 0x1
  5f2d84:	3afffff1 	bcc	5f2d50 <_ZN4Data13FactionStatus4readEP11IStreamBase+0x44>
  5f2d88:	e285600c 	add	r6, r5, #12	; 0xc
  5f2d8c:	e594c000 	ldr	ip, [r4]
  5f2d90:	e3a02001 	mov	r2, #1	; 0x1
  5f2d94:	e3a03000 	mov	r3, #0	; 0x0
  5f2d98:	e1a00004 	mov	r0, r4
  5f2d9c:	e2851008 	add	r1, r5, #8	; 0x8
  5f2da0:	e1a0e00f 	mov	lr, pc
  5f2da4:	e59cf014 	ldr	pc, [ip, #20]
  5f2da8:	e1a00004 	mov	r0, r4
  5f2dac:	e594c000 	ldr	ip, [r4]
  5f2db0:	e1a01006 	mov	r1, r6
  5f2db4:	e3a02004 	mov	r2, #4	; 0x4
  5f2db8:	e3a03000 	mov	r3, #0	; 0x0
  5f2dbc:	e1a0e00f 	mov	lr, pc
  5f2dc0:	e59cf014 	ldr	pc, [ip, #20]
  5f2dc4:	e1a00006 	mov	r0, r6
  5f2dc8:	ebfd547e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2dcc:	e28dd008 	add	sp, sp, #8	; 0x8
  5f2dd0:	e8bd8070 	pop	{r4, r5, r6, pc}
