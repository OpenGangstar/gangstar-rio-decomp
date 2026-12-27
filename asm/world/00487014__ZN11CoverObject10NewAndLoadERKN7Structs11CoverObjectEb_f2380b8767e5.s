/* _ZN11CoverObject10NewAndLoadERKN7Structs11CoverObjectEb
 * CoverObject::NewAndLoad(Structs::CoverObject const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9681
 * Address: 0x00487014  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 9681
 * Status: analysis listing
 */

00487014 <_ZN11CoverObject10NewAndLoadERKN7Structs11CoverObjectEb>:
  487014:	e92d4070 	push	{r4, r5, r6, lr}
  487018:	e1a05000 	mov	r5, r0
  48701c:	e1a00001 	mov	r0, r1
  487020:	ebffffce 	bl	486f60 <_ZN11CoverObject3NewEb>
  487024:	e1a01005 	mov	r1, r5
  487028:	e1a04000 	mov	r4, r0
  48702c:	eb000033 	bl	487100 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE>
  487030:	e1a00004 	mov	r0, r4
  487034:	e5943000 	ldr	r3, [r4]
  487038:	e1a0e00f 	mov	lr, pc
  48703c:	e593f03c 	ldr	pc, [r3, #60]
  487040:	e1a00004 	mov	r0, r4
  487044:	e8bd8070 	pop	{r4, r5, r6, pc}
