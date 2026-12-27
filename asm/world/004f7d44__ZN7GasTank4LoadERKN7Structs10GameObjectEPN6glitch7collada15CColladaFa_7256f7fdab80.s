/* _ZN7GasTank4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE
 * GasTank::Load(Structs::GameObject const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22076
 * Address: 0x004f7d44  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22076
 * Status: analysis listing
 */

004f7d44 <_ZN7GasTank4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>:
  4f7d44:	e92d4070 	push	{r4, r5, r6, lr}
  4f7d48:	e1a05001 	mov	r5, r1
  4f7d4c:	e1a04000 	mov	r4, r0
  4f7d50:	ebfffb44 	bl	4f6a68 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>
  4f7d54:	e5953070 	ldr	r3, [r5, #112]
  4f7d58:	e584310c 	str	r3, [r4, #268]
  4f7d5c:	e5953074 	ldr	r3, [r5, #116]
  4f7d60:	e5843108 	str	r3, [r4, #264]
  4f7d64:	e8bd8070 	pop	{r4, r5, r6, pc}
