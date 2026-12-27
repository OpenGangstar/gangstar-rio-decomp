/* _ZN9HudScreenD2Ev
 * HudScreen::~HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33983
 * Address: 0x00437a68  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33983
 * Status: analysis listing
 */

00437a68 <_ZN9HudScreenD2Ev>:
  437a68:	e59f2030 	ldr	r2, [pc, #48]	; 437aa0 <_ZN9HudScreenD2Ev+0x38>
  437a6c:	e59f3030 	ldr	r3, [pc, #48]	; 437aa4 <_ZN9HudScreenD2Ev+0x3c>
  437a70:	e08f2002 	add	r2, pc, r2
  437a74:	e92d4010 	push	{r4, lr}
  437a78:	e7923003 	ldr	r3, [r2, r3]
  437a7c:	e1a04000 	mov	r4, r0
  437a80:	e2832080 	add	r2, r3, #128	; 0x80
  437a84:	e580200c 	str	r2, [r0, #12]
  437a88:	e2832008 	add	r2, r3, #8	; 0x8
  437a8c:	e2833060 	add	r3, r3, #96	; 0x60
  437a90:	e880000c 	stm	r0, {r2, r3}
  437a94:	ebffea64 	bl	43242c <_ZN10HudElementD2Ev>
  437a98:	e1a00004 	mov	r0, r4
  437a9c:	e8bd8010 	pop	{r4, pc}
  437aa0:	00a4da34 	.word	0x00a4da34
  437aa4:	00000b90 	.word	0x00000b90
