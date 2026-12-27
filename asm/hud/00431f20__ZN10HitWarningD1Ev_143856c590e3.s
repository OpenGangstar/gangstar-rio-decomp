/* _ZN10HitWarningD1Ev
 * HitWarning::~HitWarning()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 166
 * Address: 0x00431f20  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 166
 * Status: analysis listing
 */

00431f20 <_ZN10HitWarningD1Ev>:
  431f20:	e59f2030 	ldr	r2, [pc, #48]	; 431f58 <_ZN10HitWarningD1Ev+0x38>
  431f24:	e59f3030 	ldr	r3, [pc, #48]	; 431f5c <_ZN10HitWarningD1Ev+0x3c>
  431f28:	e08f2002 	add	r2, pc, r2
  431f2c:	e92d4010 	push	{r4, lr}
  431f30:	e7923003 	ldr	r3, [r2, r3]
  431f34:	e1a04000 	mov	r4, r0
  431f38:	e2832080 	add	r2, r3, #128	; 0x80
  431f3c:	e580200c 	str	r2, [r0, #12]
  431f40:	e2832008 	add	r2, r3, #8	; 0x8
  431f44:	e2833060 	add	r3, r3, #96	; 0x60
  431f48:	e880000c 	stm	r0, {r2, r3}
  431f4c:	eb000136 	bl	43242c <_ZN10HudElementD2Ev>
  431f50:	e1a00004 	mov	r0, r4
  431f54:	e8bd8010 	pop	{r4, pc}
  431f58:	00a5357c 	.word	0x00a5357c
  431f5c:	00002f7c 	.word	0x00002f7c
