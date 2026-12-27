/* _ZN20AmbulanceSideMission5beginEN6glitch4core8vector3dIfEEiRiRf
 * AmbulanceSideMission::begin(glitch::core::vector3d<float>, int, int&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5247
 * Address: 0x0047ae1c  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5247
 * Status: analysis listing
 */

0047ae1c <_ZN20AmbulanceSideMission5beginEN6glitch4core8vector3dIfEEiRiRf>:
  47ae1c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47ae20:	e1a04000 	mov	r4, r0
  47ae24:	e24dd038 	sub	sp, sp, #56	; 0x38
  47ae28:	e5802008 	str	r2, [r0, #8]
  47ae2c:	e1a06001 	mov	r6, r1
  47ae30:	e3a05000 	mov	r5, #0	; 0x0
  47ae34:	e1a08003 	mov	r8, r3
  47ae38:	e5c4501c 	strb	r5, [r4, #28]
  47ae3c:	e28d0034 	add	r0, sp, #52	; 0x34
  47ae40:	e28d1030 	add	r1, sp, #48	; 0x30
  47ae44:	e3a03f4b 	mov	r3, #300	; 0x12c
  47ae48:	e3a0ce19 	mov	ip, #400	; 0x190
  47ae4c:	e58dc000 	str	ip, [sp]
  47ae50:	e3a0cf96 	mov	ip, #600	; 0x258
  47ae54:	e58dc004 	str	ip, [sp, #4]
  47ae58:	e3a0cfaf 	mov	ip, #700	; 0x2bc
  47ae5c:	e58dc008 	str	ip, [sp, #8]
  47ae60:	eb00044d 	bl	47bf9c <_ZN11SideMission8getRangeERfS0_iiiii>
  47ae64:	e59d2034 	ldr	r2, [sp, #52]
  47ae68:	e28d101c 	add	r1, sp, #28	; 0x1c
  47ae6c:	e59d3030 	ldr	r3, [sp, #48]
  47ae70:	e3a00085 	mov	r0, #133	; 0x85
  47ae74:	edd67a02 	flds	s15, [r6, #8]
  47ae78:	e3e07000 	mvn	r7, #0	; 0x0
  47ae7c:	edcd7a09 	fsts	s15, [sp, #36]
  47ae80:	e58d702c 	str	r7, [sp, #44]
  47ae84:	e3a0c001 	mov	ip, #1	; 0x1
  47ae88:	edd67a00 	flds	s15, [r6]
  47ae8c:	edcd7a07 	fsts	s15, [sp, #28]
  47ae90:	edd67a01 	flds	s15, [r6, #4]
  47ae94:	e58dc000 	str	ip, [sp]
  47ae98:	edcd7a08 	fsts	s15, [sp, #32]
  47ae9c:	e28dc02c 	add	ip, sp, #44	; 0x2c
  47aea0:	e58dc004 	str	ip, [sp, #4]
  47aea4:	eb0001f2 	bl	47b674 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftR11TriangleUID>
  47aea8:	e28d6010 	add	r6, sp, #16	; 0x10
  47aeac:	e1a03000 	mov	r3, r0
  47aeb0:	e5840028 	str	r0, [r4, #40]
  47aeb4:	e1a01000 	mov	r1, r0
  47aeb8:	e1a00006 	mov	r0, r6
  47aebc:	e5933000 	ldr	r3, [r3]
  47aec0:	e1a0e00f 	mov	lr, pc
  47aec4:	e593f06c 	ldr	pc, [r3, #108]
  47aec8:	e59de02c 	ldr	lr, [sp, #44]
  47aecc:	e28dc038 	add	ip, sp, #56	; 0x38
  47aed0:	e1a02007 	mov	r2, r7
  47aed4:	e1a01007 	mov	r1, r7
  47aed8:	e1a03006 	mov	r3, r6
  47aedc:	e52ce010 	str	lr, [ip, #-16]!
  47aee0:	e1a00004 	mov	r0, r4
  47aee4:	e58dc000 	str	ip, [sp]
  47aee8:	eb00048f 	bl	47c12c <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEE11TriangleUID>
  47aeec:	e5943018 	ldr	r3, [r4, #24]
  47aef0:	e1a00003 	mov	r0, r3
  47aef4:	e5933000 	ldr	r3, [r3]
  47aef8:	e1a0e00f 	mov	lr, pc
  47aefc:	e593f17c 	ldr	pc, [r3, #380]
  47af00:	e59f3058 	ldr	r3, [pc, #88]	; 47af60 <_ZN20AmbulanceSideMission5beginEN6glitch4core8vector3dIfEEiRiRf+0x144>
  47af04:	e79f3003 	ldr	r3, [pc, r3]
  47af08:	e5931000 	ldr	r1, [r3]
  47af0c:	ebff4de2 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  47af10:	e5940018 	ldr	r0, [r4, #24]
  47af14:	e1a01005 	mov	r1, r5
  47af18:	eb046432 	bl	593fe8 <_ZN9Character9setHealthEi>
  47af1c:	e5943018 	ldr	r3, [r4, #24]
  47af20:	e1a01005 	mov	r1, r5
  47af24:	e1a02005 	mov	r2, r5
  47af28:	e1a00003 	mov	r0, r3
  47af2c:	e5933000 	ldr	r3, [r3]
  47af30:	e1a0e00f 	mov	lr, pc
  47af34:	e593f11c 	ldr	pc, [r3, #284]
  47af38:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  47af3c:	e34f3fff 	movt	r3, #65535	; 0xffff
  47af40:	e5883000 	str	r3, [r8]
  47af44:	e59d3050 	ldr	r3, [sp, #80]
  47af48:	eddf7a03 	flds	s15, [pc, #12]
  47af4c:	edc37a00 	fsts	s15, [r3]
  47af50:	e5845020 	str	r5, [r4, #32]
  47af54:	e28dd038 	add	sp, sp, #56	; 0x38
  47af58:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47af5c:	00000000 	.word	0x00000000
  47af60:	00a0b2d0 	.word	0x00a0b2d0
