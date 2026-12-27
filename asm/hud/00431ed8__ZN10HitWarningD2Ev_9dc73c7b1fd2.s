/* _ZN10HitWarningD2Ev
 * HitWarning::~HitWarning()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24892
 * Address: 0x00431ed8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24892
 * Status: analysis listing
 */

00431ed8 <_ZN10HitWarningD2Ev>:
  431ed8:	e59f2030 	ldr	r2, [pc, #48]	; 431f10 <_ZN10HitWarningD2Ev+0x38>
  431edc:	e59f3030 	ldr	r3, [pc, #48]	; 431f14 <_ZN10HitWarningD2Ev+0x3c>
  431ee0:	e08f2002 	add	r2, pc, r2
  431ee4:	e92d4010 	push	{r4, lr}
  431ee8:	e7923003 	ldr	r3, [r2, r3]
  431eec:	e1a04000 	mov	r4, r0
  431ef0:	e2832080 	add	r2, r3, #128	; 0x80
  431ef4:	e580200c 	str	r2, [r0, #12]
  431ef8:	e2832008 	add	r2, r3, #8	; 0x8
  431efc:	e2833060 	add	r3, r3, #96	; 0x60
  431f00:	e880000c 	stm	r0, {r2, r3}
  431f04:	eb000148 	bl	43242c <_ZN10HudElementD2Ev>
  431f08:	e1a00004 	mov	r0, r4
  431f0c:	e8bd8010 	pop	{r4, pc}
  431f10:	00a535c4 	.word	0x00a535c4
  431f14:	00002f7c 	.word	0x00002f7c
