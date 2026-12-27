/* _ZN9Character16resumeFollowPathEv
 * Character::resumeFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30441
 * Address: 0x00569a2c  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30441
 * Status: analysis listing
 */

00569a2c <_ZN9Character16resumeFollowPathEv>:
  569a2c:	e92d4070 	push	{r4, r5, r6, lr}
  569a30:	e5903918 	ldr	r3, [r0, #2328]
  569a34:	e24dd018 	sub	sp, sp, #24	; 0x18
  569a38:	e1a05000 	mov	r5, r0
  569a3c:	e3530000 	cmp	r3, #0	; 0x0
  569a40:	15803914 	strne	r3, [r0, #2324]
  569a44:	13a03000 	movne	r3, #0	; 0x0
  569a48:	15803918 	strne	r3, [r0, #2328]
  569a4c:	0a00002e 	beq	569b0c <_ZN9Character16resumeFollowPathEv+0xe0>
  569a50:	e3a01000 	mov	r1, #0	; 0x0
  569a54:	e1a00005 	mov	r0, r5
  569a58:	eb002ffc 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  569a5c:	e3a01001 	mov	r1, #1	; 0x1
  569a60:	e1a00005 	mov	r0, r5
  569a64:	eb00a8c8 	bl	593d8c <_ZN9Character14hasDestinationEb>
  569a68:	e595302c 	ldr	r3, [r5, #44]
  569a6c:	e3a02000 	mov	r2, #0	; 0x0
  569a70:	e3e01000 	mvn	r1, #0	; 0x0
  569a74:	e5832058 	str	r2, [r3, #88]
  569a78:	e595302c 	ldr	r3, [r5, #44]
  569a7c:	e5831054 	str	r1, [r3, #84]
  569a80:	e5953924 	ldr	r3, [r5, #2340]
  569a84:	e1530001 	cmp	r3, r1
  569a88:	0595302c 	ldreq	r3, [r5, #44]
  569a8c:	1595202c 	ldrne	r2, [r5, #44]
  569a90:	0583205c 	streq	r2, [r3, #92]
  569a94:	1582305c 	strne	r3, [r2, #92]
  569a98:	e5d5391c 	ldrb	r3, [r5, #2332]
  569a9c:	e3530000 	cmp	r3, #0	; 0x0
  569aa0:	0a000009 	beq	569acc <_ZN9Character16resumeFollowPathEv+0xa0>
  569aa4:	eddf7a2d 	flds	s15, [pc, #180]
  569aa8:	ee173a90 	fmrs	r3, s15
  569aac:	e5853b04 	str	r3, [r5, #2820]
  569ab0:	e5853afc 	str	r3, [r5, #2812]
  569ab4:	e5853b00 	str	r3, [r5, #2816]
  569ab8:	e595302c 	ldr	r3, [r5, #44]
  569abc:	eddf7a27 	flds	s15, [pc, #156]
  569ac0:	edc37a18 	fsts	s15, [r3, #96]
  569ac4:	e28dd018 	add	sp, sp, #24	; 0x18
  569ac8:	e8bd8070 	pop	{r4, r5, r6, pc}
  569acc:	e5951914 	ldr	r1, [r5, #2324]
  569ad0:	e2852eaf 	add	r2, r5, #2800	; 0xaf0
  569ad4:	e282200c 	add	r2, r2, #12	; 0xc
  569ad8:	e1a00001 	mov	r0, r1
  569adc:	e591c0a8 	ldr	ip, [r1, #168]
  569ae0:	e59130a4 	ldr	r3, [r1, #164]
  569ae4:	e063300c 	rsb	r3, r3, ip
  569ae8:	e1a03143 	asr	r3, r3, #2
  569aec:	e0831103 	add	r1, r3, r3, lsl #2
  569af0:	e0811201 	add	r1, r1, r1, lsl #4
  569af4:	e0811401 	add	r1, r1, r1, lsl #8
  569af8:	e0811801 	add	r1, r1, r1, lsl #16
  569afc:	e0831081 	add	r1, r3, r1, lsl #1
  569b00:	e2411001 	sub	r1, r1, #1	; 0x1
  569b04:	ebfd14e8 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  569b08:	eaffffea 	b	569ab8 <_ZN9Character16resumeFollowPathEv+0x8c>
  569b0c:	e5904914 	ldr	r4, [r0, #2324]
  569b10:	e3540000 	cmp	r4, #0	; 0x0
  569b14:	1affffcd 	bne	569a50 <_ZN9Character16resumeFollowPathEv+0x24>
  569b18:	e2803e93 	add	r3, r0, #2352	; 0x930
  569b1c:	e2833004 	add	r3, r3, #4	; 0x4
  569b20:	edd37a00 	flds	s15, [r3]
  569b24:	eef57ac0 	fcmpezs	s15
  569b28:	eef1fa10 	fmstat
  569b2c:	daffffe4 	ble	569ac4 <_ZN9Character16resumeFollowPathEv+0x98>
  569b30:	e28d600c 	add	r6, sp, #12	; 0xc
  569b34:	e1a01000 	mov	r1, r0
  569b38:	e1a00006 	mov	r0, r6
  569b3c:	eb00557d 	bl	57f138 <_ZNK9Character18getGuardZoneCenterEv>
  569b40:	e1a00005 	mov	r0, r5
  569b44:	e1a01006 	mov	r1, r6
  569b48:	e3a02064 	mov	r2, #100	; 0x64
  569b4c:	e3a03001 	mov	r3, #1	; 0x1
  569b50:	e58d4004 	str	r4, [sp, #4]
  569b54:	e58d4000 	str	r4, [sp]
  569b58:	eb001de5 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  569b5c:	eaffffd8 	b	569ac4 <_ZN9Character16resumeFollowPathEv+0x98>
  569b60:	00000000 	.word	0x00000000
