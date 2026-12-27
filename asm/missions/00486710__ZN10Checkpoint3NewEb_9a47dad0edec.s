/* _ZN10Checkpoint3NewEb
 * Checkpoint::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24383
 * Address: 0x00486710  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24383
 * Status: analysis listing
 */

00486710 <_ZN10Checkpoint3NewEb>:
  486710:	e59f102c 	ldr	r1, [pc, #44]	; 486744 <_ZN10Checkpoint3NewEb+0x34>
  486714:	e3a020e3 	mov	r2, #227	; 0xe3
  486718:	e92d4070 	push	{r4, r5, r6, lr}
  48671c:	e3a03001 	mov	r3, #1	; 0x1
  486720:	e1a04000 	mov	r4, r0
  486724:	e08f1001 	add	r1, pc, r1
  486728:	e3a00098 	mov	r0, #152	; 0x98
  48672c:	ebfc16de 	bl	38c2ac <_Z11CustomAllocjPKcii>
  486730:	e1a01004 	mov	r1, r4
  486734:	e1a05000 	mov	r5, r0
  486738:	eb00005b 	bl	4868ac <_ZN10CheckpointC1Eb>
  48673c:	e1a00005 	mov	r0, r5
  486740:	e8bd8070 	pop	{r4, r5, r6, pc}
  486744:	008a7188 	.word	0x008a7188
