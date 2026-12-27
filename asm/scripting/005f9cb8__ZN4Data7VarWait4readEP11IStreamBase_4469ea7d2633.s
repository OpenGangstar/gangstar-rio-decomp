/* _ZN4Data7VarWait4readEP11IStreamBase
 * Data::VarWait::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10879
 * Address: 0x005f9cb8  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VarWait
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10879
 * Status: analysis listing
 */

005f9cb8 <_ZN4Data7VarWait4readEP11IStreamBase>:
  5f9cb8:	e92d4070 	push	{r4, r5, r6, lr}
  5f9cbc:	e1a04001 	mov	r4, r1
  5f9cc0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f9cc4:	e2801004 	add	r1, r0, #4	; 0x4
  5f9cc8:	e3a03000 	mov	r3, #0	; 0x0
  5f9ccc:	e1a05000 	mov	r5, r0
  5f9cd0:	e594c000 	ldr	ip, [r4]
  5f9cd4:	e1a00004 	mov	r0, r4
  5f9cd8:	e3a02004 	mov	r2, #4	; 0x4
  5f9cdc:	e1a0e00f 	mov	lr, pc
  5f9ce0:	e59cf014 	ldr	pc, [ip, #20]
  5f9ce4:	e3a03001 	mov	r3, #1	; 0x1
  5f9ce8:	e3530000 	cmp	r3, #0	; 0x0
  5f9cec:	e58d3004 	str	r3, [sp, #4]
  5f9cf0:	1a00000f 	bne	5f9d34 <_ZN4Data7VarWait4readEP11IStreamBase+0x7c>
  5f9cf4:	e2853005 	add	r3, r5, #5	; 0x5
  5f9cf8:	e2852006 	add	r2, r5, #6	; 0x6
  5f9cfc:	e5d20001 	ldrb	r0, [r2, #1]
  5f9d00:	e1530002 	cmp	r3, r2
  5f9d04:	e5531001 	ldrb	r1, [r3, #-1]
  5f9d08:	e0201001 	eor	r1, r0, r1
  5f9d0c:	e5431001 	strb	r1, [r3, #-1]
  5f9d10:	e5d20001 	ldrb	r0, [r2, #1]
  5f9d14:	e0211000 	eor	r1, r1, r0
  5f9d18:	e5c21001 	strb	r1, [r2, #1]
  5f9d1c:	e5530001 	ldrb	r0, [r3, #-1]
  5f9d20:	e2422001 	sub	r2, r2, #1	; 0x1
  5f9d24:	e0211000 	eor	r1, r1, r0
  5f9d28:	e5431001 	strb	r1, [r3, #-1]
  5f9d2c:	e2833001 	add	r3, r3, #1	; 0x1
  5f9d30:	3afffff1 	bcc	5f9cfc <_ZN4Data7VarWait4readEP11IStreamBase+0x44>
  5f9d34:	e285600c 	add	r6, r5, #12	; 0xc
  5f9d38:	e594c000 	ldr	ip, [r4]
  5f9d3c:	e3a02001 	mov	r2, #1	; 0x1
  5f9d40:	e3a03000 	mov	r3, #0	; 0x0
  5f9d44:	e1a00004 	mov	r0, r4
  5f9d48:	e2851008 	add	r1, r5, #8	; 0x8
  5f9d4c:	e1a0e00f 	mov	lr, pc
  5f9d50:	e59cf014 	ldr	pc, [ip, #20]
  5f9d54:	e594c000 	ldr	ip, [r4]
  5f9d58:	e3a02004 	mov	r2, #4	; 0x4
  5f9d5c:	e3a03000 	mov	r3, #0	; 0x0
  5f9d60:	e1a00004 	mov	r0, r4
  5f9d64:	e1a01006 	mov	r1, r6
  5f9d68:	e1a0e00f 	mov	lr, pc
  5f9d6c:	e59cf014 	ldr	pc, [ip, #20]
  5f9d70:	e2855010 	add	r5, r5, #16	; 0x10
  5f9d74:	e1a00006 	mov	r0, r6
  5f9d78:	ebfd3892 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9d7c:	e1a00004 	mov	r0, r4
  5f9d80:	e594c000 	ldr	ip, [r4]
  5f9d84:	e1a01005 	mov	r1, r5
  5f9d88:	e3a02004 	mov	r2, #4	; 0x4
  5f9d8c:	e3a03000 	mov	r3, #0	; 0x0
  5f9d90:	e1a0e00f 	mov	lr, pc
  5f9d94:	e59cf014 	ldr	pc, [ip, #20]
  5f9d98:	e1a00005 	mov	r0, r5
  5f9d9c:	ebfd3889 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9da0:	e28dd008 	add	sp, sp, #8	; 0x8
  5f9da4:	e8bd8070 	pop	{r4, r5, r6, pc}
