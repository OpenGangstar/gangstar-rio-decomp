/* _ZN8ThrowBarD2Ev
 * ThrowBar::~ThrowBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3886
 * Address: 0x0043bcdc  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3886
 * Status: analysis listing
 */

0043bcdc <_ZN8ThrowBarD2Ev>:
  43bcdc:	e59f2030 	ldr	r2, [pc, #48]	; 43bd14 <_ZN8ThrowBarD2Ev+0x38>
  43bce0:	e59f3030 	ldr	r3, [pc, #48]	; 43bd18 <_ZN8ThrowBarD2Ev+0x3c>
  43bce4:	e08f2002 	add	r2, pc, r2
  43bce8:	e92d4010 	push	{r4, lr}
  43bcec:	e7923003 	ldr	r3, [r2, r3]
  43bcf0:	e1a04000 	mov	r4, r0
  43bcf4:	e2832080 	add	r2, r3, #128	; 0x80
  43bcf8:	e580200c 	str	r2, [r0, #12]
  43bcfc:	e2832008 	add	r2, r3, #8	; 0x8
  43bd00:	e2833060 	add	r3, r3, #96	; 0x60
  43bd04:	e880000c 	stm	r0, {r2, r3}
  43bd08:	ebffb966 	bl	42a2a8 <_ZN5GaugeD2Ev>
  43bd0c:	e1a00004 	mov	r0, r4
  43bd10:	e8bd8010 	pop	{r4, pc}
  43bd14:	00a497c0 	.word	0x00a497c0
  43bd18:	00003584 	.word	0x00003584
