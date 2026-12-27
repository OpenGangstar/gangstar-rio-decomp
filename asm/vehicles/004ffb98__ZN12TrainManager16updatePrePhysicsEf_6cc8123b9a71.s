/* _ZN12TrainManager16updatePrePhysicsEf
 * TrainManager::updatePrePhysics(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36172
 * Address: 0x004ffb98  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36172
 * Status: analysis listing
 */

004ffb98 <_ZN12TrainManager16updatePrePhysicsEf>:
  4ffb98:	e59f31a8 	ldr	r3, [pc, #424]	; 4ffd48 <_ZN12TrainManager16updatePrePhysicsEf+0x1b0>
  4ffb9c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ffba0:	ed2d8b02 	vstmdb	sp!, {d8}
  4ffba4:	e79f3003 	ldr	r3, [pc, r3]
  4ffba8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4ffbac:	e1a07000 	mov	r7, r0
  4ffbb0:	e5d33000 	ldrb	r3, [r3]
  4ffbb4:	e1a0b001 	mov	fp, r1
  4ffbb8:	e3530000 	cmp	r3, #0	; 0x0
  4ffbbc:	0a00004a 	beq	4ffcec <_ZN12TrainManager16updatePrePhysicsEf+0x154>
  4ffbc0:	e8901008 	ldm	r0, {r3, ip}
  4ffbc4:	e1a01003 	mov	r1, r3
  4ffbc8:	e063200c 	rsb	r2, r3, ip
  4ffbcc:	e1b02122 	lsrs	r2, r2, #2
  4ffbd0:	0a000045 	beq	4ffcec <_ZN12TrainManager16updatePrePhysicsEf+0x154>
  4ffbd4:	e3a09000 	mov	r9, #0	; 0x0
  4ffbd8:	e1a00003 	mov	r0, r3
  4ffbdc:	e28da00c 	add	sl, sp, #12	; 0xc
  4ffbe0:	e1a0800d 	mov	r8, sp
  4ffbe4:	e7902109 	ldr	r2, [r0, r9, lsl #2]
  4ffbe8:	ed9f8a55 	flds	s16, [pc, #340]
  4ffbec:	e1a06109 	lsl	r6, r9, #2
  4ffbf0:	e3520000 	cmp	r2, #0	; 0x0
  4ffbf4:	0a000037 	beq	4ffcd8 <_ZN12TrainManager16updatePrePhysicsEf+0x140>
  4ffbf8:	e7912109 	ldr	r2, [r1, r9, lsl #2]
  4ffbfc:	e59200a4 	ldr	r0, [r2, #164]
  4ffc00:	e59220a8 	ldr	r2, [r2, #168]
  4ffc04:	e0602002 	rsb	r2, r0, r2
  4ffc08:	e3520017 	cmp	r2, #23	; 0x17
  4ffc0c:	da000031 	ble	4ffcd8 <_ZN12TrainManager16updatePrePhysicsEf+0x140>
  4ffc10:	e3a05000 	mov	r5, #0	; 0x0
  4ffc14:	e1a01005 	mov	r1, r5
  4ffc18:	ed8d8a03 	fsts	s16, [sp, #12]
  4ffc1c:	ed8d8a04 	fsts	s16, [sp, #16]
  4ffc20:	e1a0200a 	mov	r2, sl
  4ffc24:	ed8d8a05 	fsts	s16, [sp, #20]
  4ffc28:	ed8d8a00 	fsts	s16, [sp]
  4ffc2c:	ed8d8a01 	fsts	s16, [sp, #4]
  4ffc30:	ed8d8a02 	fsts	s16, [sp, #8]
  4ffc34:	e7930006 	ldr	r0, [r3, r6]
  4ffc38:	e7c7401f 	bfc	r4, #0, #8
  4ffc3c:	ebfebc9a 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4ffc40:	e5973000 	ldr	r3, [r7]
  4ffc44:	e7cf441f 	bfc	r4, #8, #8
  4ffc48:	e2855001 	add	r5, r5, #1	; 0x1
  4ffc4c:	e38448ff 	orr	r4, r4, #16711680	; 0xff0000
  4ffc50:	e1a01005 	mov	r1, r5
  4ffc54:	e7930006 	ldr	r0, [r3, r6]
  4ffc58:	e1a0200d 	mov	r2, sp
  4ffc5c:	e38444ff 	orr	r4, r4, #-16777216	; 0xff000000
  4ffc60:	ebfebc91 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4ffc64:	e1a0000a 	mov	r0, sl
  4ffc68:	e1a0100d 	mov	r1, sp
  4ffc6c:	e1a02004 	mov	r2, r4
  4ffc70:	ebfacde3 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  4ffc74:	e5973000 	ldr	r3, [r7]
  4ffc78:	e1a00003 	mov	r0, r3
  4ffc7c:	e7931006 	ldr	r1, [r3, r6]
  4ffc80:	e59120a4 	ldr	r2, [r1, #164]
  4ffc84:	e59110a8 	ldr	r1, [r1, #168]
  4ffc88:	e0622001 	rsb	r2, r2, r1
  4ffc8c:	e1a02142 	asr	r2, r2, #2
  4ffc90:	e0821102 	add	r1, r2, r2, lsl #2
  4ffc94:	e0811201 	add	r1, r1, r1, lsl #4
  4ffc98:	e0811401 	add	r1, r1, r1, lsl #8
  4ffc9c:	e0811801 	add	r1, r1, r1, lsl #16
  4ffca0:	e0822081 	add	r2, r2, r1, lsl #1
  4ffca4:	e2422001 	sub	r2, r2, #1	; 0x1
  4ffca8:	e1520005 	cmp	r2, r5
  4ffcac:	caffffd8 	bgt	4ffc14 <_ZN12TrainManager16updatePrePhysicsEf+0x7c>
  4ffcb0:	e597c004 	ldr	ip, [r7, #4]
  4ffcb4:	e2899001 	add	r9, r9, #1	; 0x1
  4ffcb8:	e060200c 	rsb	r2, r0, ip
  4ffcbc:	e1590142 	cmp	r9, r2, asr #2
  4ffcc0:	2a000009 	bcs	4ffcec <_ZN12TrainManager16updatePrePhysicsEf+0x154>
  4ffcc4:	e7902109 	ldr	r2, [r0, r9, lsl #2]
  4ffcc8:	e1a01000 	mov	r1, r0
  4ffccc:	e1a06109 	lsl	r6, r9, #2
  4ffcd0:	e3520000 	cmp	r2, #0	; 0x0
  4ffcd4:	1affffc7 	bne	4ffbf8 <_ZN12TrainManager16updatePrePhysicsEf+0x60>
  4ffcd8:	e1a00001 	mov	r0, r1
  4ffcdc:	e2899001 	add	r9, r9, #1	; 0x1
  4ffce0:	e060200c 	rsb	r2, r0, ip
  4ffce4:	e1590142 	cmp	r9, r2, asr #2
  4ffce8:	3afffff5 	bcc	4ffcc4 <_ZN12TrainManager16updatePrePhysicsEf+0x12c>
  4ffcec:	e597400c 	ldr	r4, [r7, #12]
  4ffcf0:	ea000001 	b	4ffcfc <_ZN12TrainManager16updatePrePhysicsEf+0x164>
  4ffcf4:	e4940004 	ldr	r0, [r4], #4
  4ffcf8:	ebfff433 	bl	4fcdcc <_ZN9EngineCar16updateVisibilityEv>
  4ffcfc:	e5973010 	ldr	r3, [r7, #16]
  4ffd00:	e1540003 	cmp	r4, r3
  4ffd04:	1afffffa 	bne	4ffcf4 <_ZN12TrainManager16updatePrePhysicsEf+0x15c>
  4ffd08:	e59f303c 	ldr	r3, [pc, #60]	; 4ffd4c <_ZN12TrainManager16updatePrePhysicsEf+0x1b4>
  4ffd0c:	e79f3003 	ldr	r3, [pc, r3]
  4ffd10:	e5d33000 	ldrb	r3, [r3]
  4ffd14:	e3530000 	cmp	r3, #0	; 0x0
  4ffd18:	0a000006 	beq	4ffd38 <_ZN12TrainManager16updatePrePhysicsEf+0x1a0>
  4ffd1c:	e5973028 	ldr	r3, [r7, #40]
  4ffd20:	e3530000 	cmp	r3, #0	; 0x0
  4ffd24:	ba000003 	blt	4ffd38 <_ZN12TrainManager16updatePrePhysicsEf+0x1a0>
  4ffd28:	e597200c 	ldr	r2, [r7, #12]
  4ffd2c:	e1a0100b 	mov	r1, fp
  4ffd30:	e7920103 	ldr	r0, [r2, r3, lsl #2]
  4ffd34:	ebfff161 	bl	4fc2c0 <_ZN9EngineCar9MoveTrainEf>
  4ffd38:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4ffd3c:	ecbd8b02 	vldmia	sp!, {d8}
  4ffd40:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ffd44:	00000000 	.word	0x00000000
  4ffd48:	00986a2c 	.word	0x00986a2c
  4ffd4c:	00985f58 	.word	0x00985f58
