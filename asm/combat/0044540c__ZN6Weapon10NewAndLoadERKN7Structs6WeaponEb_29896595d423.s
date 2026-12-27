/* _ZN6Weapon10NewAndLoadERKN7Structs6WeaponEb
 * Weapon::NewAndLoad(Structs::Weapon const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35159
 * Address: 0x0044540c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35159
 * Status: analysis listing
 */

0044540c <_ZN6Weapon10NewAndLoadERKN7Structs6WeaponEb>:
  44540c:	e92d4070 	push	{r4, r5, r6, lr}
  445410:	e1a05000 	mov	r5, r0
  445414:	e1a00001 	mov	r0, r1
  445418:	ebffff35 	bl	4450f4 <_ZN6Weapon3NewEb>
  44541c:	e1a01005 	mov	r1, r5
  445420:	e1a04000 	mov	r4, r0
  445424:	eb0000ee 	bl	4457e4 <_ZN6Weapon4LoadERKN7Structs6WeaponE>
  445428:	e1a00004 	mov	r0, r4
  44542c:	e5943000 	ldr	r3, [r4]
  445430:	e1a0e00f 	mov	lr, pc
  445434:	e593f03c 	ldr	pc, [r3, #60]
  445438:	e1a00004 	mov	r0, r4
  44543c:	e8bd8070 	pop	{r4, r5, r6, pc}
