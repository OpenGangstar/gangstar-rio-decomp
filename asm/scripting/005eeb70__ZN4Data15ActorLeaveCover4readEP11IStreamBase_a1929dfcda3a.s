/* _ZN4Data15ActorLeaveCover4readEP11IStreamBase
 * Data::ActorLeaveCover::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26470
 * Address: 0x005eeb70  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorLeaveCover
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26470
 * Status: analysis listing
 */

005eeb70 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase>:
  5eeb70:	e92d4030 	push	{r4, r5, lr}
  5eeb74:	e1a04001 	mov	r4, r1
  5eeb78:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5eeb7c:	e2801004 	add	r1, r0, #4	; 0x4
  5eeb80:	e3a03000 	mov	r3, #0	; 0x0
  5eeb84:	e1a05000 	mov	r5, r0
  5eeb88:	e594c000 	ldr	ip, [r4]
  5eeb8c:	e1a00004 	mov	r0, r4
  5eeb90:	e3a02004 	mov	r2, #4	; 0x4
  5eeb94:	e1a0e00f 	mov	lr, pc
  5eeb98:	e59cf014 	ldr	pc, [ip, #20]
  5eeb9c:	e3a03001 	mov	r3, #1	; 0x1
  5eeba0:	e3530000 	cmp	r3, #0	; 0x0
  5eeba4:	e58d3004 	str	r3, [sp, #4]
  5eeba8:	1a00000f 	bne	5eebec <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0x7c>
  5eebac:	e2853005 	add	r3, r5, #5	; 0x5
  5eebb0:	e2852006 	add	r2, r5, #6	; 0x6
  5eebb4:	e5d20001 	ldrb	r0, [r2, #1]
  5eebb8:	e1520003 	cmp	r2, r3
  5eebbc:	e5531001 	ldrb	r1, [r3, #-1]
  5eebc0:	e0201001 	eor	r1, r0, r1
  5eebc4:	e5431001 	strb	r1, [r3, #-1]
  5eebc8:	e5d20001 	ldrb	r0, [r2, #1]
  5eebcc:	e0211000 	eor	r1, r1, r0
  5eebd0:	e5c21001 	strb	r1, [r2, #1]
  5eebd4:	e5530001 	ldrb	r0, [r3, #-1]
  5eebd8:	e2422001 	sub	r2, r2, #1	; 0x1
  5eebdc:	e0211000 	eor	r1, r1, r0
  5eebe0:	e5431001 	strb	r1, [r3, #-1]
  5eebe4:	e2833001 	add	r3, r3, #1	; 0x1
  5eebe8:	8afffff1 	bhi	5eebb4 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0x44>
  5eebec:	e1a00004 	mov	r0, r4
  5eebf0:	e2851008 	add	r1, r5, #8	; 0x8
  5eebf4:	e594c000 	ldr	ip, [r4]
  5eebf8:	e3a02001 	mov	r2, #1	; 0x1
  5eebfc:	e3a03000 	mov	r3, #0	; 0x0
  5eec00:	e1a0e00f 	mov	lr, pc
  5eec04:	e59cf014 	ldr	pc, [ip, #20]
  5eec08:	e28dd00c 	add	sp, sp, #12	; 0xc
  5eec0c:	e8bd8030 	pop	{r4, r5, pc}
