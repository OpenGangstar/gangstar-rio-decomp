/* _ZN8CargoCar10NewAndLoadERKN7Structs8CargoCarEb
 * CargoCar::NewAndLoad(Structs::CargoCar const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9581
 * Address: 0x004fd23c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CargoCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9581
 * Status: analysis listing
 */

004fd23c <_ZN8CargoCar10NewAndLoadERKN7Structs8CargoCarEb>:
  4fd23c:	e92d4070 	push	{r4, r5, r6, lr}
  4fd240:	e1a05000 	mov	r5, r0
  4fd244:	e1a00001 	mov	r0, r1
  4fd248:	ebffffce 	bl	4fd188 <_ZN8CargoCar3NewEb>
  4fd24c:	e1a01005 	mov	r1, r5
  4fd250:	e1a04000 	mov	r4, r0
  4fd254:	eb000023 	bl	4fd2e8 <_ZN8CargoCar4LoadERKN7Structs8CargoCarE>
  4fd258:	e1a00004 	mov	r0, r4
  4fd25c:	e5943000 	ldr	r3, [r4]
  4fd260:	e1a0e00f 	mov	lr, pc
  4fd264:	e593f03c 	ldr	pc, [r3, #60]
  4fd268:	e1a00004 	mov	r0, r4
  4fd26c:	e8bd8070 	pop	{r4, r5, r6, pc}
