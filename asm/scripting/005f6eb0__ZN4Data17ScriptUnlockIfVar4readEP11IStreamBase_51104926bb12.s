/* _ZN4Data17ScriptUnlockIfVar4readEP11IStreamBase
 * Data::ScriptUnlockIfVar::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32448
 * Address: 0x005f6eb0  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptUnlockIfVar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32448
 * Status: analysis listing
 */

005f6eb0 <_ZN4Data17ScriptUnlockIfVar4readEP11IStreamBase>:
  5f6eb0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f6eb4:	e1a04001 	mov	r4, r1
  5f6eb8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f6ebc:	e2801004 	add	r1, r0, #4	; 0x4
  5f6ec0:	e3a03000 	mov	r3, #0	; 0x0
  5f6ec4:	e1a05000 	mov	r5, r0
  5f6ec8:	e594c000 	ldr	ip, [r4]
  5f6ecc:	e1a00004 	mov	r0, r4
  5f6ed0:	e3a02004 	mov	r2, #4	; 0x4
  5f6ed4:	e1a0e00f 	mov	lr, pc
  5f6ed8:	e59cf014 	ldr	pc, [ip, #20]
  5f6edc:	e3a03001 	mov	r3, #1	; 0x1
  5f6ee0:	e3530000 	cmp	r3, #0	; 0x0
  5f6ee4:	e58d3004 	str	r3, [sp, #4]
  5f6ee8:	1a00000f 	bne	5f6f2c <_ZN4Data17ScriptUnlockIfVar4readEP11IStreamBase+0x7c>
  5f6eec:	e2853005 	add	r3, r5, #5	; 0x5
  5f6ef0:	e2852006 	add	r2, r5, #6	; 0x6
  5f6ef4:	e5d20001 	ldrb	r0, [r2, #1]
  5f6ef8:	e1530002 	cmp	r3, r2
  5f6efc:	e5531001 	ldrb	r1, [r3, #-1]
  5f6f00:	e0201001 	eor	r1, r0, r1
  5f6f04:	e5431001 	strb	r1, [r3, #-1]
  5f6f08:	e5d20001 	ldrb	r0, [r2, #1]
  5f6f0c:	e0211000 	eor	r1, r1, r0
  5f6f10:	e5c21001 	strb	r1, [r2, #1]
  5f6f14:	e5530001 	ldrb	r0, [r3, #-1]
  5f6f18:	e2422001 	sub	r2, r2, #1	; 0x1
  5f6f1c:	e0211000 	eor	r1, r1, r0
  5f6f20:	e5431001 	strb	r1, [r3, #-1]
  5f6f24:	e2833001 	add	r3, r3, #1	; 0x1
  5f6f28:	3afffff1 	bcc	5f6ef4 <_ZN4Data17ScriptUnlockIfVar4readEP11IStreamBase+0x44>
  5f6f2c:	e2857008 	add	r7, r5, #8	; 0x8
  5f6f30:	e594c000 	ldr	ip, [r4]
  5f6f34:	e3a02004 	mov	r2, #4	; 0x4
  5f6f38:	e3a03000 	mov	r3, #0	; 0x0
  5f6f3c:	e1a00004 	mov	r0, r4
  5f6f40:	e1a01007 	mov	r1, r7
  5f6f44:	e1a0e00f 	mov	lr, pc
  5f6f48:	e59cf014 	ldr	pc, [ip, #20]
  5f6f4c:	e285600c 	add	r6, r5, #12	; 0xc
  5f6f50:	e1a00007 	mov	r0, r7
  5f6f54:	e2857010 	add	r7, r5, #16	; 0x10
  5f6f58:	ebfd441a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6f5c:	e594c000 	ldr	ip, [r4]
  5f6f60:	e3a02004 	mov	r2, #4	; 0x4
  5f6f64:	e3a03000 	mov	r3, #0	; 0x0
  5f6f68:	e1a00004 	mov	r0, r4
  5f6f6c:	e1a01006 	mov	r1, r6
  5f6f70:	e1a0e00f 	mov	lr, pc
  5f6f74:	e59cf014 	ldr	pc, [ip, #20]
  5f6f78:	e1a00006 	mov	r0, r6
  5f6f7c:	ebfd4411 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6f80:	e594c000 	ldr	ip, [r4]
  5f6f84:	e3a02004 	mov	r2, #4	; 0x4
  5f6f88:	e3a03000 	mov	r3, #0	; 0x0
  5f6f8c:	e1a00004 	mov	r0, r4
  5f6f90:	e1a01007 	mov	r1, r7
  5f6f94:	e1a0e00f 	mov	lr, pc
  5f6f98:	e59cf014 	ldr	pc, [ip, #20]
  5f6f9c:	e2855014 	add	r5, r5, #20	; 0x14
  5f6fa0:	e1a00007 	mov	r0, r7
  5f6fa4:	ebfd4407 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6fa8:	e1a00004 	mov	r0, r4
  5f6fac:	e594c000 	ldr	ip, [r4]
  5f6fb0:	e1a01005 	mov	r1, r5
  5f6fb4:	e3a02004 	mov	r2, #4	; 0x4
  5f6fb8:	e3a03000 	mov	r3, #0	; 0x0
  5f6fbc:	e1a0e00f 	mov	lr, pc
  5f6fc0:	e59cf014 	ldr	pc, [ip, #20]
  5f6fc4:	e1a00005 	mov	r0, r5
  5f6fc8:	ebfd43fe 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f6fcc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f6fd0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
