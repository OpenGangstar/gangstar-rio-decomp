/* _ZN10Checkpoint6UpdateEi
 * Checkpoint::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28637
 * Address: 0x00486a94  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28637
 * Status: analysis listing
 */

00486a94 <_ZN10Checkpoint6UpdateEi>:
  486a94:	e92d4070 	push	{r4, r5, r6, lr}
  486a98:	e5d03096 	ldrb	r3, [r0, #150]
  486a9c:	e24dd018 	sub	sp, sp, #24	; 0x18
  486aa0:	e1a04000 	mov	r4, r0
  486aa4:	e3530000 	cmp	r3, #0	; 0x0
  486aa8:	e1a05001 	mov	r5, r1
  486aac:	1a000001 	bne	486ab8 <_ZN10Checkpoint6UpdateEi+0x24>
  486ab0:	e28dd018 	add	sp, sp, #24	; 0x18
  486ab4:	e8bd8070 	pop	{r4, r5, r6, pc}
  486ab8:	ebfc2858 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  486abc:	e5d035a8 	ldrb	r3, [r0, #1448]
  486ac0:	e3530000 	cmp	r3, #0	; 0x0
  486ac4:	1a000004 	bne	486adc <_ZN10Checkpoint6UpdateEi+0x48>
  486ac8:	e59f30e0 	ldr	r3, [pc, #224]	; 486bb0 <_ZN10Checkpoint6UpdateEi+0x11c>
  486acc:	e79f3003 	ldr	r3, [pc, r3]
  486ad0:	e5d33000 	ldrb	r3, [r3]
  486ad4:	e3530000 	cmp	r3, #0	; 0x0
  486ad8:	0a000007 	beq	486afc <_ZN10Checkpoint6UpdateEi+0x68>
  486adc:	e5943008 	ldr	r3, [r4, #8]
  486ae0:	e3130002 	tst	r3, #2	; 0x2
  486ae4:	0afffff1 	beq	486ab0 <_ZN10Checkpoint6UpdateEi+0x1c>
  486ae8:	e1a00004 	mov	r0, r4
  486aec:	e5943000 	ldr	r3, [r4]
  486af0:	e1a0e00f 	mov	lr, pc
  486af4:	e593f108 	ldr	pc, [r3, #264]
  486af8:	eaffffec 	b	486ab0 <_ZN10Checkpoint6UpdateEi+0x1c>
  486afc:	e28d000c 	add	r0, sp, #12	; 0xc
  486b00:	e1a01004 	mov	r1, r4
  486b04:	e5943000 	ldr	r3, [r4]
  486b08:	e1a0600d 	mov	r6, sp
  486b0c:	e1a0e00f 	mov	lr, pc
  486b10:	e593f06c 	ldr	pc, [r3, #108]
  486b14:	e1a01004 	mov	r1, r4
  486b18:	e5943000 	ldr	r3, [r4]
  486b1c:	e1a0000d 	mov	r0, sp
  486b20:	e1a0e00f 	mov	lr, pc
  486b24:	e593f06c 	ldr	pc, [r3, #108]
  486b28:	eb01ea9d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  486b2c:	eb01f521 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  486b30:	e5903000 	ldr	r3, [r0]
  486b34:	e1a0e00f 	mov	lr, pc
  486b38:	e593f0a4 	ldr	pc, [r3, #164]
  486b3c:	e1a01000 	mov	r1, r0
  486b40:	e1a0000d 	mov	r0, sp
  486b44:	ebfdb8a1 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  486b48:	e5943008 	ldr	r3, [r4, #8]
  486b4c:	e3130002 	tst	r3, #2	; 0x2
  486b50:	ee070a90 	fmsr	s15, r0
  486b54:	1a00000b 	bne	486b88 <_ZN10Checkpoint6UpdateEi+0xf4>
  486b58:	ed9f7a13 	flds	s14, [pc, #76]
  486b5c:	eef47ac7 	fcmpes	s15, s14
  486b60:	eef1fa10 	fmstat
  486b64:	8a000003 	bhi	486b78 <_ZN10Checkpoint6UpdateEi+0xe4>
  486b68:	e5943000 	ldr	r3, [r4]
  486b6c:	e1a00004 	mov	r0, r4
  486b70:	e1a0e00f 	mov	lr, pc
  486b74:	e593f104 	ldr	pc, [r3, #260]
  486b78:	e1a00004 	mov	r0, r4
  486b7c:	e1a01005 	mov	r1, r5
  486b80:	ebfd14a2 	bl	3cbe10 <_ZN11LevelObject6UpdateEi>
  486b84:	eaffffc9 	b	486ab0 <_ZN10Checkpoint6UpdateEi+0x1c>
  486b88:	ed9f7a07 	flds	s14, [pc, #28]
  486b8c:	eef47ac7 	fcmpes	s15, s14
  486b90:	eef1fa10 	fmstat
  486b94:	dafffff7 	ble	486b78 <_ZN10Checkpoint6UpdateEi+0xe4>
  486b98:	e5943000 	ldr	r3, [r4]
  486b9c:	e1a00004 	mov	r0, r4
  486ba0:	e1a0e00f 	mov	lr, pc
  486ba4:	e593f108 	ldr	pc, [r3, #264]
  486ba8:	eafffff2 	b	486b78 <_ZN10Checkpoint6UpdateEi+0xe4>
  486bac:	4dbebc20 	.word	0x4dbebc20
  486bb0:	00a02824 	.word	0x00a02824
