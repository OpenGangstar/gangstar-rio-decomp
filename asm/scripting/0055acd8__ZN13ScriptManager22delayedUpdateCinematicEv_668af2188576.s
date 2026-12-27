/* _ZN13ScriptManager22delayedUpdateCinematicEv
 * ScriptManager::delayedUpdateCinematic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28257
 * Address: 0x0055acd8  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 28257
 * Status: analysis listing
 */

0055acd8 <_ZN13ScriptManager22delayedUpdateCinematicEv>:
  55acd8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55acdc:	e5d03023 	ldrb	r3, [r0, #35]
  55ace0:	e59f6108 	ldr	r6, [pc, #264]	; 55adf0 <_ZN13ScriptManager22delayedUpdateCinematicEv+0x118>
  55ace4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  55ace8:	e3530000 	cmp	r3, #0	; 0x0
  55acec:	e1a07000 	mov	r7, r0
  55acf0:	e08f6006 	add	r6, pc, r6
  55acf4:	0a00003b 	beq	55ade8 <_ZN13ScriptManager22delayedUpdateCinematicEv+0x110>
  55acf8:	e5900540 	ldr	r0, [r0, #1344]
  55acfc:	e3500000 	cmp	r0, #0	; 0x0
  55ad00:	0a000001 	beq	55ad0c <_ZN13ScriptManager22delayedUpdateCinematicEv+0x34>
  55ad04:	e3a01001 	mov	r1, #1	; 0x1
  55ad08:	eb04f7fc 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  55ad0c:	e59f80e0 	ldr	r8, [pc, #224]	; 55adf4 <_ZN13ScriptManager22delayedUpdateCinematicEv+0x11c>
  55ad10:	e306adb7 	movw	sl, #28087	; 0x6db7
  55ad14:	e34ba6db 	movt	sl, #46811	; 0xb6db
  55ad18:	e7963008 	ldr	r3, [r6, r8]
  55ad1c:	e5932004 	ldr	r2, [r3, #4]
  55ad20:	e5933000 	ldr	r3, [r3]
  55ad24:	e0632002 	rsb	r2, r3, r2
  55ad28:	e1a02142 	asr	r2, r2, #2
  55ad2c:	e002029a 	mul	r2, sl, r2
  55ad30:	e3520000 	cmp	r2, #0	; 0x0
  55ad34:	0a000024 	beq	55adcc <_ZN13ScriptManager22delayedUpdateCinematicEv+0xf4>
  55ad38:	e3a02000 	mov	r2, #0	; 0x0
  55ad3c:	e59fb0b4 	ldr	fp, [pc, #180]	; 55adf8 <_ZN13ScriptManager22delayedUpdateCinematicEv+0x120>
  55ad40:	e1a05002 	mov	r5, r2
  55ad44:	e1a09002 	mov	r9, r2
  55ad48:	ea000008 	b	55ad70 <_ZN13ScriptManager22delayedUpdateCinematicEv+0x98>
  55ad4c:	e7963008 	ldr	r3, [r6, r8]
  55ad50:	e1a02005 	mov	r2, r5
  55ad54:	e5931004 	ldr	r1, [r3, #4]
  55ad58:	e5933000 	ldr	r3, [r3]
  55ad5c:	e0631001 	rsb	r1, r3, r1
  55ad60:	e1a01141 	asr	r1, r1, #2
  55ad64:	e001019a 	mul	r1, sl, r1
  55ad68:	e1510005 	cmp	r1, r5
  55ad6c:	9a000016 	bls	55adcc <_ZN13ScriptManager22delayedUpdateCinematicEv+0xf4>
  55ad70:	e1a01282 	lsl	r1, r2, #5
  55ad74:	e2855001 	add	r5, r5, #1	; 0x1
  55ad78:	e0412102 	sub	r2, r1, r2, lsl #2
  55ad7c:	e0834002 	add	r4, r3, r2
  55ad80:	e7933002 	ldr	r3, [r3, r2]
  55ad84:	e2530000 	subs	r0, r3, #0	; 0x0
  55ad88:	0a000004 	beq	55ada0 <_ZN13ScriptManager22delayedUpdateCinematicEv+0xc8>
  55ad8c:	e5942008 	ldr	r2, [r4, #8]
  55ad90:	e5943004 	ldr	r3, [r4, #4]
  55ad94:	e5971540 	ldr	r1, [r7, #1344]
  55ad98:	e58d9000 	str	r9, [sp]
  55ad9c:	ebffd1a4 	bl	54f434 <_Z30RecursivelyCopyTransformationsPN6glitch5scene10ISceneNodeES2_S2_S2_b>
  55ada0:	e5943008 	ldr	r3, [r4, #8]
  55ada4:	e3530000 	cmp	r3, #0	; 0x0
  55ada8:	0affffe7 	beq	55ad4c <_ZN13ScriptManager22delayedUpdateCinematicEv+0x74>
  55adac:	e5d43019 	ldrb	r3, [r4, #25]
  55adb0:	e3530000 	cmp	r3, #0	; 0x0
  55adb4:	0affffe4 	beq	55ad4c <_ZN13ScriptManager22delayedUpdateCinematicEv+0x74>
  55adb8:	e796300b 	ldr	r3, [r6, fp]
  55adbc:	e5941000 	ldr	r1, [r4]
  55adc0:	e5930000 	ldr	r0, [r3]
  55adc4:	eb002270 	bl	56378c <_ZN9Character5DressEPN6glitch5scene10ISceneNodeE>
  55adc8:	eaffffdf 	b	55ad4c <_ZN13ScriptManager22delayedUpdateCinematicEv+0x74>
  55adcc:	e5970540 	ldr	r0, [r7, #1344]
  55add0:	e3500000 	cmp	r0, #0	; 0x0
  55add4:	0a000001 	beq	55ade0 <_ZN13ScriptManager22delayedUpdateCinematicEv+0x108>
  55add8:	e3a01001 	mov	r1, #1	; 0x1
  55addc:	eb04f7c7 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  55ade0:	e3a03000 	mov	r3, #0	; 0x0
  55ade4:	e5c73023 	strb	r3, [r7, #35]
  55ade8:	e28dd00c 	add	sp, sp, #12	; 0xc
  55adec:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  55adf0:	0092a7b4 	.word	0x0092a7b4
  55adf4:	00001984 	.word	0x00001984
  55adf8:	00003748 	.word	0x00003748
