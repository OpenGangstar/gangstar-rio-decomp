/* _Z8GlfAllocj
 * GlfAlloc(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2746
 * Address: 0x0038c62c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlfAlloc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2746
 * Status: analysis listing
 */

0038c62c <_Z8GlfAllocj>:
  38c62c:	e59f100c 	ldr	r1, [pc, #12]	; 38c640 <_Z8GlfAllocj+0x14>
  38c630:	e3002669 	movw	r2, #1641	; 0x669
  38c634:	e3a03000 	mov	r3, #0	; 0x0
  38c638:	e08f1001 	add	r1, pc, r1
  38c63c:	eaffff1a 	b	38c2ac <_Z11CustomAllocjPKcii>
  38c640:	0099d7d8 	.word	0x0099d7d8
