/* _ZN11CHudManager15toggleCarButtonEb
 * CHudManager::toggleCarButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17459
 * Address: 0x0042465c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 17459
 * Status: analysis listing
 */

0042465c <_ZN11CHudManager15toggleCarButtonEb>:
  42465c:	e92d4070 	push	{r4, r5, r6, lr}
  424660:	e5903004 	ldr	r3, [r0, #4]
  424664:	e1a04000 	mov	r4, r0
  424668:	e1a05001 	mov	r5, r1
  42466c:	e1a00003 	mov	r0, r3
  424670:	e5933000 	ldr	r3, [r3]
  424674:	e1a0e00f 	mov	lr, pc
  424678:	e593f010 	ldr	pc, [r3, #16]
  42467c:	e3500000 	cmp	r0, #0	; 0x0
  424680:	1a00000a 	bne	4246b0 <_ZN11CHudManager15toggleCarButtonEb+0x54>
  424684:	e5943004 	ldr	r3, [r4, #4]
  424688:	e1a00003 	mov	r0, r3
  42468c:	e5933000 	ldr	r3, [r3]
  424690:	e1a0e00f 	mov	lr, pc
  424694:	e593f014 	ldr	pc, [r3, #20]
  424698:	e3500000 	cmp	r0, #0	; 0x0
  42469c:	08bd8070 	popeq	{r4, r5, r6, pc}
  4246a0:	e5940010 	ldr	r0, [r4, #16]
  4246a4:	e1a01005 	mov	r1, r5
  4246a8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4246ac:	eaff3dfe 	b	3f3eac <_ZN10CFlyingHud15toggleCarButtonEb>
  4246b0:	e594000c 	ldr	r0, [r4, #12]
  4246b4:	e1a01005 	mov	r1, r5
  4246b8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4246bc:	eaff394e 	b	3f2bfc <_ZN11CDrivingHud15toggleCarButtonEb>
