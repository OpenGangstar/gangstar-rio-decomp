/* _ZN4Data17PlayerSetInInputs4readEP11IStreamBase
 * Data::PlayerSetInInputs::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22203
 * Address: 0x005f5f08  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerSetInInputs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22203
 * Status: analysis listing
 */

005f5f08 <_ZN4Data17PlayerSetInInputs4readEP11IStreamBase>:
  5f5f08:	e92d4030 	push	{r4, r5, lr}
  5f5f0c:	e1a04001 	mov	r4, r1
  5f5f10:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f5f14:	e2801004 	add	r1, r0, #4	; 0x4
  5f5f18:	e3a03000 	mov	r3, #0	; 0x0
  5f5f1c:	e1a05000 	mov	r5, r0
  5f5f20:	e594c000 	ldr	ip, [r4]
  5f5f24:	e1a00004 	mov	r0, r4
  5f5f28:	e3a02004 	mov	r2, #4	; 0x4
  5f5f2c:	e1a0e00f 	mov	lr, pc
  5f5f30:	e59cf014 	ldr	pc, [ip, #20]
  5f5f34:	e3a03001 	mov	r3, #1	; 0x1
  5f5f38:	e3530000 	cmp	r3, #0	; 0x0
  5f5f3c:	e58d3004 	str	r3, [sp, #4]
  5f5f40:	1a00000f 	bne	5f5f84 <_ZN4Data17PlayerSetInInputs4readEP11IStreamBase+0x7c>
  5f5f44:	e2853005 	add	r3, r5, #5	; 0x5
  5f5f48:	e2852006 	add	r2, r5, #6	; 0x6
  5f5f4c:	e5d20001 	ldrb	r0, [r2, #1]
  5f5f50:	e1520003 	cmp	r2, r3
  5f5f54:	e5531001 	ldrb	r1, [r3, #-1]
  5f5f58:	e0201001 	eor	r1, r0, r1
  5f5f5c:	e5431001 	strb	r1, [r3, #-1]
  5f5f60:	e5d20001 	ldrb	r0, [r2, #1]
  5f5f64:	e0211000 	eor	r1, r1, r0
  5f5f68:	e5c21001 	strb	r1, [r2, #1]
  5f5f6c:	e5530001 	ldrb	r0, [r3, #-1]
  5f5f70:	e2422001 	sub	r2, r2, #1	; 0x1
  5f5f74:	e0211000 	eor	r1, r1, r0
  5f5f78:	e5431001 	strb	r1, [r3, #-1]
  5f5f7c:	e2833001 	add	r3, r3, #1	; 0x1
  5f5f80:	8afffff1 	bhi	5f5f4c <_ZN4Data17PlayerSetInInputs4readEP11IStreamBase+0x44>
  5f5f84:	e1a00004 	mov	r0, r4
  5f5f88:	e2851008 	add	r1, r5, #8	; 0x8
  5f5f8c:	e594c000 	ldr	ip, [r4]
  5f5f90:	e3a02001 	mov	r2, #1	; 0x1
  5f5f94:	e3a03000 	mov	r3, #0	; 0x0
  5f5f98:	e1a0e00f 	mov	lr, pc
  5f5f9c:	e59cf014 	ldr	pc, [ip, #20]
  5f5fa0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5fa4:	e8bd8030 	pop	{r4, r5, pc}
