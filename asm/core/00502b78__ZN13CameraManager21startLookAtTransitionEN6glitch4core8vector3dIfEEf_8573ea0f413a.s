/* _ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf
 * CameraManager::startLookAtTransition(glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26886
 * Address: 0x00502b78  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 26886
 * Status: analysis listing
 */

00502b78 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf>:
  502b78:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  502b7c:	e5903004 	ldr	r3, [r0, #4]
  502b80:	e1a04000 	mov	r4, r0
  502b84:	e1a05001 	mov	r5, r1
  502b88:	e1a00003 	mov	r0, r3
  502b8c:	e1a06002 	mov	r6, r2
  502b90:	e5933000 	ldr	r3, [r3]
  502b94:	e1a0e00f 	mov	lr, pc
  502b98:	e593f104 	ldr	pc, [r3, #260]
  502b9c:	edd55a01 	flds	s11, [r5, #4]
  502ba0:	ed955a00 	flds	s10, [r5]
  502ba4:	e594301c 	ldr	r3, [r4, #28]
  502ba8:	e5933004 	ldr	r3, [r3, #4]
  502bac:	edd07a01 	flds	s15, [r0, #4]
  502bb0:	ee776ae5 	fsubs	s13, s15, s11
  502bb4:	ed907a00 	flds	s14, [r0]
  502bb8:	ed906a02 	flds	s12, [r0, #8]
  502bbc:	ee666aa6 	fmuls	s13, s13, s13
  502bc0:	ee774a45 	fsubs	s9, s14, s10
  502bc4:	ee446aa4 	fmacs	s13, s9, s9
  502bc8:	eddf4a2b 	flds	s9, [pc, #172]
  502bcc:	eef46ae4 	fcmpes	s13, s9
  502bd0:	eef1fa10 	fmstat
  502bd4:	da000005 	ble	502bf0 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x78>
  502bd8:	e3530000 	cmp	r3, #0	; 0x0
  502bdc:	0a000003 	beq	502bf0 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x78>
  502be0:	e593204c 	ldr	r2, [r3, #76]
  502be4:	e5922010 	ldr	r2, [r2, #16]
  502be8:	e352000d 	cmp	r2, #13	; 0xd
  502bec:	0a000011 	beq	502c38 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0xc0>
  502bf0:	eddf4a22 	flds	s9, [pc, #136]
  502bf4:	edd56a02 	flds	s13, [r5, #8]
  502bf8:	e3a03001 	mov	r3, #1	; 0x1
  502bfc:	edc47a22 	fsts	s15, [r4, #136]
  502c00:	edc47a1c 	fsts	s15, [r4, #112]
  502c04:	ed847a21 	fsts	s14, [r4, #132]
  502c08:	eddf7a1c 	flds	s15, [pc, #112]
  502c0c:	ed846a23 	fsts	s12, [r4, #140]
  502c10:	ed845a1e 	fsts	s10, [r4, #120]
  502c14:	edc45a1f 	fsts	s11, [r4, #124]
  502c18:	edc46a20 	fsts	s13, [r4, #128]
  502c1c:	edc44a27 	fsts	s9, [r4, #156]
  502c20:	ed847a1b 	fsts	s14, [r4, #108]
  502c24:	ed846a1d 	fsts	s12, [r4, #116]
  502c28:	e5c43098 	strb	r3, [r4, #152]
  502c2c:	edc47a24 	fsts	s15, [r4, #144]
  502c30:	e5843094 	str	r3, [r4, #148]
  502c34:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  502c38:	e5932884 	ldr	r2, [r3, #2180]
  502c3c:	e3520000 	cmp	r2, #0	; 0x0
  502c40:	0a000007 	beq	502c64 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0xec>
  502c44:	e30028b8 	movw	r2, #2232	; 0x8b8
  502c48:	e3a00c01 	mov	r0, #256	; 0x100
  502c4c:	e3a01000 	mov	r1, #0	; 0x0
  502c50:	e18380d2 	ldrd	r8, [r3, r2]
  502c54:	e0082000 	and	r2, r8, r0
  502c58:	e0093001 	and	r3, r9, r1
  502c5c:	e3520c01 	cmp	r2, #256	; 0x100
  502c60:	0a000001 	beq	502c6c <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0xf4>
  502c64:	ee046a90 	fmsr	s9, r6
  502c68:	eaffffe1 	b	502bf4 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x7c>
  502c6c:	e3530000 	cmp	r3, #0	; 0x0
  502c70:	0affffde 	beq	502bf0 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x78>
  502c74:	ee046a90 	fmsr	s9, r6
  502c78:	eaffffdd 	b	502bf4 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf+0x7c>
  502c7c:	461c4000 	.word	0x461c4000
  502c80:	00000000 	.word	0x00000000
