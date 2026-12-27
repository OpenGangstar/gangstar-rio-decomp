/* _ZN7EnvZone10NewAndLoadERKN7Structs7EnvZoneEb
 * EnvZone::NewAndLoad(Structs::EnvZone const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6286
 * Address: 0x004887fc  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 6286
 * Status: analysis listing
 */

004887fc <_ZN7EnvZone10NewAndLoadERKN7Structs7EnvZoneEb>:
  4887fc:	e92d4070 	push	{r4, r5, r6, lr}
  488800:	e1a05000 	mov	r5, r0
  488804:	e1a00001 	mov	r0, r1
  488808:	ebffff64 	bl	4885a0 <_ZN7EnvZone3NewEb>
  48880c:	e1a01005 	mov	r1, r5
  488810:	e1a04000 	mov	r4, r0
  488814:	eb000077 	bl	4889f8 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE>
  488818:	e1a00004 	mov	r0, r4
  48881c:	e5943000 	ldr	r3, [r4]
  488820:	e1a0e00f 	mov	lr, pc
  488824:	e593f03c 	ldr	pc, [r3, #60]
  488828:	e1a00004 	mov	r0, r4
  48882c:	e8bd8070 	pop	{r4, r5, r6, pc}
