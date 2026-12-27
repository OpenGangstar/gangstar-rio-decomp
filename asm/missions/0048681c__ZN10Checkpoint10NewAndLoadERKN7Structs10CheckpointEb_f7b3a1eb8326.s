/* _ZN10Checkpoint10NewAndLoadERKN7Structs10CheckpointEb
 * Checkpoint::NewAndLoad(Structs::Checkpoint const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16059
 * Address: 0x0048681c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16059
 * Status: analysis listing
 */

0048681c <_ZN10Checkpoint10NewAndLoadERKN7Structs10CheckpointEb>:
  48681c:	e92d4070 	push	{r4, r5, r6, lr}
  486820:	e1a05000 	mov	r5, r0
  486824:	e1a00001 	mov	r0, r1
  486828:	ebffffb8 	bl	486710 <_ZN10Checkpoint3NewEb>
  48682c:	e1a01005 	mov	r1, r5
  486830:	e1a04000 	mov	r4, r0
  486834:	eb00005c 	bl	4869ac <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>
  486838:	e1a00004 	mov	r0, r4
  48683c:	e5943000 	ldr	r3, [r4]
  486840:	e1a0e00f 	mov	lr, pc
  486844:	e593f03c 	ldr	pc, [r3, #60]
  486848:	e1a00004 	mov	r0, r4
  48684c:	e8bd8070 	pop	{r4, r5, r6, pc}
