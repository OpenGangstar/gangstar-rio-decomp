/* _ZNK7Vehicle9isInWaterEv
 * Vehicle::isInWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22981
 * Address: 0x00629274  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 22981
 * Status: analysis listing
 */

00629274 <_ZNK7Vehicle9isInWaterEv>:
  629274:	e92d4030 	push	{r4, r5, lr}
  629278:	ed2d8b02 	vstmdb	sp!, {d8}
  62927c:	e1a04000 	mov	r4, r0
  629280:	e24dd014 	sub	sp, sp, #20	; 0x14
  629284:	e1a01004 	mov	r1, r4
  629288:	e28d5004 	add	r5, sp, #4	; 0x4
  62928c:	e5943000 	ldr	r3, [r4]
  629290:	e1a00005 	mov	r0, r5
  629294:	e1a0e00f 	mov	lr, pc
  629298:	e593f06c 	ldr	pc, [r3, #108]
  62929c:	e594002c 	ldr	r0, [r4, #44]
  6292a0:	e1a01005 	mov	r1, r5
  6292a4:	ed9d8a03 	flds	s16, [sp, #12]
  6292a8:	ebf6b889 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  6292ac:	ee070a90 	fmsr	s15, r0
  6292b0:	eeb48ae7 	fcmpes	s16, s15
  6292b4:	eef1fa10 	fmstat
  6292b8:	53a00000 	movpl	r0, #0	; 0x0
  6292bc:	43a00001 	movmi	r0, #1	; 0x1
  6292c0:	e28dd014 	add	sp, sp, #20	; 0x14
  6292c4:	ecbd8b02 	vldmia	sp!, {d8}
  6292c8:	e8bd8030 	pop	{r4, r5, pc}
