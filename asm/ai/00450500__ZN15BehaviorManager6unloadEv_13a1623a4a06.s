/* _ZN15BehaviorManager6unloadEv
 * BehaviorManager::unload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33555
 * Address: 0x00450500  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 33555
 * Status: analysis listing
 */

00450500 <_ZN15BehaviorManager6unloadEv>:
  450500:	e92d4070 	push	{r4, r5, r6, lr}
  450504:	e5902000 	ldr	r2, [r0]
  450508:	e1a06000 	mov	r6, r0
  45050c:	e3520000 	cmp	r2, #0	; 0x0
  450510:	d5903004 	ldrle	r3, [r0, #4]
  450514:	da00000b 	ble	450548 <_ZN15BehaviorManager6unloadEv+0x48>
  450518:	e5903004 	ldr	r3, [r0, #4]
  45051c:	e3a04000 	mov	r4, #0	; 0x0
  450520:	e7935104 	ldr	r5, [r3, r4, lsl #2]
  450524:	e2844001 	add	r4, r4, #1	; 0x1
  450528:	e2550000 	subs	r0, r5, #0	; 0x0
  45052c:	0a000003 	beq	450540 <_ZN15BehaviorManager6unloadEv+0x40>
  450530:	ebfffb4e 	bl	44f270 <_ZN8BehaviorD1Ev>
  450534:	e1a00005 	mov	r0, r5
  450538:	ebfcf049 	bl	38c664 <_ZdlPv>
  45053c:	e896000c 	ldm	r6, {r2, r3}
  450540:	e1540002 	cmp	r4, r2
  450544:	bafffff5 	blt	450520 <_ZN15BehaviorManager6unloadEv+0x20>
  450548:	e3530000 	cmp	r3, #0	; 0x0
  45054c:	0a000001 	beq	450558 <_ZN15BehaviorManager6unloadEv+0x58>
  450550:	e1a00003 	mov	r0, r3
  450554:	ebfcf044 	bl	38c66c <_ZdaPv>
  450558:	e3a03000 	mov	r3, #0	; 0x0
  45055c:	e5863004 	str	r3, [r6, #4]
  450560:	e8bd8070 	pop	{r4, r5, r6, pc}
