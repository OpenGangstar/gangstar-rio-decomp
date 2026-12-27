/* _ZN15FactionsManager9isNeutralEii
 * FactionsManager::isNeutral(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19310
 * Address: 0x0048a148  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19310
 * Status: analysis listing
 */

0048a148 <_ZN15FactionsManager9isNeutralEii>:
  48a148:	e59f3018 	ldr	r3, [pc, #24]	; 48a168 <_ZN15FactionsManager9isNeutralEii+0x20>
  48a14c:	e0611181 	rsb	r1, r1, r1, lsl #3
  48a150:	e0812002 	add	r2, r1, r2
  48a154:	e79f3003 	ldr	r3, [pc, r3]
  48a158:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  48a15c:	e2700001 	rsbs	r0, r0, #1	; 0x1
  48a160:	33a00000 	movcc	r0, #0	; 0x0
  48a164:	e12fff1e 	bx	lr
  48a168:	009fc778 	.word	0x009fc778
