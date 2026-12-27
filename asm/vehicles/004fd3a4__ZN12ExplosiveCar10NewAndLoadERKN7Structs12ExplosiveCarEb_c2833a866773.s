/* _ZN12ExplosiveCar10NewAndLoadERKN7Structs12ExplosiveCarEb
 * ExplosiveCar::NewAndLoad(Structs::ExplosiveCar const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13262
 * Address: 0x004fd3a4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13262
 * Status: analysis listing
 */

004fd3a4 <_ZN12ExplosiveCar10NewAndLoadERKN7Structs12ExplosiveCarEb>:
  4fd3a4:	e92d4070 	push	{r4, r5, r6, lr}
  4fd3a8:	e1a05000 	mov	r5, r0
  4fd3ac:	e1a00001 	mov	r0, r1
  4fd3b0:	ebffffce 	bl	4fd2f0 <_ZN12ExplosiveCar3NewEb>
  4fd3b4:	e1a01005 	mov	r1, r5
  4fd3b8:	e1a04000 	mov	r4, r0
  4fd3bc:	eb000065 	bl	4fd558 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE>
  4fd3c0:	e1a00004 	mov	r0, r4
  4fd3c4:	e5943000 	ldr	r3, [r4]
  4fd3c8:	e1a0e00f 	mov	lr, pc
  4fd3cc:	e593f03c 	ldr	pc, [r3, #60]
  4fd3d0:	e1a00004 	mov	r0, r4
  4fd3d4:	e8bd8070 	pop	{r4, r5, r6, pc}
