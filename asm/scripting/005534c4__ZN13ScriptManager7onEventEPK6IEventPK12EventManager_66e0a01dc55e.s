/* _ZN13ScriptManager7onEventEPK6IEventPK12EventManager
 * ScriptManager::onEvent(IEvent const*, EventManager const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19037
 * Address: 0x005534c4  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 19037
 * Status: analysis listing
 */

005534c4 <_ZN13ScriptManager7onEventEPK6IEventPK12EventManager>:
  5534c4:	e92d4070 	push	{r4, r5, r6, lr}
  5534c8:	e5913000 	ldr	r3, [r1]
  5534cc:	e1a05000 	mov	r5, r0
  5534d0:	e1a00001 	mov	r0, r1
  5534d4:	e1a04001 	mov	r4, r1
  5534d8:	e1a0e00f 	mov	lr, pc
  5534dc:	e593f008 	ldr	pc, [r3, #8]
  5534e0:	e350000d 	cmp	r0, #13	; 0xd
  5534e4:	18bd8070 	popne	{r4, r5, r6, pc}
  5534e8:	e594300c 	ldr	r3, [r4, #12]
  5534ec:	e3530025 	cmp	r3, #37	; 0x25
  5534f0:	18bd8070 	popne	{r4, r5, r6, pc}
  5534f4:	e5943008 	ldr	r3, [r4, #8]
  5534f8:	e3530002 	cmp	r3, #2	; 0x2
  5534fc:	18bd8070 	popne	{r4, r5, r6, pc}
  553500:	e1a00005 	mov	r0, r5
  553504:	eb0006e8 	bl	5550ac <_ZN13ScriptManager12skipCutsceneEv>
  553508:	e3a03000 	mov	r3, #0	; 0x0
  55350c:	e5c53018 	strb	r3, [r5, #24]
  553510:	e8bd8070 	pop	{r4, r5, r6, pc}
