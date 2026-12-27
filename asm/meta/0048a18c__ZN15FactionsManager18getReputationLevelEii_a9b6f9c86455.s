/* _ZN15FactionsManager18getReputationLevelEii
 * FactionsManager::getReputationLevel(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32335
 * Address: 0x0048a18c  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32335
 * Status: analysis listing
 */

0048a18c <_ZN15FactionsManager18getReputationLevelEii>:
  48a18c:	e0611181 	rsb	r1, r1, r1, lsl #3
  48a190:	e308351f 	movw	r3, #34079	; 0x851f
  48a194:	e0812002 	add	r2, r1, r2
  48a198:	e59f1018 	ldr	r1, [pc, #24]	; 48a1b8 <_ZN15FactionsManager18getReputationLevelEii+0x2c>
  48a19c:	e34531eb 	movt	r3, #20971	; 0x51eb
  48a1a0:	e79f0001 	ldr	r0, [pc, r1]
  48a1a4:	e7902102 	ldr	r2, [r0, r2, lsl #2]
  48a1a8:	e0c31293 	smull	r1, r3, r3, r2
  48a1ac:	e1a02fc2 	asr	r2, r2, #31
  48a1b0:	e06202c3 	rsb	r0, r2, r3, asr #5
  48a1b4:	e12fff1e 	bx	lr
  48a1b8:	009fc72c 	.word	0x009fc72c
