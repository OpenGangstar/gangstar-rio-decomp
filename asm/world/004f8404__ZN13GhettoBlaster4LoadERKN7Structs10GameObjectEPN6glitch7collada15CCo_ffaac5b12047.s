/* _ZN13GhettoBlaster4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE
 * GhettoBlaster::Load(Structs::GameObject const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3831
 * Address: 0x004f8404  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3831
 * Status: analysis listing
 */

004f8404 <_ZN13GhettoBlaster4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>:
  4f8404:	e92d4070 	push	{r4, r5, r6, lr}
  4f8408:	e1a05001 	mov	r5, r1
  4f840c:	e1a04000 	mov	r4, r0
  4f8410:	ebfff994 	bl	4f6a68 <_ZN10GameObject4LoadERKN7Structs10GameObjectEPN6glitch7collada15CColladaFactoryE>
  4f8414:	e59530bc 	ldr	r3, [r5, #188]
  4f8418:	e5942140 	ldr	r2, [r4, #320]
  4f841c:	e3530000 	cmp	r3, #0	; 0x0
  4f8420:	e5843150 	str	r3, [r4, #336]
  4f8424:	b3a03000 	movlt	r3, #0	; 0x0
  4f8428:	b5843150 	strlt	r3, [r4, #336]
  4f842c:	e1530002 	cmp	r3, r2
  4f8430:	a2422001 	subge	r2, r2, #1	; 0x1
  4f8434:	a5842150 	strge	r2, [r4, #336]
  4f8438:	edd57a1a 	flds	s15, [r5, #104]
  4f843c:	edc47a61 	fsts	s15, [r4, #388]
  4f8440:	e8bd8070 	pop	{r4, r5, r6, pc}
