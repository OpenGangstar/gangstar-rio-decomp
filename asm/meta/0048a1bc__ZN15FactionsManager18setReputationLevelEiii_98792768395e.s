/* _ZN15FactionsManager18setReputationLevelEiii
 * FactionsManager::setReputationLevel(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24944
 * Address: 0x0048a1bc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24944
 * Status: analysis listing
 */

0048a1bc <_ZN15FactionsManager18setReputationLevelEiii>:
  48a1bc:	e3a00064 	mov	r0, #100	; 0x64
  48a1c0:	e0611181 	rsb	r1, r1, r1, lsl #3
  48a1c4:	e0812002 	add	r2, r1, r2
  48a1c8:	e59f100c 	ldr	r1, [pc, #12]	; 48a1dc <_ZN15FactionsManager18setReputationLevelEiii+0x20>
  48a1cc:	e0030390 	mul	r3, r0, r3
  48a1d0:	e79f0001 	ldr	r0, [pc, r1]
  48a1d4:	e7803102 	str	r3, [r0, r2, lsl #2]
  48a1d8:	e12fff1e 	bx	lr
  48a1dc:	009fc6fc 	.word	0x009fc6fc
