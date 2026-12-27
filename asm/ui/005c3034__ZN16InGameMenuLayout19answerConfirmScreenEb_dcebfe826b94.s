/* _ZN16InGameMenuLayout19answerConfirmScreenEb
 * InGameMenuLayout::answerConfirmScreen(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11359
 * Address: 0x005c3034  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11359
 * Status: analysis listing
 */

005c3034 <_ZN16InGameMenuLayout19answerConfirmScreenEb>:
  5c3034:	e59f307c 	ldr	r3, [pc, #124]	; 5c30b8 <_ZN16InGameMenuLayout19answerConfirmScreenEb+0x84>
  5c3038:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5c303c:	e79f5003 	ldr	r5, [pc, r3]
  5c3040:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  5c3044:	e3a03000 	mov	r3, #0	; 0x0
  5c3048:	e28d4010 	add	r4, sp, #16	; 0x10
  5c304c:	e3a07001 	mov	r7, #1	; 0x1
  5c3050:	e5cd3005 	strb	r3, [sp, #5]
  5c3054:	e28d6004 	add	r6, sp, #4	; 0x4
  5c3058:	e5953000 	ldr	r3, [r5]
  5c305c:	e5cd1008 	strb	r1, [sp, #8]
  5c3060:	e5cd7004 	strb	r7, [sp, #4]
  5c3064:	e58d3034 	str	r3, [sp, #52]
  5c3068:	e5901004 	ldr	r1, [r0, #4]
  5c306c:	e1a00004 	mov	r0, r4
  5c3070:	eb116ce4 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c3074:	e59f1040 	ldr	r1, [pc, #64]	; 5c30bc <_ZN16InGameMenuLayout19answerConfirmScreenEb+0x88>
  5c3078:	e1a03007 	mov	r3, r7
  5c307c:	e1a02006 	mov	r2, r6
  5c3080:	e08f1001 	add	r1, pc, r1
  5c3084:	e1a00004 	mov	r0, r4
  5c3088:	eb0f5ea7 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c308c:	e1a00004 	mov	r0, r4
  5c3090:	eb0f5a54 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c3094:	e1a00006 	mov	r0, r6
  5c3098:	eb11560a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c309c:	e59d2034 	ldr	r2, [sp, #52]
  5c30a0:	e5953000 	ldr	r3, [r5]
  5c30a4:	e1520003 	cmp	r2, r3
  5c30a8:	1a000001 	bne	5c30b4 <_ZN16InGameMenuLayout19answerConfirmScreenEb+0x80>
  5c30ac:	e28dd03c 	add	sp, sp, #60	; 0x3c
  5c30b0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5c30b4:	ebf6b65c 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c30b8:	008c64a0 	.word	0x008c64a0
  5c30bc:	0078ec18 	.word	0x0078ec18
