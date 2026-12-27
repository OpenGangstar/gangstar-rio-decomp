/* _ZN9Character16forceVehicleDoorEP7Vehiclei
 * Character::forceVehicleDoor(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3283
 * Address: 0x00581b54  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 3283
 * Status: analysis listing
 */

00581b54 <_ZN9Character16forceVehicleDoorEP7Vehiclei>:
  581b54:	e92d4070 	push	{r4, r5, r6, lr}
  581b58:	e1a05002 	mov	r5, r2
  581b5c:	e1a06001 	mov	r6, r1
  581b60:	e5903000 	ldr	r3, [r0]
  581b64:	e24dd008 	sub	sp, sp, #8	; 0x8
  581b68:	e1a04000 	mov	r4, r0
  581b6c:	e1a0e00f 	mov	lr, pc
  581b70:	e593f200 	ldr	pc, [r3, #512]
  581b74:	e1a01005 	mov	r1, r5
  581b78:	e1a00006 	mov	r0, r6
  581b7c:	eb02a463 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  581b80:	e2501000 	subs	r1, r0, #0	; 0x0
  581b84:	0a000002 	beq	581b94 <_ZN9Character16forceVehicleDoorEP7Vehiclei+0x40>
  581b88:	e1a00004 	mov	r0, r4
  581b8c:	e3a02001 	mov	r2, #1	; 0x1
  581b90:	ebffc6a0 	bl	573618 <_ZN9Character8teleportEPN6glitch5scene10ISceneNodeEb>
  581b94:	e59fc028 	ldr	ip, [pc, #40]	; 581bc4 <_ZN9Character16forceVehicleDoorEP7Vehiclei+0x70>
  581b98:	e1a00004 	mov	r0, r4
  581b9c:	e3a01048 	mov	r1, #72	; 0x48
  581ba0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  581ba4:	e3a0307d 	mov	r3, #125	; 0x7d
  581ba8:	e79fc00c 	ldr	ip, [pc, ip]
  581bac:	e58dc000 	str	ip, [sp]
  581bb0:	e3a0c000 	mov	ip, #0	; 0x0
  581bb4:	e58dc004 	str	ip, [sp, #4]
  581bb8:	ebffd5b0 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  581bbc:	e28dd008 	add	sp, sp, #8	; 0x8
  581bc0:	e8bd8070 	pop	{r4, r5, r6, pc}
  581bc4:	00905c3c 	.word	0x00905c3c
