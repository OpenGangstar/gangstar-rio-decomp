/* _ZN15BehaviorManager14resolveScriptsEv
 * BehaviorManager::resolveScripts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18315
 * Address: 0x00450334  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 18315
 * Status: analysis listing
 */

00450334 <_ZN15BehaviorManager14resolveScriptsEv>:
  450334:	e92d4070 	push	{r4, r5, r6, lr}
  450338:	e5903000 	ldr	r3, [r0]
  45033c:	e1a05000 	mov	r5, r0
  450340:	e3530000 	cmp	r3, #0	; 0x0
  450344:	d8bd8070 	pople	{r4, r5, r6, pc}
  450348:	e3a04000 	mov	r4, #0	; 0x0
  45034c:	e5953004 	ldr	r3, [r5, #4]
  450350:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  450354:	e2844001 	add	r4, r4, #1	; 0x1
  450358:	ebfffc48 	bl	44f480 <_ZN8Behavior14resolveScriptsEv>
  45035c:	e5953000 	ldr	r3, [r5]
  450360:	e1530004 	cmp	r3, r4
  450364:	cafffff8 	bgt	45034c <_ZN15BehaviorManager14resolveScriptsEv+0x18>
  450368:	e8bd8070 	pop	{r4, r5, r6, pc}
