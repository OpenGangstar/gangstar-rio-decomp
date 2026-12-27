/* _Z8VoxAllocj
 * VoxAlloc(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1570
 * Address: 0x0038c5d0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VoxAlloc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1570
 * Status: analysis listing
 */

0038c5d0 <_Z8VoxAllocj>:
  38c5d0:	e59f100c 	ldr	r1, [pc, #12]	; 38c5e4 <_Z8VoxAllocj+0x14>
  38c5d4:	e3002613 	movw	r2, #1555	; 0x613
  38c5d8:	e3a03000 	mov	r3, #0	; 0x0
  38c5dc:	e08f1001 	add	r1, pc, r1
  38c5e0:	eaffff31 	b	38c2ac <_Z11CustomAllocjPKcii>
  38c5e4:	0099d834 	.word	0x0099d834
