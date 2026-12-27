/* _ZN8Teleport10NewAndLoadERKN7Structs18CheckpointTeleportEb
 * Teleport::NewAndLoad(Structs::CheckpointTeleport const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25750
 * Address: 0x004c7588  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25750
 * Status: analysis listing
 */

004c7588 <_ZN8Teleport10NewAndLoadERKN7Structs18CheckpointTeleportEb>:
  4c7588:	e92d4070 	push	{r4, r5, r6, lr}
  4c758c:	e1a05000 	mov	r5, r0
  4c7590:	e1a00001 	mov	r0, r1
  4c7594:	ebffffb8 	bl	4c747c <_ZN8Teleport3NewEb>
  4c7598:	e1a01005 	mov	r1, r5
  4c759c:	e1a04000 	mov	r4, r0
  4c75a0:	eb00004a 	bl	4c76d0 <_ZN8Teleport4LoadERKN7Structs18CheckpointTeleportE>
  4c75a4:	e1a00004 	mov	r0, r4
  4c75a8:	e5943000 	ldr	r3, [r4]
  4c75ac:	e1a0e00f 	mov	lr, pc
  4c75b0:	e593f03c 	ldr	pc, [r3, #60]
  4c75b4:	e1a00004 	mov	r0, r4
  4c75b8:	e8bd8070 	pop	{r4, r5, r6, pc}
