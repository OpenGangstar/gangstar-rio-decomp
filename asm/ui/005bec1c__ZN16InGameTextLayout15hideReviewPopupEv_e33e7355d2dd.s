/* _ZN16InGameTextLayout15hideReviewPopupEv
 * InGameTextLayout::hideReviewPopup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17733
 * Address: 0x005bec1c  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17733
 * Status: analysis listing
 */

005bec1c <_ZN16InGameTextLayout15hideReviewPopupEv>:
  5bec1c:	e59f306c 	ldr	r3, [pc, #108]	; 5bec90 <_ZN16InGameTextLayout15hideReviewPopupEv+0x74>
  5bec20:	e92d4030 	push	{r4, r5, lr}
  5bec24:	e79f5003 	ldr	r5, [pc, r3]
  5bec28:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5bec2c:	e5953000 	ldr	r3, [r5]
  5bec30:	e1a0400d 	mov	r4, sp
  5bec34:	e58d3024 	str	r3, [sp, #36]
  5bec38:	e5901004 	ldr	r1, [r0, #4]
  5bec3c:	e1a0000d 	mov	r0, sp
  5bec40:	eb117df0 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bec44:	e59f1048 	ldr	r1, [pc, #72]	; 5bec94 <_ZN16InGameTextLayout15hideReviewPopupEv+0x78>
  5bec48:	e3a02000 	mov	r2, #0	; 0x0
  5bec4c:	e1a0000d 	mov	r0, sp
  5bec50:	e1a03002 	mov	r3, r2
  5bec54:	e08f1001 	add	r1, pc, r1
  5bec58:	eb0f6fb3 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bec5c:	e1a0000d 	mov	r0, sp
  5bec60:	eb0f6b60 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bec64:	e59d2024 	ldr	r2, [sp, #36]
  5bec68:	e5953000 	ldr	r3, [r5]
  5bec6c:	e1520003 	cmp	r2, r3
  5bec70:	e59f3020 	ldr	r3, [pc, #32]	; 5bec98 <_ZN16InGameTextLayout15hideReviewPopupEv+0x7c>
  5bec74:	e3a02000 	mov	r2, #0	; 0x0
  5bec78:	e79f3003 	ldr	r3, [pc, r3]
  5bec7c:	e5832000 	str	r2, [r3]
  5bec80:	1a000001 	bne	5bec8c <_ZN16InGameTextLayout15hideReviewPopupEv+0x70>
  5bec84:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5bec88:	e8bd8030 	pop	{r4, r5, pc}
  5bec8c:	ebf6c766 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bec90:	008ca8b8 	.word	0x008ca8b8
  5bec94:	00792de0 	.word	0x00792de0
  5bec98:	008c96ec 	.word	0x008c96ec
