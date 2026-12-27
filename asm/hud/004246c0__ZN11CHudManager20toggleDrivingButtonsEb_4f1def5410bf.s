/* _ZN11CHudManager20toggleDrivingButtonsEb
 * CHudManager::toggleDrivingButtons(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30825
 * Address: 0x004246c0  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 30825
 * Status: analysis listing
 */

004246c0 <_ZN11CHudManager20toggleDrivingButtonsEb>:
  4246c0:	e92d4070 	push	{r4, r5, r6, lr}
  4246c4:	e5903004 	ldr	r3, [r0, #4]
  4246c8:	e1a04000 	mov	r4, r0
  4246cc:	e1a05001 	mov	r5, r1
  4246d0:	e1a00003 	mov	r0, r3
  4246d4:	e5933000 	ldr	r3, [r3]
  4246d8:	e1a0e00f 	mov	lr, pc
  4246dc:	e593f010 	ldr	pc, [r3, #16]
  4246e0:	e3500000 	cmp	r0, #0	; 0x0
  4246e4:	1a00000a 	bne	424714 <_ZN11CHudManager20toggleDrivingButtonsEb+0x54>
  4246e8:	e5943004 	ldr	r3, [r4, #4]
  4246ec:	e1a00003 	mov	r0, r3
  4246f0:	e5933000 	ldr	r3, [r3]
  4246f4:	e1a0e00f 	mov	lr, pc
  4246f8:	e593f014 	ldr	pc, [r3, #20]
  4246fc:	e3500000 	cmp	r0, #0	; 0x0
  424700:	08bd8070 	popeq	{r4, r5, r6, pc}
  424704:	e5940010 	ldr	r0, [r4, #16]
  424708:	e1a01005 	mov	r1, r5
  42470c:	e8bd4070 	pop	{r4, r5, r6, lr}
  424710:	eaff3e2f 	b	3f3fd4 <_ZN10CFlyingHud20toggleDrivingButtonsEb>
  424714:	e594000c 	ldr	r0, [r4, #12]
  424718:	e1a01005 	mov	r1, r5
  42471c:	e8bd4070 	pop	{r4, r5, r6, lr}
  424720:	eaff397f 	b	3f2d24 <_ZN11CDrivingHud20toggleDrivingButtonsEb>
