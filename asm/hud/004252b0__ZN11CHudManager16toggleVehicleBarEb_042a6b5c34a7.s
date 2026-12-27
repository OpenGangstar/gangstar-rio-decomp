/* _ZN11CHudManager16toggleVehicleBarEb
 * CHudManager::toggleVehicleBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1176
 * Address: 0x004252b0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 1176
 * Status: analysis listing
 */

004252b0 <_ZN11CHudManager16toggleVehicleBarEb>:
  4252b0:	e3510000 	cmp	r1, #0	; 0x0
  4252b4:	e92d4010 	push	{r4, lr}
  4252b8:	1a000005 	bne	4252d4 <_ZN11CHudManager16toggleVehicleBarEb+0x24>
  4252bc:	e59030d8 	ldr	r3, [r0, #216]
  4252c0:	e1a00003 	mov	r0, r3
  4252c4:	e5933000 	ldr	r3, [r3]
  4252c8:	e1a0e00f 	mov	lr, pc
  4252cc:	e593f010 	ldr	pc, [r3, #16]
  4252d0:	e8bd8010 	pop	{r4, pc}
  4252d4:	e59030d8 	ldr	r3, [r0, #216]
  4252d8:	e1a00003 	mov	r0, r3
  4252dc:	e5933000 	ldr	r3, [r3]
  4252e0:	e1a0e00f 	mov	lr, pc
  4252e4:	e593f014 	ldr	pc, [r3, #20]
  4252e8:	e8bd8010 	pop	{r4, pc}
