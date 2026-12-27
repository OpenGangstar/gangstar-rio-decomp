/* _ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf
 * CameraManager::startPositionTransition(glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34140
 * Address: 0x00502a6c  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 34140
 * Status: analysis listing
 */

00502a6c <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf>:
  502a6c:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  502a70:	e5903004 	ldr	r3, [r0, #4]
  502a74:	e1a04000 	mov	r4, r0
  502a78:	e1a05001 	mov	r5, r1
  502a7c:	e1a00003 	mov	r0, r3
  502a80:	e1a06002 	mov	r6, r2
  502a84:	e5933000 	ldr	r3, [r3]
  502a88:	e1a0e00f 	mov	lr, pc
  502a8c:	e593f0a4 	ldr	pc, [r3, #164]
  502a90:	edd55a01 	flds	s11, [r5, #4]
  502a94:	ed955a00 	flds	s10, [r5]
  502a98:	e594301c 	ldr	r3, [r4, #28]
  502a9c:	e5933004 	ldr	r3, [r3, #4]
  502aa0:	edd07a01 	flds	s15, [r0, #4]
  502aa4:	ee776ae5 	fsubs	s13, s15, s11
  502aa8:	ed907a00 	flds	s14, [r0]
  502aac:	ed906a02 	flds	s12, [r0, #8]
  502ab0:	ee666aa6 	fmuls	s13, s13, s13
  502ab4:	ee774a45 	fsubs	s9, s14, s10
  502ab8:	ee446aa4 	fmacs	s13, s9, s9
  502abc:	eddf4a2b 	flds	s9, [pc, #172]
  502ac0:	eef46ae4 	fcmpes	s13, s9
  502ac4:	eef1fa10 	fmstat
  502ac8:	da000005 	ble	502ae4 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x78>
  502acc:	e3530000 	cmp	r3, #0	; 0x0
  502ad0:	0a000003 	beq	502ae4 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x78>
  502ad4:	e593204c 	ldr	r2, [r3, #76]
  502ad8:	e5922010 	ldr	r2, [r2, #16]
  502adc:	e352000d 	cmp	r2, #13	; 0xd
  502ae0:	0a000011 	beq	502b2c <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0xc0>
  502ae4:	eddf4a22 	flds	s9, [pc, #136]
  502ae8:	edd56a02 	flds	s13, [r5, #8]
  502aec:	e3a03001 	mov	r3, #1	; 0x1
  502af0:	edc47a15 	fsts	s15, [r4, #84]
  502af4:	edc47a0f 	fsts	s15, [r4, #60]
  502af8:	ed847a14 	fsts	s14, [r4, #80]
  502afc:	eddf7a1c 	flds	s15, [pc, #112]
  502b00:	ed846a16 	fsts	s12, [r4, #88]
  502b04:	ed845a11 	fsts	s10, [r4, #68]
  502b08:	edc45a12 	fsts	s11, [r4, #72]
  502b0c:	edc46a13 	fsts	s13, [r4, #76]
  502b10:	edc44a1a 	fsts	s9, [r4, #104]
  502b14:	ed847a0e 	fsts	s14, [r4, #56]
  502b18:	ed846a10 	fsts	s12, [r4, #64]
  502b1c:	e5c43064 	strb	r3, [r4, #100]
  502b20:	edc47a17 	fsts	s15, [r4, #92]
  502b24:	e5843060 	str	r3, [r4, #96]
  502b28:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  502b2c:	e5932884 	ldr	r2, [r3, #2180]
  502b30:	e3520000 	cmp	r2, #0	; 0x0
  502b34:	0a000007 	beq	502b58 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0xec>
  502b38:	e30028b8 	movw	r2, #2232	; 0x8b8
  502b3c:	e3a00c01 	mov	r0, #256	; 0x100
  502b40:	e3a01000 	mov	r1, #0	; 0x0
  502b44:	e18380d2 	ldrd	r8, [r3, r2]
  502b48:	e0082000 	and	r2, r8, r0
  502b4c:	e0093001 	and	r3, r9, r1
  502b50:	e3520c01 	cmp	r2, #256	; 0x100
  502b54:	0a000001 	beq	502b60 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0xf4>
  502b58:	ee046a90 	fmsr	s9, r6
  502b5c:	eaffffe1 	b	502ae8 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x7c>
  502b60:	e3530000 	cmp	r3, #0	; 0x0
  502b64:	0affffde 	beq	502ae4 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x78>
  502b68:	ee046a90 	fmsr	s9, r6
  502b6c:	eaffffdd 	b	502ae8 <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf+0x7c>
  502b70:	461c4000 	.word	0x461c4000
  502b74:	00000000 	.word	0x00000000
