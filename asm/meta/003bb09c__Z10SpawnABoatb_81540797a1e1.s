/* _Z10SpawnABoatb
 * SpawnABoat(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19904
 * Address: 0x003bb09c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnABoat
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19904
 * Status: analysis listing
 */

003bb09c <_Z10SpawnABoatb>:
  3bb09c:	e59f3014 	ldr	r3, [pc, #20]	; 3bb0b8 <_Z10SpawnABoatb+0x1c>
  3bb0a0:	e79f3003 	ldr	r3, [pc, r3]
  3bb0a4:	e5d33000 	ldrb	r3, [r3]
  3bb0a8:	e3530000 	cmp	r3, #0	; 0x0
  3bb0ac:	012fff1e 	bxeq	lr
  3bb0b0:	e3a00036 	mov	r0, #54	; 0x36
  3bb0b4:	ea041612 	b	4c0904 <_ZN10SpawnPoint5spawnEi>
  3bb0b8:	00acdfa4 	.word	0x00acdfa4
