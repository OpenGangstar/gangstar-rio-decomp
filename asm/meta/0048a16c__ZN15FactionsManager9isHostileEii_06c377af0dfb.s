/* _ZN15FactionsManager9isHostileEii
 * FactionsManager::isHostile(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10488
 * Address: 0x0048a16c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10488
 * Status: analysis listing
 */

0048a16c <_ZN15FactionsManager9isHostileEii>:
  48a16c:	e59f3014 	ldr	r3, [pc, #20]	; 48a188 <_ZN15FactionsManager9isHostileEii+0x1c>
  48a170:	e0611181 	rsb	r1, r1, r1, lsl #3
  48a174:	e0812002 	add	r2, r1, r2
  48a178:	e79f3003 	ldr	r3, [pc, r3]
  48a17c:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  48a180:	e1a00fa0 	lsr	r0, r0, #31
  48a184:	e12fff1e 	bx	lr
  48a188:	009fc754 	.word	0x009fc754
