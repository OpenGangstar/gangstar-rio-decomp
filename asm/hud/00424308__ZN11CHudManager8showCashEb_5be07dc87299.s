/* _ZN11CHudManager8showCashEb
 * CHudManager::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10468
 * Address: 0x00424308  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 10468
 * Status: analysis listing
 */

00424308 <_ZN11CHudManager8showCashEb>:
  424308:	e92d4070 	push	{r4, r5, r6, lr}
  42430c:	e5903004 	ldr	r3, [r0, #4]
  424310:	e1a04000 	mov	r4, r0
  424314:	e1a05001 	mov	r5, r1
  424318:	e1a00003 	mov	r0, r3
  42431c:	e5933000 	ldr	r3, [r3]
  424320:	e1a0e00f 	mov	lr, pc
  424324:	e593f00c 	ldr	pc, [r3, #12]
  424328:	e3500000 	cmp	r0, #0	; 0x0
  42432c:	1a000005 	bne	424348 <_ZN11CHudManager8showCashEb+0x40>
  424330:	e5940004 	ldr	r0, [r4, #4]
  424334:	e3500000 	cmp	r0, #0	; 0x0
  424338:	08bd8070 	popeq	{r4, r5, r6, pc}
  42433c:	e1a01005 	mov	r1, r5
  424340:	e8bd4070 	pop	{r4, r5, r6, lr}
  424344:	eaff39ba 	b	3f2a34 <_ZN11CDrivingHud8showCashEb>
  424348:	e5940004 	ldr	r0, [r4, #4]
  42434c:	e1a01005 	mov	r1, r5
  424350:	e8bd4070 	pop	{r4, r5, r6, lr}
  424354:	ea000989 	b	426980 <_ZN11CWalkingHud8showCashEb>
