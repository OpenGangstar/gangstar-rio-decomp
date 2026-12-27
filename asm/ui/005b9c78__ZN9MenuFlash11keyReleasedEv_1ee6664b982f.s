/* _ZN9MenuFlash11keyReleasedEv
 * MenuFlash::keyReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22409
 * Address: 0x005b9c78  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22409
 * Status: analysis listing
 */

005b9c78 <_ZN9MenuFlash11keyReleasedEv>:
  5b9c78:	e59f3050 	ldr	r3, [pc, #80]	; 5b9cd0 <_ZN9MenuFlash11keyReleasedEv+0x58>
  5b9c7c:	e3a02000 	mov	r2, #0	; 0x0
  5b9c80:	e92d4010 	push	{r4, lr}
  5b9c84:	e79f3003 	ldr	r3, [pc, r3]
  5b9c88:	e5934000 	ldr	r4, [r3]
  5b9c8c:	e5832000 	str	r2, [r3]
  5b9c90:	ebf6eda9 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5b9c94:	e59f3038 	ldr	r3, [pc, #56]	; 5b9cd4 <_ZN9MenuFlash11keyReleasedEv+0x5c>
  5b9c98:	e79f3003 	ldr	r3, [pc, r3]
  5b9c9c:	e5d33000 	ldrb	r3, [r3]
  5b9ca0:	e3530000 	cmp	r3, #0	; 0x0
  5b9ca4:	0a000006 	beq	5b9cc4 <_ZN9MenuFlash11keyReleasedEv+0x4c>
  5b9ca8:	e59f3028 	ldr	r3, [pc, #40]	; 5b9cd8 <_ZN9MenuFlash11keyReleasedEv+0x60>
  5b9cac:	e79f3003 	ldr	r3, [pc, r3]
  5b9cb0:	e5d33000 	ldrb	r3, [r3]
  5b9cb4:	e3530000 	cmp	r3, #0	; 0x0
  5b9cb8:	0a000001 	beq	5b9cc4 <_ZN9MenuFlash11keyReleasedEv+0x4c>
  5b9cbc:	e1a00004 	mov	r0, r4
  5b9cc0:	e8bd8010 	pop	{r4, pc}
  5b9cc4:	e3a04000 	mov	r4, #0	; 0x0
  5b9cc8:	e1a00004 	mov	r0, r4
  5b9ccc:	e8bd8010 	pop	{r4, pc}
  5b9cd0:	008cde1c 	.word	0x008cde1c
  5b9cd4:	008cc1cc 	.word	0x008cc1cc
  5b9cd8:	008cf420 	.word	0x008cf420
