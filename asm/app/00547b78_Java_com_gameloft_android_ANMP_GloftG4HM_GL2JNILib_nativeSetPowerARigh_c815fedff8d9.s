/* Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick
 * Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10408
 * Address: 0x00547b78  Size: 0x1d0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: JNI entry point of the game library class
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10408
 * Status: analysis listing
 */

00547b78 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick>:
  547b78:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  547b7c:	ed2d8b02 	vstmdb	sp!, {d8}
  547b80:	e24dd014 	sub	sp, sp, #20	; 0x14
  547b84:	e1a05002 	mov	r5, r2
  547b88:	e1a06003 	mov	r6, r3
  547b8c:	ebf8b5ea 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547b90:	e59f41a4 	ldr	r4, [pc, #420]	; 547d3c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0x1c4>
  547b94:	e08f4004 	add	r4, pc, r4
  547b98:	e5805010 	str	r5, [r0, #16]
  547b9c:	ebf8b5e6 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547ba0:	e5806014 	str	r6, [r0, #20]
  547ba4:	ebf8b5e4 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547ba8:	edd07a04 	flds	s15, [r0, #16]
  547bac:	eef57a40 	fcmpzs	s15
  547bb0:	eef1fa10 	fmstat
  547bb4:	0a00001e 	beq	547c34 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0xbc>
  547bb8:	e59f3180 	ldr	r3, [pc, #384]	; 547d40 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0x1c8>
  547bbc:	e7943003 	ldr	r3, [r4, r3]
  547bc0:	e5d35000 	ldrb	r5, [r3]
  547bc4:	e3550000 	cmp	r5, #0	; 0x0
  547bc8:	0a000044 	beq	547ce0 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0x168>
  547bcc:	ebf8b5da 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547bd0:	ebf8b5e0 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  547bd4:	e3a01000 	mov	r1, #0	; 0x0
  547bd8:	eb0f004d 	bl	907d14 <_ZN3glf12InputManager10GetGamepadEj>
  547bdc:	e1a05000 	mov	r5, r0
  547be0:	ebf8b5d5 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547be4:	ed908a04 	flds	s16, [r0, #16]
  547be8:	ebf8b5d3 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547bec:	e3a01000 	mov	r1, #0	; 0x0
  547bf0:	ed8d8a00 	fsts	s16, [sp]
  547bf4:	e3a020da 	mov	r2, #218	; 0xda
  547bf8:	e1a03001 	mov	r3, r1
  547bfc:	e3a0c001 	mov	ip, #1	; 0x1
  547c00:	edd07a05 	flds	s15, [r0, #20]
  547c04:	e1a00005 	mov	r0, r5
  547c08:	edcd7a01 	fsts	s15, [sp, #4]
  547c0c:	e58dc008 	str	ip, [sp, #8]
  547c10:	eb0efb04 	bl	906828 <_ZN3glf7Gamepad15RaiseTouchEventEiNS_14InputEventTypeEjffb>
  547c14:	ebf8b5c8 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547c18:	edd07a04 	flds	s15, [r0, #16]
  547c1c:	eef57a40 	fcmpzs	s15
  547c20:	eef1fa10 	fmstat
  547c24:	0a00000c 	beq	547c5c <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0xe4>
  547c28:	e28dd014 	add	sp, sp, #20	; 0x14
  547c2c:	ecbd8b02 	vldmia	sp!, {d8}
  547c30:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  547c34:	ebf8b5c0 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547c38:	edd07a05 	flds	s15, [r0, #20]
  547c3c:	eef57a40 	fcmpzs	s15
  547c40:	eef1fa10 	fmstat
  547c44:	1affffdb 	bne	547bb8 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0x40>
  547c48:	ebf8b5bb 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547c4c:	edd07a04 	flds	s15, [r0, #16]
  547c50:	eef57a40 	fcmpzs	s15
  547c54:	eef1fa10 	fmstat
  547c58:	1afffff2 	bne	547c28 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0xb0>
  547c5c:	ebf8b5b6 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547c60:	edd07a05 	flds	s15, [r0, #20]
  547c64:	eef57a40 	fcmpzs	s15
  547c68:	eef1fa10 	fmstat
  547c6c:	1affffed 	bne	547c28 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0xb0>
  547c70:	e59f30cc 	ldr	r3, [pc, #204]	; 547d44 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0x1cc>
  547c74:	e7943003 	ldr	r3, [r4, r3]
  547c78:	e5d35000 	ldrb	r5, [r3]
  547c7c:	e3550000 	cmp	r5, #0	; 0x0
  547c80:	1affffe8 	bne	547c28 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0xb0>
  547c84:	e3a06001 	mov	r6, #1	; 0x1
  547c88:	e5c36000 	strb	r6, [r3]
  547c8c:	ebf8b5aa 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547c90:	ebf8b5b0 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  547c94:	e1a01005 	mov	r1, r5
  547c98:	eb0f001d 	bl	907d14 <_ZN3glf12InputManager10GetGamepadEj>
  547c9c:	e1a07000 	mov	r7, r0
  547ca0:	ebf8b5a5 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547ca4:	ed908a04 	flds	s16, [r0, #16]
  547ca8:	ebf8b5a3 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547cac:	ed8d8a00 	fsts	s16, [sp]
  547cb0:	e1a03005 	mov	r3, r5
  547cb4:	e1a01005 	mov	r1, r5
  547cb8:	e3a020db 	mov	r2, #219	; 0xdb
  547cbc:	edd07a05 	flds	s15, [r0, #20]
  547cc0:	e1a00007 	mov	r0, r7
  547cc4:	edcd7a01 	fsts	s15, [sp, #4]
  547cc8:	e58d6008 	str	r6, [sp, #8]
  547ccc:	eb0efad5 	bl	906828 <_ZN3glf7Gamepad15RaiseTouchEventEiNS_14InputEventTypeEjffb>
  547cd0:	e59f3068 	ldr	r3, [pc, #104]	; 547d40 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0x1c8>
  547cd4:	e7943003 	ldr	r3, [r4, r3]
  547cd8:	e5c35000 	strb	r5, [r3]
  547cdc:	eaffffd1 	b	547c28 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0xb0>
  547ce0:	e3a06001 	mov	r6, #1	; 0x1
  547ce4:	e5c36000 	strb	r6, [r3]
  547ce8:	ebf8b593 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547cec:	ebf8b599 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  547cf0:	e1a01005 	mov	r1, r5
  547cf4:	eb0f0006 	bl	907d14 <_ZN3glf12InputManager10GetGamepadEj>
  547cf8:	e1a07000 	mov	r7, r0
  547cfc:	ebf8b58e 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547d00:	ed908a04 	flds	s16, [r0, #16]
  547d04:	ebf8b58c 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  547d08:	ed8d8a00 	fsts	s16, [sp]
  547d0c:	e1a03005 	mov	r3, r5
  547d10:	e1a01005 	mov	r1, r5
  547d14:	e3a020d9 	mov	r2, #217	; 0xd9
  547d18:	edd07a05 	flds	s15, [r0, #20]
  547d1c:	e1a00007 	mov	r0, r7
  547d20:	edcd7a01 	fsts	s15, [sp, #4]
  547d24:	e58d6008 	str	r6, [sp, #8]
  547d28:	eb0efabe 	bl	906828 <_ZN3glf7Gamepad15RaiseTouchEventEiNS_14InputEventTypeEjffb>
  547d2c:	e59f3010 	ldr	r3, [pc, #16]	; 547d44 <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0x1cc>
  547d30:	e7943003 	ldr	r3, [r4, r3]
  547d34:	e5c35000 	strb	r5, [r3]
  547d38:	eaffffa3 	b	547bcc <Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick+0x54>
  547d3c:	0093d910 	.word	0x0093d910
  547d40:	000035e8 	.word	0x000035e8
  547d44:	0000338c 	.word	0x0000338c
