/* _ZN16AnimationManager14deleteInstanceEv
 * AnimationManager::deleteInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17343
 * Address: 0x005e5874  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17343
 * Status: analysis listing
 */

005e5874 <_ZN16AnimationManager14deleteInstanceEv>:
  5e5874:	e59f302c 	ldr	r3, [pc, #44]	; 5e58a8 <_ZN16AnimationManager14deleteInstanceEv+0x34>
  5e5878:	e92d4070 	push	{r4, r5, r6, lr}
  5e587c:	e79f5003 	ldr	r5, [pc, r3]
  5e5880:	e5954000 	ldr	r4, [r5]
  5e5884:	e3540000 	cmp	r4, #0	; 0x0
  5e5888:	08bd8070 	popeq	{r4, r5, r6, pc}
  5e588c:	e1a00004 	mov	r0, r4
  5e5890:	eb000032 	bl	5e5960 <_ZN16AnimationManagerD1Ev>
  5e5894:	e1a00004 	mov	r0, r4
  5e5898:	ebf69b71 	bl	38c664 <_ZdlPv>
  5e589c:	e3a03000 	mov	r3, #0	; 0x0
  5e58a0:	e5853000 	str	r3, [r5]
  5e58a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5e58a8:	008a4260 	.word	0x008a4260
