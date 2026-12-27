/* _ZN13AbsorbtionBarD2Ev
 * AbsorbtionBar::~AbsorbtionBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11106
 * Address: 0x00427194  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:AbsorbtionBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11106
 * Status: analysis listing
 */

00427194 <_ZN13AbsorbtionBarD2Ev>:
  427194:	e59f2030 	ldr	r2, [pc, #48]	; 4271cc <_ZN13AbsorbtionBarD2Ev+0x38>
  427198:	e59f3030 	ldr	r3, [pc, #48]	; 4271d0 <_ZN13AbsorbtionBarD2Ev+0x3c>
  42719c:	e08f2002 	add	r2, pc, r2
  4271a0:	e92d4010 	push	{r4, lr}
  4271a4:	e7923003 	ldr	r3, [r2, r3]
  4271a8:	e1a04000 	mov	r4, r0
  4271ac:	e2832080 	add	r2, r3, #128	; 0x80
  4271b0:	e580200c 	str	r2, [r0, #12]
  4271b4:	e2832008 	add	r2, r3, #8	; 0x8
  4271b8:	e2833060 	add	r3, r3, #96	; 0x60
  4271bc:	e880000c 	stm	r0, {r2, r3}
  4271c0:	eb000c38 	bl	42a2a8 <_ZN5GaugeD2Ev>
  4271c4:	e1a00004 	mov	r0, r4
  4271c8:	e8bd8010 	pop	{r4, pc}
  4271cc:	00a5e308 	.word	0x00a5e308
  4271d0:	00003364 	.word	0x00003364
