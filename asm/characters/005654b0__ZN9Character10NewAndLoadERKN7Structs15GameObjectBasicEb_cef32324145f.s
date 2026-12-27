/* _ZN9Character10NewAndLoadERKN7Structs15GameObjectBasicEb
 * Character::NewAndLoad(Structs::GameObjectBasic const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33338
 * Address: 0x005654b0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33338
 * Status: analysis listing
 */

005654b0 <_ZN9Character10NewAndLoadERKN7Structs15GameObjectBasicEb>:
  5654b0:	e92d4070 	push	{r4, r5, r6, lr}
  5654b4:	e1a05000 	mov	r5, r0
  5654b8:	e1a00001 	mov	r0, r1
  5654bc:	ebffff97 	bl	565320 <_ZN9Character3NewEb>
  5654c0:	e1a01005 	mov	r1, r5
  5654c4:	e3a02000 	mov	r2, #0	; 0x0
  5654c8:	e1a04000 	mov	r4, r0
  5654cc:	e5903000 	ldr	r3, [r0]
  5654d0:	e1a0e00f 	mov	lr, pc
  5654d4:	e593f104 	ldr	pc, [r3, #260]
  5654d8:	e1a00004 	mov	r0, r4
  5654dc:	e5943000 	ldr	r3, [r4]
  5654e0:	e1a0e00f 	mov	lr, pc
  5654e4:	e593f03c 	ldr	pc, [r3, #60]
  5654e8:	e1a00004 	mov	r0, r4
  5654ec:	e8bd8070 	pop	{r4, r5, r6, pc}
