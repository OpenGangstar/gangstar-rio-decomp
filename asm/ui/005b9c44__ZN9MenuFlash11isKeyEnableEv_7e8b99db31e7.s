/* _ZN9MenuFlash11isKeyEnableEv
 * MenuFlash::isKeyEnable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26749
 * Address: 0x005b9c44  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26749
 * Status: analysis listing
 */

005b9c44 <_ZN9MenuFlash11isKeyEnableEv>:
  5b9c44:	e92d4010 	push	{r4, lr}
  5b9c48:	ebf6edbb 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5b9c4c:	e59f301c 	ldr	r3, [pc, #28]	; 5b9c70 <_ZN9MenuFlash11isKeyEnableEv+0x2c>
  5b9c50:	e79f3003 	ldr	r3, [pc, r3]
  5b9c54:	e5d30000 	ldrb	r0, [r3]
  5b9c58:	e3500000 	cmp	r0, #0	; 0x0
  5b9c5c:	08bd8010 	popeq	{r4, pc}
  5b9c60:	e59f300c 	ldr	r3, [pc, #12]	; 5b9c74 <_ZN9MenuFlash11isKeyEnableEv+0x30>
  5b9c64:	e79f3003 	ldr	r3, [pc, r3]
  5b9c68:	e5d30000 	ldrb	r0, [r3]
  5b9c6c:	e8bd8010 	pop	{r4, pc}
  5b9c70:	008cc214 	.word	0x008cc214
  5b9c74:	008cf468 	.word	0x008cf468
