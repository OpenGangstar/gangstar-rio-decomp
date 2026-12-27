/* _ZN9HudScreenD1Ev
 * HudScreen::~HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4453
 * Address: 0x00437ab0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4453
 * Status: analysis listing
 */

00437ab0 <_ZN9HudScreenD1Ev>:
  437ab0:	e59f2030 	ldr	r2, [pc, #48]	; 437ae8 <_ZN9HudScreenD1Ev+0x38>
  437ab4:	e59f3030 	ldr	r3, [pc, #48]	; 437aec <_ZN9HudScreenD1Ev+0x3c>
  437ab8:	e08f2002 	add	r2, pc, r2
  437abc:	e92d4010 	push	{r4, lr}
  437ac0:	e7923003 	ldr	r3, [r2, r3]
  437ac4:	e1a04000 	mov	r4, r0
  437ac8:	e2832080 	add	r2, r3, #128	; 0x80
  437acc:	e580200c 	str	r2, [r0, #12]
  437ad0:	e2832008 	add	r2, r3, #8	; 0x8
  437ad4:	e2833060 	add	r3, r3, #96	; 0x60
  437ad8:	e880000c 	stm	r0, {r2, r3}
  437adc:	ebffea52 	bl	43242c <_ZN10HudElementD2Ev>
  437ae0:	e1a00004 	mov	r0, r4
  437ae4:	e8bd8010 	pop	{r4, pc}
  437ae8:	00a4d9ec 	.word	0x00a4d9ec
  437aec:	00000b90 	.word	0x00000b90
