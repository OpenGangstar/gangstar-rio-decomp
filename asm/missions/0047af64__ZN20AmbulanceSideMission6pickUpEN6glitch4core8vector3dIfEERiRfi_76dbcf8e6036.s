/* _ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi
 * AmbulanceSideMission::pickUp(glitch::core::vector3d<float>, int&, float&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20371
 * Address: 0x0047af64  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20371
 * Status: analysis listing
 */

0047af64 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi>:
  47af64:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  47af68:	e5905020 	ldr	r5, [r0, #32]
  47af6c:	e24dd040 	sub	sp, sp, #64	; 0x40
  47af70:	e1a04000 	mov	r4, r0
  47af74:	e3550000 	cmp	r5, #0	; 0x0
  47af78:	e1a06001 	mov	r6, r1
  47af7c:	e1a08002 	mov	r8, r2
  47af80:	e1a07003 	mov	r7, r3
  47af84:	1a00000e 	bne	47afc4 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x60>
  47af88:	e5941028 	ldr	r1, [r4, #40]
  47af8c:	e28d0034 	add	r0, sp, #52	; 0x34
  47af90:	edd67a00 	flds	s15, [r6]
  47af94:	edcd7a0d 	fsts	s15, [sp, #52]
  47af98:	edd67a01 	flds	s15, [r6, #4]
  47af9c:	edcd7a0e 	fsts	s15, [sp, #56]
  47afa0:	edd67a02 	flds	s15, [r6, #8]
  47afa4:	edcd7a0f 	fsts	s15, [sp, #60]
  47afa8:	eb0003bb 	bl	47be9c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  47afac:	e3500000 	cmp	r0, #0	; 0x0
  47afb0:	1a00000c 	bne	47afe8 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x84>
  47afb4:	e3a05000 	mov	r5, #0	; 0x0
  47afb8:	e1a00005 	mov	r0, r5
  47afbc:	e28dd040 	add	sp, sp, #64	; 0x40
  47afc0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  47afc4:	e3550001 	cmp	r5, #1	; 0x1
  47afc8:	1afffff9 	bne	47afb4 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x50>
  47afcc:	e3a01f4b 	mov	r1, #300	; 0x12c
  47afd0:	eb00066a 	bl	47c980 <_ZN11SideMission6fadeInEi>
  47afd4:	e3500000 	cmp	r0, #0	; 0x0
  47afd8:	13a03000 	movne	r3, #0	; 0x0
  47afdc:	15843020 	strne	r3, [r4, #32]
  47afe0:	1afffff4 	bne	47afb8 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x54>
  47afe4:	eafffff2 	b	47afb4 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x50>
  47afe8:	e1a00004 	mov	r0, r4
  47afec:	e3a01f4b 	mov	r1, #300	; 0x12c
  47aff0:	eb000624 	bl	47c888 <_ZN11SideMission7fadeOutEi>
  47aff4:	e3500000 	cmp	r0, #0	; 0x0
  47aff8:	0affffed 	beq	47afb4 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x50>
  47affc:	e1a00004 	mov	r0, r4
  47b000:	e28d9028 	add	r9, sp, #40	; 0x28
  47b004:	eb00046e 	bl	47c1c4 <_ZN11SideMission9removeNPCEv>
  47b008:	e2840028 	add	r0, r4, #40	; 0x28
  47b00c:	eb0001c1 	bl	47b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  47b010:	e284002c 	add	r0, r4, #44	; 0x2c
  47b014:	eb00026d 	bl	47b9d0 <_ZN11SideMission20pickRandomCheckpointERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>
  47b018:	e28da010 	add	sl, sp, #16	; 0x10
  47b01c:	e1a03000 	mov	r3, r0
  47b020:	e5840028 	str	r0, [r4, #40]
  47b024:	e1a01000 	mov	r1, r0
  47b028:	edd67a00 	flds	s15, [r6]
  47b02c:	e1a00009 	mov	r0, r9
  47b030:	edcd7a07 	fsts	s15, [sp, #28]
  47b034:	edd67a01 	flds	s15, [r6, #4]
  47b038:	edcd7a08 	fsts	s15, [sp, #32]
  47b03c:	edd67a02 	flds	s15, [r6, #8]
  47b040:	edcd7a09 	fsts	s15, [sp, #36]
  47b044:	e5933000 	ldr	r3, [r3]
  47b048:	e1a0e00f 	mov	lr, pc
  47b04c:	e593f06c 	ldr	pc, [r3, #108]
  47b050:	e1a01009 	mov	r1, r9
  47b054:	e3a02064 	mov	r2, #100	; 0x64
  47b058:	e5943008 	ldr	r3, [r4, #8]
  47b05c:	e28d001c 	add	r0, sp, #28	; 0x1c
  47b060:	eb0003e8 	bl	47c008 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  47b064:	e5943028 	ldr	r3, [r4, #40]
  47b068:	edd67a02 	flds	s15, [r6, #8]
  47b06c:	edcd7a03 	fsts	s15, [sp, #12]
  47b070:	e1a01003 	mov	r1, r3
  47b074:	edd67a00 	flds	s15, [r6]
  47b078:	edcd7a01 	fsts	s15, [sp, #4]
  47b07c:	edd67a01 	flds	s15, [r6, #4]
  47b080:	edcd7a02 	fsts	s15, [sp, #8]
  47b084:	e5933000 	ldr	r3, [r3]
  47b088:	e1a09000 	mov	r9, r0
  47b08c:	e1a0000a 	mov	r0, sl
  47b090:	e1a0e00f 	mov	lr, pc
  47b094:	e593f06c 	ldr	pc, [r3, #108]
  47b098:	e5943008 	ldr	r3, [r4, #8]
  47b09c:	e1a0100a 	mov	r1, sl
  47b0a0:	e28d0004 	add	r0, sp, #4	; 0x4
  47b0a4:	e3a0204b 	mov	r2, #75	; 0x4b
  47b0a8:	eb000407 	bl	47c0cc <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  47b0ac:	e5889000 	str	r9, [r8]
  47b0b0:	edd77a00 	flds	s15, [r7]
  47b0b4:	e3a03001 	mov	r3, #1	; 0x1
  47b0b8:	ee070a10 	fmsr	s14, r0
  47b0bc:	ee777a87 	fadds	s15, s15, s14
  47b0c0:	edc77a00 	fsts	s15, [r7]
  47b0c4:	e5843020 	str	r3, [r4, #32]
  47b0c8:	eaffffba 	b	47afb8 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x54>
