/* _ZN12RenderObjectC2EP10GameObject
 * RenderObject::RenderObject(GameObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34403
 * Address: 0x004b9bb4  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34403
 * Status: analysis listing
 */

004b9bb4 <_ZN12RenderObjectC2EP10GameObject>:
  4b9bb4:	e59f304c 	ldr	r3, [pc, #76]	; 4b9c08 <_ZN12RenderObjectC2EP10GameObject+0x54>
  4b9bb8:	e307cabc 	movw	ip, #31420	; 0x7abc
  4b9bbc:	e5801004 	str	r1, [r0, #4]
  4b9bc0:	e340c001 	movt	ip, #1	; 0x1
  4b9bc4:	e59f1040 	ldr	r1, [pc, #64]	; 4b9c0c <_ZN12RenderObjectC2EP10GameObject+0x58>
  4b9bc8:	e08f3003 	add	r3, pc, r3
  4b9bcc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  4b9bd0:	e59f4038 	ldr	r4, [pc, #56]	; 4b9c10 <_ZN12RenderObjectC2EP10GameObject+0x5c>
  4b9bd4:	e7931001 	ldr	r1, [r3, r1]
  4b9bd8:	e7934004 	ldr	r4, [r3, r4]
  4b9bdc:	e2844008 	add	r4, r4, #8	; 0x8
  4b9be0:	e5804000 	str	r4, [r0]
  4b9be4:	e5913000 	ldr	r3, [r1]
  4b9be8:	e793100c 	ldr	r1, [r3, ip]
  4b9bec:	e5911018 	ldr	r1, [r1, #24]
  4b9bf0:	e5801008 	str	r1, [r0, #8]
  4b9bf4:	e793300c 	ldr	r3, [r3, ip]
  4b9bf8:	e5933008 	ldr	r3, [r3, #8]
  4b9bfc:	e580300c 	str	r3, [r0, #12]
  4b9c00:	e8bd0010 	pop	{r4}
  4b9c04:	e12fff1e 	bx	lr
  4b9c08:	009cb8dc 	.word	0x009cb8dc
  4b9c0c:	000047e0 	.word	0x000047e0
  4b9c10:	00003488 	.word	0x00003488
