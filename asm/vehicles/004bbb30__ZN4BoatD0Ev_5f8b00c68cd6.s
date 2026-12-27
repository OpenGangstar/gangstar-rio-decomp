/* _ZN4BoatD0Ev
 * Boat::~Boat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8891
 * Address: 0x004bbb30  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 8891
 * Status: analysis listing
 */

004bbb30 <_ZN4BoatD0Ev>:
  4bbb30:	e59f2040 	ldr	r2, [pc, #64]	; 4bbb78 <_ZN4BoatD0Ev+0x48>
  4bbb34:	e59f3040 	ldr	r3, [pc, #64]	; 4bbb7c <_ZN4BoatD0Ev+0x4c>
  4bbb38:	e08f2002 	add	r2, pc, r2
  4bbb3c:	e92d4010 	push	{r4, lr}
  4bbb40:	e7923003 	ldr	r3, [r2, r3]
  4bbb44:	e1a04000 	mov	r4, r0
  4bbb48:	e2800e85 	add	r0, r0, #2128	; 0x850
  4bbb4c:	e2832f79 	add	r2, r3, #484	; 0x1e4
  4bbb50:	e2833008 	add	r3, r3, #8	; 0x8
  4bbb54:	e5842004 	str	r2, [r4, #4]
  4bbb58:	e5843000 	str	r3, [r4]
  4bbb5c:	eb117325 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbb60:	e1a00004 	mov	r0, r4
  4bbb64:	ebffa3a3 	bl	4a49f8 <_ZN7VehicleD2Ev>
  4bbb68:	e1a00004 	mov	r0, r4
  4bbb6c:	ebfb42bc 	bl	38c664 <_ZdlPv>
  4bbb70:	e1a00004 	mov	r0, r4
  4bbb74:	e8bd8010 	pop	{r4, pc}
  4bbb78:	009c996c 	.word	0x009c996c
  4bbb7c:	00004788 	.word	0x00004788
