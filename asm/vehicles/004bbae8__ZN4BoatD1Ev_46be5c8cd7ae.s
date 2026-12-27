/* _ZN4BoatD1Ev
 * Boat::~Boat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6134
 * Address: 0x004bbae8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 6134
 * Status: analysis listing
 */

004bbae8 <_ZN4BoatD1Ev>:
  4bbae8:	e59f2038 	ldr	r2, [pc, #56]	; 4bbb28 <_ZN4BoatD1Ev+0x40>
  4bbaec:	e59f3038 	ldr	r3, [pc, #56]	; 4bbb2c <_ZN4BoatD1Ev+0x44>
  4bbaf0:	e08f2002 	add	r2, pc, r2
  4bbaf4:	e92d4010 	push	{r4, lr}
  4bbaf8:	e7923003 	ldr	r3, [r2, r3]
  4bbafc:	e1a04000 	mov	r4, r0
  4bbb00:	e2800e85 	add	r0, r0, #2128	; 0x850
  4bbb04:	e2832f79 	add	r2, r3, #484	; 0x1e4
  4bbb08:	e2833008 	add	r3, r3, #8	; 0x8
  4bbb0c:	e5842004 	str	r2, [r4, #4]
  4bbb10:	e5843000 	str	r3, [r4]
  4bbb14:	eb117337 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4bbb18:	e1a00004 	mov	r0, r4
  4bbb1c:	ebffa3b5 	bl	4a49f8 <_ZN7VehicleD2Ev>
  4bbb20:	e1a00004 	mov	r0, r4
  4bbb24:	e8bd8010 	pop	{r4, pc}
  4bbb28:	009c99b4 	.word	0x009c99b4
  4bbb2c:	00004788 	.word	0x00004788
