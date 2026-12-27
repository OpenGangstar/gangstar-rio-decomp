/* _ZN11Application6UpdateEv
 * Application::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17664
 * Address: 0x00397b0c  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 17664
 * Status: analysis listing
 */

00397b0c <_ZN11Application6UpdateEv>:
  397b0c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  397b10:	e1a05000 	mov	r5, r0
  397b14:	ebffe4f0 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  397b18:	e59f4178 	ldr	r4, [pc, #376]	; 397c98 <_ZN11Application6UpdateEv+0x18c>
  397b1c:	e08f4004 	add	r4, pc, r4
  397b20:	e5902010 	ldr	r2, [r0, #16]
  397b24:	e5903014 	ldr	r3, [r0, #20]
  397b28:	e0622003 	rsb	r2, r2, r3
  397b2c:	e1b02122 	lsrs	r2, r2, #2
  397b30:	0a000013 	beq	397b84 <_ZN11Application6UpdateEv+0x78>
  397b34:	e5133004 	ldr	r3, [r3, #-4]
  397b38:	e3530000 	cmp	r3, #0	; 0x0
  397b3c:	0a000010 	beq	397b84 <_ZN11Application6UpdateEv+0x78>
  397b40:	e1a00003 	mov	r0, r3
  397b44:	e5933000 	ldr	r3, [r3]
  397b48:	e1a0e00f 	mov	lr, pc
  397b4c:	e593f008 	ldr	pc, [r3, #8]
  397b50:	e3500000 	cmp	r0, #0	; 0x0
  397b54:	0a00000a 	beq	397b84 <_ZN11Application6UpdateEv+0x78>
  397b58:	e59f213c 	ldr	r2, [pc, #316]	; 397c9c <_ZN11Application6UpdateEv+0x190>
  397b5c:	e7943002 	ldr	r3, [r4, r2]
  397b60:	e1500003 	cmp	r0, r3
  397b64:	1a000003 	bne	397b78 <_ZN11Application6UpdateEv+0x6c>
  397b68:	ea000032 	b	397c38 <_ZN11Application6UpdateEv+0x12c>
  397b6c:	e7943002 	ldr	r3, [r4, r2]
  397b70:	e1500003 	cmp	r0, r3
  397b74:	0a00002f 	beq	397c38 <_ZN11Application6UpdateEv+0x12c>
  397b78:	e5900004 	ldr	r0, [r0, #4]
  397b7c:	e3500000 	cmp	r0, #0	; 0x0
  397b80:	1afffff9 	bne	397b6c <_ZN11Application6UpdateEv+0x60>
  397b84:	e1a00005 	mov	r0, r5
  397b88:	eb001fc6 	bl	39faa8 <_ZNK11Application21GetOrientationSettingEv>
  397b8c:	e3500001 	cmp	r0, #1	; 0x1
  397b90:	0a00003e 	beq	397c90 <_ZN11Application6UpdateEv+0x184>
  397b94:	e1a00005 	mov	r0, r5
  397b98:	ebffe764 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  397b9c:	e3500000 	cmp	r0, #0	; 0x0
  397ba0:	1a00002a 	bne	397c50 <_ZN11Application6UpdateEv+0x144>
  397ba4:	e59f30f4 	ldr	r3, [pc, #244]	; 397ca0 <_ZN11Application6UpdateEv+0x194>
  397ba8:	e7946003 	ldr	r6, [r4, r3]
  397bac:	e5d63000 	ldrb	r3, [r6]
  397bb0:	e3530000 	cmp	r3, #0	; 0x0
  397bb4:	0a000003 	beq	397bc8 <_ZN11Application6UpdateEv+0xbc>
  397bb8:	e1a00005 	mov	r0, r5
  397bbc:	eb000b4a 	bl	39a8ec <_ZN11Application8PostInitEv>
  397bc0:	e3a03000 	mov	r3, #0	; 0x0
  397bc4:	e5c63000 	strb	r3, [r6]
  397bc8:	e59f30d4 	ldr	r3, [pc, #212]	; 397ca4 <_ZN11Application6UpdateEv+0x198>
  397bcc:	e3076abc 	movw	r6, #31420	; 0x7abc
  397bd0:	e3406001 	movt	r6, #1	; 0x1
  397bd4:	e7947003 	ldr	r7, [r4, r3]
  397bd8:	e5973000 	ldr	r3, [r7]
  397bdc:	e7933006 	ldr	r3, [r3, r6]
  397be0:	e593301c 	ldr	r3, [r3, #28]
  397be4:	e1a00003 	mov	r0, r3
  397be8:	e5933000 	ldr	r3, [r3]
  397bec:	e1a0e00f 	mov	lr, pc
  397bf0:	e593f010 	ldr	pc, [r3, #16]
  397bf4:	e1a08000 	mov	r8, r0
  397bf8:	e1a00005 	mov	r0, r5
  397bfc:	eb00002d 	bl	397cb8 <_ZN11Application16UpdateAfterMovieEv>
  397c00:	e5973000 	ldr	r3, [r7]
  397c04:	e7933006 	ldr	r3, [r3, r6]
  397c08:	e593301c 	ldr	r3, [r3, #28]
  397c0c:	e1a00003 	mov	r0, r3
  397c10:	e5933000 	ldr	r3, [r3]
  397c14:	e1a0e00f 	mov	lr, pc
  397c18:	e593f010 	ldr	pc, [r3, #16]
  397c1c:	e59f3084 	ldr	r3, [pc, #132]	; 397ca8 <_ZN11Application6UpdateEv+0x19c>
  397c20:	e7943003 	ldr	r3, [r4, r3]
  397c24:	e5932000 	ldr	r2, [r3]
  397c28:	e0802002 	add	r2, r0, r2
  397c2c:	e0688002 	rsb	r8, r8, r2
  397c30:	e5838000 	str	r8, [r3]
  397c34:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  397c38:	e1a00005 	mov	r0, r5
  397c3c:	eb001f99 	bl	39faa8 <_ZNK11Application21GetOrientationSettingEv>
  397c40:	e3500001 	cmp	r0, #1	; 0x1
  397c44:	1affffd2 	bne	397b94 <_ZN11Application6UpdateEv+0x88>
  397c48:	eb06bf26 	bl	5478e8 <_Z27setAndroidAutoOrentationOffv>
  397c4c:	eaffffd0 	b	397b94 <_ZN11Application6UpdateEv+0x88>
  397c50:	e3a01001 	mov	r1, #1	; 0x1
  397c54:	e1a00005 	mov	r0, r5
  397c58:	ebffe730 	bl	391920 <_ZN11Application18setPowerAConnectedEi>
  397c5c:	e59f3048 	ldr	r3, [pc, #72]	; 397cac <_ZN11Application6UpdateEv+0x1a0>
  397c60:	e3a06001 	mov	r6, #1	; 0x1
  397c64:	e7943003 	ldr	r3, [r4, r3]
  397c68:	e5c36000 	strb	r6, [r3]
  397c6c:	ebff75b2 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  397c70:	e59f3038 	ldr	r3, [pc, #56]	; 397cb0 <_ZN11Application6UpdateEv+0x1a4>
  397c74:	e7943003 	ldr	r3, [r4, r3]
  397c78:	e5c36000 	strb	r6, [r3]
  397c7c:	ebff75ae 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  397c80:	e59f302c 	ldr	r3, [pc, #44]	; 397cb4 <_ZN11Application6UpdateEv+0x1a8>
  397c84:	e7943003 	ldr	r3, [r4, r3]
  397c88:	e5c36000 	strb	r6, [r3]
  397c8c:	eaffffc4 	b	397ba4 <_ZN11Application6UpdateEv+0x98>
  397c90:	eb06bee5 	bl	54782c <_Z26setAndroidAutoOrentationOnv>
  397c94:	eaffffbe 	b	397b94 <_ZN11Application6UpdateEv+0x88>
  397c98:	00aed988 	.word	0x00aed988
  397c9c:	00000cd4 	.word	0x00000cd4
  397ca0:	000048d4 	.word	0x000048d4
  397ca4:	000047e0 	.word	0x000047e0
  397ca8:	00000f14 	.word	0x00000f14
  397cac:	000009c0 	.word	0x000009c0
  397cb0:	00003790 	.word	0x00003790
  397cb4:	00003c28 	.word	0x00003c28
