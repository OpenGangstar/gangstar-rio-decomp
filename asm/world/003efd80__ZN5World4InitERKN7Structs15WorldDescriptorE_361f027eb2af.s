/* _ZN5World4InitERKN7Structs15WorldDescriptorE
 * World::Init(Structs::WorldDescriptor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35484
 * Address: 0x003efd80  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 35484
 * Status: analysis listing
 */

003efd80 <_ZN5World4InitERKN7Structs15WorldDescriptorE>:
  3efd80:	e92d4070 	push	{r4, r5, r6, lr}
  3efd84:	e1a05001 	mov	r5, r1
  3efd88:	e3a02000 	mov	r2, #0	; 0x0
  3efd8c:	e1a04000 	mov	r4, r0
  3efd90:	eb000002 	bl	3efda0 <_ZN5World17AddFromDescriptorERKN7Structs15WorldDescriptorEb>
  3efd94:	e5953000 	ldr	r3, [r5]
  3efd98:	e5843010 	str	r3, [r4, #16]
  3efd9c:	e8bd8070 	pop	{r4, r5, r6, pc}
