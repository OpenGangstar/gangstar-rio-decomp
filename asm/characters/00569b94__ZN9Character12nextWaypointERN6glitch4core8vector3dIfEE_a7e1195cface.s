/* _ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE
 * Character::nextWaypoint(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 312
 * Address: 0x00569b94  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 312
 * Status: analysis listing
 */

00569b94 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>:
  569b94:	e92d4070 	push	{r4, r5, r6, lr}
  569b98:	e5906914 	ldr	r6, [r0, #2324]
  569b9c:	e24dd018 	sub	sp, sp, #24	; 0x18
  569ba0:	e1a04000 	mov	r4, r0
  569ba4:	e3560000 	cmp	r6, #0	; 0x0
  569ba8:	e1a02001 	mov	r2, r1
  569bac:	0a00003a 	beq	569c9c <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x108>
  569bb0:	e5d0391f 	ldrb	r3, [r0, #2335]
  569bb4:	e5905924 	ldr	r5, [r0, #2340]
  569bb8:	e3530000 	cmp	r3, #0	; 0x0
  569bbc:	0a00000e 	beq	569bfc <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x68>
  569bc0:	e2451001 	sub	r1, r5, #1	; 0x1
  569bc4:	e5801924 	str	r1, [r0, #2340]
  569bc8:	e3510000 	cmp	r1, #0	; 0x0
  569bcc:	ba000027 	blt	569c70 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0xdc>
  569bd0:	e1a00006 	mov	r0, r6
  569bd4:	ebfd14b4 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  569bd8:	e3500000 	cmp	r0, #0	; 0x0
  569bdc:	1a000002 	bne	569bec <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x58>
  569be0:	e3a00000 	mov	r0, #0	; 0x0
  569be4:	e28dd018 	add	sp, sp, #24	; 0x18
  569be8:	e8bd8070 	pop	{r4, r5, r6, pc}
  569bec:	e5940924 	ldr	r0, [r4, #2340]
  569bf0:	e0500005 	subs	r0, r0, r5
  569bf4:	13a00001 	movne	r0, #1	; 0x1
  569bf8:	eafffff9 	b	569be4 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x50>
  569bfc:	e2851001 	add	r1, r5, #1	; 0x1
  569c00:	e5801924 	str	r1, [r0, #2340]
  569c04:	e59600a8 	ldr	r0, [r6, #168]
  569c08:	e59630a4 	ldr	r3, [r6, #164]
  569c0c:	e0633000 	rsb	r3, r3, r0
  569c10:	e1a03143 	asr	r3, r3, #2
  569c14:	e0830103 	add	r0, r3, r3, lsl #2
  569c18:	e0800200 	add	r0, r0, r0, lsl #4
  569c1c:	e0800400 	add	r0, r0, r0, lsl #8
  569c20:	e0800800 	add	r0, r0, r0, lsl #16
  569c24:	e0833080 	add	r3, r3, r0, lsl #1
  569c28:	e1510003 	cmp	r1, r3
  569c2c:	baffffe7 	blt	569bd0 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x3c>
  569c30:	e5d4391c 	ldrb	r3, [r4, #2332]
  569c34:	e3530000 	cmp	r3, #0	; 0x0
  569c38:	0a000036 	beq	569d18 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x184>
  569c3c:	e5d4391d 	ldrb	r3, [r4, #2333]
  569c40:	e3530000 	cmp	r3, #0	; 0x0
  569c44:	15845924 	strne	r5, [r4, #2340]
  569c48:	13a01001 	movne	r1, #1	; 0x1
  569c4c:	01a01003 	moveq	r1, r3
  569c50:	15943928 	ldrne	r3, [r4, #2344]
  569c54:	05940928 	ldreq	r0, [r4, #2344]
  569c58:	15c4191f 	strbne	r1, [r4, #2335]
  569c5c:	11a01005 	movne	r1, r5
  569c60:	1584392c 	strne	r3, [r4, #2348]
  569c64:	05843924 	streq	r3, [r4, #2340]
  569c68:	0584092c 	streq	r0, [r4, #2348]
  569c6c:	eaffffd7 	b	569bd0 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x3c>
  569c70:	e5903928 	ldr	r3, [r0, #2344]
  569c74:	e3a01000 	mov	r1, #0	; 0x0
  569c78:	e5805924 	str	r5, [r0, #2340]
  569c7c:	e5c0191f 	strb	r1, [r0, #2335]
  569c80:	e1a01005 	mov	r1, r5
  569c84:	e580392c 	str	r3, [r0, #2348]
  569c88:	e1a00006 	mov	r0, r6
  569c8c:	ebfd1486 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  569c90:	e3500000 	cmp	r0, #0	; 0x0
  569c94:	0affffd1 	beq	569be0 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x4c>
  569c98:	eaffffd3 	b	569bec <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x58>
  569c9c:	e2803e93 	add	r3, r0, #2352	; 0x930
  569ca0:	e2833004 	add	r3, r3, #4	; 0x4
  569ca4:	edd37a00 	flds	s15, [r3]
  569ca8:	eef57ac0 	fcmpezs	s15
  569cac:	eef1fa10 	fmstat
  569cb0:	daffffca 	ble	569be0 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x4c>
  569cb4:	e5905924 	ldr	r5, [r0, #2340]
  569cb8:	e58d1004 	str	r1, [sp, #4]
  569cbc:	eb00530a 	bl	57e8ec <_ZN9Character12getGuardZoneEv>
  569cc0:	e1a03000 	mov	r3, r0
  569cc4:	e28d000c 	add	r0, sp, #12	; 0xc
  569cc8:	e1a01003 	mov	r1, r3
  569ccc:	e5933000 	ldr	r3, [r3]
  569cd0:	e1a0e00f 	mov	lr, pc
  569cd4:	e593f06c 	ldr	pc, [r3, #108]
  569cd8:	eddd7a03 	flds	s15, [sp, #12]
  569cdc:	e59d2004 	ldr	r2, [sp, #4]
  569ce0:	edc27a00 	fsts	s15, [r2]
  569ce4:	eddd7a04 	flds	s15, [sp, #16]
  569ce8:	edc27a01 	fsts	s15, [r2, #4]
  569cec:	eddd7a05 	flds	s15, [sp, #20]
  569cf0:	edc27a02 	fsts	s15, [r2, #8]
  569cf4:	e5940924 	ldr	r0, [r4, #2340]
  569cf8:	e2800001 	add	r0, r0, #1	; 0x1
  569cfc:	e5840924 	str	r0, [r4, #2340]
  569d00:	e3500000 	cmp	r0, #0	; 0x0
  569d04:	c5846924 	strgt	r6, [r4, #2340]
  569d08:	c1a00006 	movgt	r0, r6
  569d0c:	e0550000 	subs	r0, r5, r0
  569d10:	13a00001 	movne	r0, #1	; 0x1
  569d14:	eaffffb2 	b	569be4 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x50>
  569d18:	e28600a4 	add	r0, r6, #164	; 0xa4
  569d1c:	e58d2004 	str	r2, [sp, #4]
  569d20:	ebfea869 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  569d24:	e5946914 	ldr	r6, [r4, #2324]
  569d28:	e2401001 	sub	r1, r0, #1	; 0x1
  569d2c:	e5841924 	str	r1, [r4, #2340]
  569d30:	e59d2004 	ldr	r2, [sp, #4]
  569d34:	eaffffa5 	b	569bd0 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE+0x3c>
