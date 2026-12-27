/* _ZN3NPC24UpdateCarPosIfUnderWheelEv
 * NPC::UpdateCarPosIfUnderWheel()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33371
 * Address: 0x004a8154  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33371
 * Status: analysis listing
 */

004a8154 <_ZN3NPC24UpdateCarPosIfUnderWheelEv>:
  4a8154:	e92d4010 	push	{r4, lr}
  4a8158:	e5903888 	ldr	r3, [r0, #2184]
  4a815c:	e24dd018 	sub	sp, sp, #24	; 0x18
  4a8160:	e1a04000 	mov	r4, r0
  4a8164:	e3530000 	cmp	r3, #0	; 0x0
  4a8168:	0a000015 	beq	4a81c4 <_ZN3NPC24UpdateCarPosIfUnderWheelEv+0x70>
  4a816c:	e5903000 	ldr	r3, [r0]
  4a8170:	e1a0e00f 	mov	lr, pc
  4a8174:	e593f0b8 	ldr	pc, [r3, #184]
  4a8178:	e5903000 	ldr	r3, [r0]
  4a817c:	e1a0e00f 	mov	lr, pc
  4a8180:	e593f048 	ldr	pc, [r3, #72]
  4a8184:	e1a0100d 	mov	r1, sp
  4a8188:	e1a03000 	mov	r3, r0
  4a818c:	e5940888 	ldr	r0, [r4, #2184]
  4a8190:	edd37a00 	flds	s15, [r3]
  4a8194:	edcd7a00 	fsts	s15, [sp]
  4a8198:	edd37a01 	flds	s15, [r3, #4]
  4a819c:	edcd7a01 	fsts	s15, [sp, #4]
  4a81a0:	edd37a02 	flds	s15, [r3, #8]
  4a81a4:	edcd7a02 	fsts	s15, [sp, #8]
  4a81a8:	edd37a03 	flds	s15, [r3, #12]
  4a81ac:	edcd7a03 	fsts	s15, [sp, #12]
  4a81b0:	edd37a04 	flds	s15, [r3, #16]
  4a81b4:	edcd7a04 	fsts	s15, [sp, #16]
  4a81b8:	edd37a05 	flds	s15, [r3, #20]
  4a81bc:	edcd7a05 	fsts	s15, [sp, #20]
  4a81c0:	eb060445 	bl	6292dc <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE>
  4a81c4:	e28dd018 	add	sp, sp, #24	; 0x18
  4a81c8:	e8bd8010 	pop	{r4, pc}
