/* _ZN9Character12aiSetVehicleEP11LevelObject
 * Character::aiSetVehicle(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13153
 * Address: 0x0057e174  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13153
 * Status: analysis listing
 */

0057e174 <_ZN9Character12aiSetVehicleEP11LevelObject>:
  57e174:	e3510000 	cmp	r1, #0	; 0x0
  57e178:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  57e17c:	e1a04000 	mov	r4, r0
  57e180:	0a00000d 	beq	57e1bc <_ZN9Character12aiSetVehicleEP11LevelObject+0x48>
  57e184:	e591304c 	ldr	r3, [r1, #76]
  57e188:	e3a06002 	mov	r6, #2	; 0x2
  57e18c:	e3a07000 	mov	r7, #0	; 0x0
  57e190:	e1c381d8 	ldrd	r8, [r3, #24]
  57e194:	e0082006 	and	r2, r8, r6
  57e198:	e0093007 	and	r3, r9, r7
  57e19c:	e1920003 	orrs	r0, r2, r3
  57e1a0:	0a000005 	beq	57e1bc <_ZN9Character12aiSetVehicleEP11LevelObject+0x48>
  57e1a4:	e1a00001 	mov	r0, r1
  57e1a8:	e5913000 	ldr	r3, [r1]
  57e1ac:	e1a0e00f 	mov	lr, pc
  57e1b0:	e593f140 	ldr	pc, [r3, #320]
  57e1b4:	e584083c 	str	r0, [r4, #2108]
  57e1b8:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  57e1bc:	e584183c 	str	r1, [r4, #2108]
  57e1c0:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
