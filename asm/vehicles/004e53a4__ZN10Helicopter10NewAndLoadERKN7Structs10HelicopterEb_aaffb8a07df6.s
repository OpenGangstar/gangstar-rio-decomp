/* _ZN10Helicopter10NewAndLoadERKN7Structs10HelicopterEb
 * Helicopter::NewAndLoad(Structs::Helicopter const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13876
 * Address: 0x004e53a4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 13876
 * Status: analysis listing
 */

004e53a4 <_ZN10Helicopter10NewAndLoadERKN7Structs10HelicopterEb>:
  4e53a4:	e92d4070 	push	{r4, r5, r6, lr}
  4e53a8:	e1a05000 	mov	r5, r0
  4e53ac:	e1a00001 	mov	r0, r1
  4e53b0:	ebffffa5 	bl	4e524c <_ZN10Helicopter3NewEb>
  4e53b4:	e1a01005 	mov	r1, r5
  4e53b8:	e1a04000 	mov	r4, r0
  4e53bc:	e5903000 	ldr	r3, [r0]
  4e53c0:	e1a0e00f 	mov	lr, pc
  4e53c4:	e593f1d0 	ldr	pc, [r3, #464]
  4e53c8:	e1a00004 	mov	r0, r4
  4e53cc:	e5943000 	ldr	r3, [r4]
  4e53d0:	e1a0e00f 	mov	lr, pc
  4e53d4:	e593f03c 	ldr	pc, [r3, #60]
  4e53d8:	e1a00004 	mov	r0, r4
  4e53dc:	e8bd8070 	pop	{r4, r5, r6, pc}
