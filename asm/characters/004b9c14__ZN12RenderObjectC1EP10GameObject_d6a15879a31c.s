/* _ZN12RenderObjectC1EP10GameObject
 * RenderObject::RenderObject(GameObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29513
 * Address: 0x004b9c14  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29513
 * Status: analysis listing
 */

004b9c14 <_ZN12RenderObjectC1EP10GameObject>:
  4b9c14:	e59f304c 	ldr	r3, [pc, #76]	; 4b9c68 <_ZN12RenderObjectC1EP10GameObject+0x54>
  4b9c18:	e307cabc 	movw	ip, #31420	; 0x7abc
  4b9c1c:	e5801004 	str	r1, [r0, #4]
  4b9c20:	e340c001 	movt	ip, #1	; 0x1
  4b9c24:	e59f1040 	ldr	r1, [pc, #64]	; 4b9c6c <_ZN12RenderObjectC1EP10GameObject+0x58>
  4b9c28:	e08f3003 	add	r3, pc, r3
  4b9c2c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  4b9c30:	e59f4038 	ldr	r4, [pc, #56]	; 4b9c70 <_ZN12RenderObjectC1EP10GameObject+0x5c>
  4b9c34:	e7931001 	ldr	r1, [r3, r1]
  4b9c38:	e7934004 	ldr	r4, [r3, r4]
  4b9c3c:	e2844008 	add	r4, r4, #8	; 0x8
  4b9c40:	e5804000 	str	r4, [r0]
  4b9c44:	e5913000 	ldr	r3, [r1]
  4b9c48:	e793100c 	ldr	r1, [r3, ip]
  4b9c4c:	e5911018 	ldr	r1, [r1, #24]
  4b9c50:	e5801008 	str	r1, [r0, #8]
  4b9c54:	e793300c 	ldr	r3, [r3, ip]
  4b9c58:	e5933008 	ldr	r3, [r3, #8]
  4b9c5c:	e580300c 	str	r3, [r0, #12]
  4b9c60:	e8bd0010 	pop	{r4}
  4b9c64:	e12fff1e 	bx	lr
  4b9c68:	009cb87c 	.word	0x009cb87c
  4b9c6c:	000047e0 	.word	0x000047e0
  4b9c70:	00003488 	.word	0x00003488
