/* _ZN7Mission17registerConditionEP17IMissionCondition
 * Mission::registerCondition(IMissionCondition*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12391
 * Address: 0x005cc448  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 12391
 * Status: analysis listing
 */

005cc448 <_ZN7Mission17registerConditionEP17IMissionCondition>:
  5cc448:	e59030a4 	ldr	r3, [r0, #164]
  5cc44c:	e3530007 	cmp	r3, #7	; 0x7
  5cc450:	d0802103 	addle	r2, r0, r3, lsl #2
  5cc454:	d2833001 	addle	r3, r3, #1	; 0x1
  5cc458:	d5821084 	strle	r1, [r2, #132]
  5cc45c:	d58030a4 	strle	r3, [r0, #164]
  5cc460:	e12fff1e 	bx	lr
