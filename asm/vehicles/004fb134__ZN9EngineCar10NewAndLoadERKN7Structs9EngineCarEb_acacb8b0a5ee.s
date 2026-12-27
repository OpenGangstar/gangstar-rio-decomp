/* _ZN9EngineCar10NewAndLoadERKN7Structs9EngineCarEb
 * EngineCar::NewAndLoad(Structs::EngineCar const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4845
 * Address: 0x004fb134  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4845
 * Status: analysis listing
 */

004fb134 <_ZN9EngineCar10NewAndLoadERKN7Structs9EngineCarEb>:
  4fb134:	e92d4070 	push	{r4, r5, r6, lr}
  4fb138:	e1a05000 	mov	r5, r0
  4fb13c:	e1a00001 	mov	r0, r1
  4fb140:	ebffffce 	bl	4fb080 <_ZN9EngineCar3NewEb>
  4fb144:	e1a01005 	mov	r1, r5
  4fb148:	e1a04000 	mov	r4, r0
  4fb14c:	eb00004d 	bl	4fb288 <_ZN9EngineCar4LoadERKN7Structs9EngineCarE>
  4fb150:	e1a00004 	mov	r0, r4
  4fb154:	e5943000 	ldr	r3, [r4]
  4fb158:	e1a0e00f 	mov	lr, pc
  4fb15c:	e593f03c 	ldr	pc, [r3, #60]
  4fb160:	e1a00004 	mov	r0, r4
  4fb164:	e8bd8070 	pop	{r4, r5, r6, pc}
