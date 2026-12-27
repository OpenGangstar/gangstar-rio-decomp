/* _ZN10GameObject10NewAndLoadERKN7Structs10GameObjectEb
 * GameObject::NewAndLoad(Structs::GameObject const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15392
 * Address: 0x004f6658  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 15392
 * Status: analysis listing
 */

004f6658 <_ZN10GameObject10NewAndLoadERKN7Structs10GameObjectEb>:
  4f6658:	e92d4070 	push	{r4, r5, r6, lr}
  4f665c:	e1a05000 	mov	r5, r0
  4f6660:	e1a00001 	mov	r0, r1
  4f6664:	ebffffce 	bl	4f65a4 <_ZN10GameObject3NewEb>
  4f6668:	e1a01005 	mov	r1, r5
  4f666c:	e3a02000 	mov	r2, #0	; 0x0
  4f6670:	e1a04000 	mov	r4, r0
  4f6674:	e5903000 	ldr	r3, [r0]
  4f6678:	e1a0e00f 	mov	lr, pc
  4f667c:	e593f108 	ldr	pc, [r3, #264]
  4f6680:	e1a00004 	mov	r0, r4
  4f6684:	e5943000 	ldr	r3, [r4]
  4f6688:	e1a0e00f 	mov	lr, pc
  4f668c:	e593f03c 	ldr	pc, [r3, #60]
  4f6690:	e1a00004 	mov	r0, r4
  4f6694:	e8bd8070 	pop	{r4, r5, r6, pc}
