/* _ZN11CWalkingHud7nearCarEv
 * CWalkingHud::nearCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2732
 * Address: 0x004263ec  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2732
 * Status: analysis listing
 */

004263ec <_ZN11CWalkingHud7nearCarEv>:
  4263ec:	e92d40d0 	push	{r4, r6, r7, lr}
  4263f0:	e5903000 	ldr	r3, [r0]
  4263f4:	e1a04000 	mov	r4, r0
  4263f8:	e1a0e00f 	mov	lr, pc
  4263fc:	e593f008 	ldr	pc, [r3, #8]
  426400:	e3500000 	cmp	r0, #0	; 0x0
  426404:	0a000005 	beq	426420 <_ZN11CWalkingHud7nearCarEv+0x34>
  426408:	e5943010 	ldr	r3, [r4, #16]
  42640c:	e5933058 	ldr	r3, [r3, #88]
  426410:	e1a00003 	mov	r0, r3
  426414:	e5933000 	ldr	r3, [r3]
  426418:	e1a0e00f 	mov	lr, pc
  42641c:	e593f014 	ldr	pc, [r3, #20]
  426420:	e1c460d8 	ldrd	r6, [r4, #8]
  426424:	e3a00020 	mov	r0, #32	; 0x20
  426428:	e3a01000 	mov	r1, #0	; 0x0
  42642c:	e1862000 	orr	r2, r6, r0
  426430:	e1873001 	orr	r3, r7, r1
  426434:	e1c420f8 	strd	r2, [r4, #8]
  426438:	e8bd80d0 	pop	{r4, r6, r7, pc}
