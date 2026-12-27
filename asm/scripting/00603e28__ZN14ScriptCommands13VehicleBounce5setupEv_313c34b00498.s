/* _ZN14ScriptCommands13VehicleBounce5setupEv
 * ScriptCommands::VehicleBounce::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4491
 * Address: 0x00603e28  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4491
 * Status: analysis listing
 */

00603e28 <_ZN14ScriptCommands13VehicleBounce5setupEv>:
  603e28:	e92d4070 	push	{r4, r5, r6, lr}
  603e2c:	e2801018 	add	r1, r0, #24	; 0x18
  603e30:	e1a06000 	mov	r6, r0
  603e34:	e5900004 	ldr	r0, [r0, #4]
  603e38:	ebf9fb0f 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  603e3c:	e59032dc 	ldr	r3, [r0, #732]
  603e40:	e1a05000 	mov	r5, r0
  603e44:	e3530000 	cmp	r3, #0	; 0x0
  603e48:	d8bd8070 	pople	{r4, r5, r6, pc}
  603e4c:	e3a04000 	mov	r4, #0	; 0x0
  603e50:	e1a01004 	mov	r1, r4
  603e54:	e1a00005 	mov	r0, r5
  603e58:	eb0094fe 	bl	629258 <_ZN7Vehicle8getWheelEi>
  603e5c:	e59532dc 	ldr	r3, [r5, #732]
  603e60:	e0833fa3 	add	r3, r3, r3, lsr #31
  603e64:	e15400c3 	cmp	r4, r3, asr #1
  603e68:	bdd67a04 	fldslt	s15, [r6, #16]
  603e6c:	add67a05 	fldsge	s15, [r6, #20]
  603e70:	e2844001 	add	r4, r4, #1	; 0x1
  603e74:	eef87ae7 	fsitos	s15, s15
  603e78:	edc07a0f 	fsts	s15, [r0, #60]
  603e7c:	e59532dc 	ldr	r3, [r5, #732]
  603e80:	e1540003 	cmp	r4, r3
  603e84:	bafffff1 	blt	603e50 <_ZN14ScriptCommands13VehicleBounce5setupEv+0x28>
  603e88:	e8bd8070 	pop	{r4, r5, r6, pc}
