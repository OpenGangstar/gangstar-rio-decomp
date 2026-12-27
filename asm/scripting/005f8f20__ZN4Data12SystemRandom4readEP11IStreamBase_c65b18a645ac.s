/* _ZN4Data12SystemRandom4readEP11IStreamBase
 * Data::SystemRandom::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31720
 * Address: 0x005f8f20  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemRandom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31720
 * Status: analysis listing
 */

005f8f20 <_ZN4Data12SystemRandom4readEP11IStreamBase>:
  5f8f20:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f8f24:	e1a04001 	mov	r4, r1
  5f8f28:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f8f2c:	e2801004 	add	r1, r0, #4	; 0x4
  5f8f30:	e3a03000 	mov	r3, #0	; 0x0
  5f8f34:	e1a05000 	mov	r5, r0
  5f8f38:	e594c000 	ldr	ip, [r4]
  5f8f3c:	e1a00004 	mov	r0, r4
  5f8f40:	e3a02004 	mov	r2, #4	; 0x4
  5f8f44:	e1a0e00f 	mov	lr, pc
  5f8f48:	e59cf014 	ldr	pc, [ip, #20]
  5f8f4c:	e3a03001 	mov	r3, #1	; 0x1
  5f8f50:	e3530000 	cmp	r3, #0	; 0x0
  5f8f54:	e58d3004 	str	r3, [sp, #4]
  5f8f58:	1a00000f 	bne	5f8f9c <_ZN4Data12SystemRandom4readEP11IStreamBase+0x7c>
  5f8f5c:	e2853005 	add	r3, r5, #5	; 0x5
  5f8f60:	e2852006 	add	r2, r5, #6	; 0x6
  5f8f64:	e5d20001 	ldrb	r0, [r2, #1]
  5f8f68:	e1530002 	cmp	r3, r2
  5f8f6c:	e5531001 	ldrb	r1, [r3, #-1]
  5f8f70:	e0201001 	eor	r1, r0, r1
  5f8f74:	e5431001 	strb	r1, [r3, #-1]
  5f8f78:	e5d20001 	ldrb	r0, [r2, #1]
  5f8f7c:	e0211000 	eor	r1, r1, r0
  5f8f80:	e5c21001 	strb	r1, [r2, #1]
  5f8f84:	e5530001 	ldrb	r0, [r3, #-1]
  5f8f88:	e2422001 	sub	r2, r2, #1	; 0x1
  5f8f8c:	e0211000 	eor	r1, r1, r0
  5f8f90:	e5431001 	strb	r1, [r3, #-1]
  5f8f94:	e2833001 	add	r3, r3, #1	; 0x1
  5f8f98:	3afffff1 	bcc	5f8f64 <_ZN4Data12SystemRandom4readEP11IStreamBase+0x44>
  5f8f9c:	e2857008 	add	r7, r5, #8	; 0x8
  5f8fa0:	e594c000 	ldr	ip, [r4]
  5f8fa4:	e3a02004 	mov	r2, #4	; 0x4
  5f8fa8:	e3a03000 	mov	r3, #0	; 0x0
  5f8fac:	e1a00004 	mov	r0, r4
  5f8fb0:	e1a01007 	mov	r1, r7
  5f8fb4:	e1a0e00f 	mov	lr, pc
  5f8fb8:	e59cf014 	ldr	pc, [ip, #20]
  5f8fbc:	e285600c 	add	r6, r5, #12	; 0xc
  5f8fc0:	e1a00007 	mov	r0, r7
  5f8fc4:	e2855010 	add	r5, r5, #16	; 0x10
  5f8fc8:	ebfd3bfe 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f8fcc:	e594c000 	ldr	ip, [r4]
  5f8fd0:	e3a02004 	mov	r2, #4	; 0x4
  5f8fd4:	e3a03000 	mov	r3, #0	; 0x0
  5f8fd8:	e1a00004 	mov	r0, r4
  5f8fdc:	e1a01006 	mov	r1, r6
  5f8fe0:	e1a0e00f 	mov	lr, pc
  5f8fe4:	e59cf014 	ldr	pc, [ip, #20]
  5f8fe8:	e1a00006 	mov	r0, r6
  5f8fec:	ebfd3bf5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f8ff0:	e1a00004 	mov	r0, r4
  5f8ff4:	e594c000 	ldr	ip, [r4]
  5f8ff8:	e1a01005 	mov	r1, r5
  5f8ffc:	e3a02004 	mov	r2, #4	; 0x4
  5f9000:	e3a03000 	mov	r3, #0	; 0x0
  5f9004:	e1a0e00f 	mov	lr, pc
  5f9008:	e59cf014 	ldr	pc, [ip, #20]
  5f900c:	e1a00005 	mov	r0, r5
  5f9010:	ebfd3bec 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9014:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f9018:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
