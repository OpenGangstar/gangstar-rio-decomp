/* _ZN9Character31setDestinationFromAIDestinationEv
 * Character::setDestinationFromAIDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30325
 * Address: 0x00575b94  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 30325
 * Status: analysis listing
 */

00575b94 <_ZN9Character31setDestinationFromAIDestinationEv>:
  575b94:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  575b98:	e5906838 	ldr	r6, [r0, #2104]
  575b9c:	e24dd030 	sub	sp, sp, #48	; 0x30
  575ba0:	e1a07000 	mov	r7, r0
  575ba4:	e3560000 	cmp	r6, #0	; 0x0
  575ba8:	0a000017 	beq	575c0c <_ZN9Character31setDestinationFromAIDestinationEv+0x78>
  575bac:	e596304c 	ldr	r3, [r6, #76]
  575bb0:	e5d32020 	ldrb	r2, [r3, #32]
  575bb4:	e3520000 	cmp	r2, #0	; 0x0
  575bb8:	0a000015 	beq	575c14 <_ZN9Character31setDestinationFromAIDestinationEv+0x80>
  575bbc:	e5962024 	ldr	r2, [r6, #36]
  575bc0:	e3520000 	cmp	r2, #0	; 0x0
  575bc4:	0a000012 	beq	575c14 <_ZN9Character31setDestinationFromAIDestinationEv+0x80>
  575bc8:	e30038b8 	movw	r3, #2232	; 0x8b8
  575bcc:	e3a04c01 	mov	r4, #256	; 0x100
  575bd0:	e3a05000 	mov	r5, #0	; 0x0
  575bd4:	e18000d3 	ldrd	r0, [r0, r3]
  575bd8:	e0002004 	and	r2, r0, r4
  575bdc:	e0013005 	and	r3, r1, r5
  575be0:	e3520c01 	cmp	r2, #256	; 0x100
  575be4:	0a000023 	beq	575c78 <_ZN9Character31setDestinationFromAIDestinationEv+0xe4>
  575be8:	e1a02006 	mov	r2, r6
  575bec:	e1a00007 	mov	r0, r7
  575bf0:	e3e01001 	mvn	r1, #1	; 0x1
  575bf4:	eb007653 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  575bf8:	e1a00007 	mov	r0, r7
  575bfc:	e1a01006 	mov	r1, r6
  575c00:	eb00765f 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  575c04:	e3500000 	cmp	r0, #0	; 0x0
  575c08:	1a000032 	bne	575cd8 <_ZN9Character31setDestinationFromAIDestinationEv+0x144>
  575c0c:	e28dd030 	add	sp, sp, #48	; 0x30
  575c10:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  575c14:	e1c341d8 	ldrd	r4, [r3, #24]
  575c18:	e3a01000 	mov	r1, #0	; 0x0
  575c1c:	e3a00002 	mov	r0, #2	; 0x2
  575c20:	e0042000 	and	r2, r4, r0
  575c24:	e0053001 	and	r3, r5, r1
  575c28:	e1921003 	orrs	r1, r2, r3
  575c2c:	0a000002 	beq	575c3c <_ZN9Character31setDestinationFromAIDestinationEv+0xa8>
  575c30:	e5963024 	ldr	r3, [r6, #36]
  575c34:	e3530000 	cmp	r3, #0	; 0x0
  575c38:	0afffff3 	beq	575c0c <_ZN9Character31setDestinationFromAIDestinationEv+0x78>
  575c3c:	e28d400c 	add	r4, sp, #12	; 0xc
  575c40:	e1a01006 	mov	r1, r6
  575c44:	e1a00004 	mov	r0, r4
  575c48:	e5963000 	ldr	r3, [r6]
  575c4c:	e1a0e00f 	mov	lr, pc
  575c50:	e593f06c 	ldr	pc, [r3, #108]
  575c54:	e5972868 	ldr	r2, [r7, #2152]
  575c58:	e1a00007 	mov	r0, r7
  575c5c:	e1a01004 	mov	r1, r4
  575c60:	e3a03001 	mov	r3, #1	; 0x1
  575c64:	e3a0c000 	mov	ip, #0	; 0x0
  575c68:	e58dc004 	str	ip, [sp, #4]
  575c6c:	e58dc000 	str	ip, [sp]
  575c70:	ebffed9f 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  575c74:	eaffffe4 	b	575c0c <_ZN9Character31setDestinationFromAIDestinationEv+0x78>
  575c78:	e3530000 	cmp	r3, #0	; 0x0
  575c7c:	1affffd9 	bne	575be8 <_ZN9Character31setDestinationFromAIDestinationEv+0x54>
  575c80:	e3a02502 	mov	r2, #8388608	; 0x800000
  575c84:	e3a03000 	mov	r3, #0	; 0x0
  575c88:	e0004002 	and	r4, r0, r2
  575c8c:	e0015003 	and	r5, r1, r3
  575c90:	e3540502 	cmp	r4, #8388608	; 0x800000
  575c94:	1affffd3 	bne	575be8 <_ZN9Character31setDestinationFromAIDestinationEv+0x54>
  575c98:	e3550000 	cmp	r5, #0	; 0x0
  575c9c:	1affffd1 	bne	575be8 <_ZN9Character31setDestinationFromAIDestinationEv+0x54>
  575ca0:	e28d8024 	add	r8, sp, #36	; 0x24
  575ca4:	e1a01006 	mov	r1, r6
  575ca8:	e1a00008 	mov	r0, r8
  575cac:	e5963000 	ldr	r3, [r6]
  575cb0:	e1a0e00f 	mov	lr, pc
  575cb4:	e593f06c 	ldr	pc, [r3, #108]
  575cb8:	e5972868 	ldr	r2, [r7, #2152]
  575cbc:	e1a00007 	mov	r0, r7
  575cc0:	e1a01008 	mov	r1, r8
  575cc4:	e3a03001 	mov	r3, #1	; 0x1
  575cc8:	e58d5004 	str	r5, [sp, #4]
  575ccc:	e58d5000 	str	r5, [sp]
  575cd0:	ebffed87 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  575cd4:	eaffffcc 	b	575c0c <_ZN9Character31setDestinationFromAIDestinationEv+0x78>
  575cd8:	e1a00006 	mov	r0, r6
  575cdc:	e5971704 	ldr	r1, [r7, #1796]
  575ce0:	eb02d40a 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  575ce4:	e3500000 	cmp	r0, #0	; 0x0
  575ce8:	0affffc7 	beq	575c0c <_ZN9Character31setDestinationFromAIDestinationEv+0x78>
  575cec:	e28d4018 	add	r4, sp, #24	; 0x18
  575cf0:	e1a01006 	mov	r1, r6
  575cf4:	e1a00004 	mov	r0, r4
  575cf8:	e5972704 	ldr	r2, [r7, #1796]
  575cfc:	eb02d3bb 	bl	62abf0 <_ZNK7Vehicle15getDoorPositionEi>
  575d00:	eaffffd3 	b	575c54 <_ZN9Character31setDestinationFromAIDestinationEv+0xc0>
