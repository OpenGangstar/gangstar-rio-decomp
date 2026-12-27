/* _ZN16InGameTextLayout15showReviewPopupEv
 * InGameTextLayout::showReviewPopup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19253
 * Address: 0x005beb9c  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19253
 * Status: analysis listing
 */

005beb9c <_ZN16InGameTextLayout15showReviewPopupEv>:
  5beb9c:	e59f306c 	ldr	r3, [pc, #108]	; 5bec10 <_ZN16InGameTextLayout15showReviewPopupEv+0x74>
  5beba0:	e92d4030 	push	{r4, r5, lr}
  5beba4:	e79f5003 	ldr	r5, [pc, r3]
  5beba8:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5bebac:	e5953000 	ldr	r3, [r5]
  5bebb0:	e1a0400d 	mov	r4, sp
  5bebb4:	e58d3024 	str	r3, [sp, #36]
  5bebb8:	e5901004 	ldr	r1, [r0, #4]
  5bebbc:	e1a0000d 	mov	r0, sp
  5bebc0:	eb117e10 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bebc4:	e59f1048 	ldr	r1, [pc, #72]	; 5bec14 <_ZN16InGameTextLayout15showReviewPopupEv+0x78>
  5bebc8:	e3a02000 	mov	r2, #0	; 0x0
  5bebcc:	e1a0000d 	mov	r0, sp
  5bebd0:	e1a03002 	mov	r3, r2
  5bebd4:	e08f1001 	add	r1, pc, r1
  5bebd8:	eb0f6fd3 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bebdc:	e1a0000d 	mov	r0, sp
  5bebe0:	eb0f6b80 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bebe4:	e59d2024 	ldr	r2, [sp, #36]
  5bebe8:	e5953000 	ldr	r3, [r5]
  5bebec:	e1520003 	cmp	r2, r3
  5bebf0:	e59f3020 	ldr	r3, [pc, #32]	; 5bec18 <_ZN16InGameTextLayout15showReviewPopupEv+0x7c>
  5bebf4:	e3a02001 	mov	r2, #1	; 0x1
  5bebf8:	e79f3003 	ldr	r3, [pc, r3]
  5bebfc:	e5832000 	str	r2, [r3]
  5bec00:	1a000001 	bne	5bec0c <_ZN16InGameTextLayout15showReviewPopupEv+0x70>
  5bec04:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5bec08:	e8bd8030 	pop	{r4, r5, pc}
  5bec0c:	ebf6c786 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bec10:	008ca938 	.word	0x008ca938
  5bec14:	00792e4c 	.word	0x00792e4c
  5bec18:	008c976c 	.word	0x008c976c
