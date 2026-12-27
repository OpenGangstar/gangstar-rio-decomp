/* _Z10SpawnATankb
 * SpawnATank(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28536
 * Address: 0x003bb0bc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnATank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28536
 * Status: analysis listing
 */

003bb0bc <_Z10SpawnATankb>:
  3bb0bc:	e59f3014 	ldr	r3, [pc, #20]	; 3bb0d8 <_Z10SpawnATankb+0x1c>
  3bb0c0:	e79f3003 	ldr	r3, [pc, r3]
  3bb0c4:	e5d33000 	ldrb	r3, [r3]
  3bb0c8:	e3530000 	cmp	r3, #0	; 0x0
  3bb0cc:	012fff1e 	bxeq	lr
  3bb0d0:	e30001eb 	movw	r0, #491	; 0x1eb
  3bb0d4:	ea04160a 	b	4c0904 <_ZN10SpawnPoint5spawnEi>
  3bb0d8:	00acdf84 	.word	0x00acdf84
