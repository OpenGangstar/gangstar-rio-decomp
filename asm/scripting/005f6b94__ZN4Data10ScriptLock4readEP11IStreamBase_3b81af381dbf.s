/* _ZN4Data10ScriptLock4readEP11IStreamBase
 * Data::ScriptLock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25747
 * Address: 0x005f6b94  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptLock
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25747
 * Status: analysis listing
 */

005f6b94 <_ZN4Data10ScriptLock4readEP11IStreamBase>:
  5f6b94:	e92d4030 	push	{r4, r5, lr}
  5f6b98:	e1a04001 	mov	r4, r1
  5f6b9c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f6ba0:	e2801004 	add	r1, r0, #4	; 0x4
  5f6ba4:	e3a03000 	mov	r3, #0	; 0x0
  5f6ba8:	e1a05000 	mov	r5, r0
  5f6bac:	e594c000 	ldr	ip, [r4]
  5f6bb0:	e1a00004 	mov	r0, r4
  5f6bb4:	e3a02004 	mov	r2, #4	; 0x4
  5f6bb8:	e1a0e00f 	mov	lr, pc
  5f6bbc:	e59cf014 	ldr	pc, [ip, #20]
  5f6bc0:	e3a03001 	mov	r3, #1	; 0x1
  5f6bc4:	e3530000 	cmp	r3, #0	; 0x0
  5f6bc8:	e58d3004 	str	r3, [sp, #4]
  5f6bcc:	1a00000f 	bne	5f6c10 <_ZN4Data10ScriptLock4readEP11IStreamBase+0x7c>
  5f6bd0:	e2853005 	add	r3, r5, #5	; 0x5
  5f6bd4:	e2852006 	add	r2, r5, #6	; 0x6
  5f6bd8:	e5d20001 	ldrb	r0, [r2, #1]
  5f6bdc:	e1530002 	cmp	r3, r2
  5f6be0:	e5531001 	ldrb	r1, [r3, #-1]
  5f6be4:	e0201001 	eor	r1, r0, r1
  5f6be8:	e5431001 	strb	r1, [r3, #-1]
  5f6bec:	e5d20001 	ldrb	r0, [r2, #1]
  5f6bf0:	e0211000 	eor	r1, r1, r0
  5f6bf4:	e5c21001 	strb	r1, [r2, #1]
  5f6bf8:	e5530001 	ldrb	r0, [r3, #-1]
  5f6bfc:	e2422001 	sub	r2, r2, #1	; 0x1
  5f6c00:	e0211000 	eor	r1, r1, r0
  5f6c04:	e5431001 	strb	r1, [r3, #-1]
  5f6c08:	e2833001 	add	r3, r3, #1	; 0x1
  5f6c0c:	3afffff1 	bcc	5f6bd8 <_ZN4Data10ScriptLock4readEP11IStreamBase+0x44>
  5f6c10:	e2855008 	add	r5, r5, #8	; 0x8
  5f6c14:	e1a00004 	mov	r0, r4
  5f6c18:	e594c000 	ldr	ip, [r4]
  5f6c1c:	e1a01005 	mov	r1, r5
  5f6c20:	e3a02004 	mov	r2, #4	; 0x4
  5f6c24:	e3a03000 	mov	r3, #0	; 0x0
  5f6c28:	e1a0e00f 	mov	lr, pc
  5f6c2c:	e59cf014 	ldr	pc, [ip, #20]
  5f6c30:	e1a00005 	mov	r0, r5
  5f6c34:	ebfd44e3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6c38:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f6c3c:	e8bd8030 	pop	{r4, r5, pc}
