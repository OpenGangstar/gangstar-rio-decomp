/* _ZN7Android18isUserMusicPlayingEv
 * Android::isUserMusicPlaying()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35468
 * Address: 0x00546a9c  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Android
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35468
 * Status: analysis listing
 */

00546a9c <_ZN7Android18isUserMusicPlayingEv>:
  546a9c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  546aa0:	e59f4148 	ldr	r4, [pc, #328]	; 546bf0 <_ZN7Android18isUserMusicPlayingEv+0x154>
  546aa4:	e59f6148 	ldr	r6, [pc, #328]	; 546bf4 <_ZN7Android18isUserMusicPlayingEv+0x158>
  546aa8:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  546aac:	e59f3144 	ldr	r3, [pc, #324]	; 546bf8 <_ZN7Android18isUserMusicPlayingEv+0x15c>
  546ab0:	e08f4004 	add	r4, pc, r4
  546ab4:	e1a0100d 	mov	r1, sp
  546ab8:	e3a02000 	mov	r2, #0	; 0x0
  546abc:	e7940006 	ldr	r0, [r4, r6]
  546ac0:	e28d5004 	add	r5, sp, #4	; 0x4
  546ac4:	e7943003 	ldr	r3, [r4, r3]
  546ac8:	e5900000 	ldr	r0, [r0]
  546acc:	e5933000 	ldr	r3, [r3]
  546ad0:	e58d0044 	str	r0, [sp, #68]
  546ad4:	e1a00003 	mov	r0, r3
  546ad8:	e5933000 	ldr	r3, [r3]
  546adc:	e1a0e00f 	mov	lr, pc
  546ae0:	e593f010 	ldr	pc, [r3, #16]
  546ae4:	e59f1110 	ldr	r1, [pc, #272]	; 546bfc <_ZN7Android18isUserMusicPlayingEv+0x160>
  546ae8:	e59f2110 	ldr	r2, [pc, #272]	; 546c00 <_ZN7Android18isUserMusicPlayingEv+0x164>
  546aec:	e1a00005 	mov	r0, r5
  546af0:	e08f1001 	add	r1, pc, r1
  546af4:	e08f2002 	add	r2, pc, r2
  546af8:	ebf8a9c3 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  546afc:	e59d3000 	ldr	r3, [sp]
  546b00:	e1a01005 	mov	r1, r5
  546b04:	e1a00003 	mov	r0, r3
  546b08:	e5933000 	ldr	r3, [r3]
  546b0c:	e1a0e00f 	mov	lr, pc
  546b10:	e593f018 	ldr	pc, [r3, #24]
  546b14:	e1a05000 	mov	r5, r0
  546b18:	e1a01000 	mov	r1, r0
  546b1c:	e59f00e0 	ldr	r0, [pc, #224]	; 546c04 <_ZN7Android18isUserMusicPlayingEv+0x168>
  546b20:	e08f0000 	add	r0, pc, r0
  546b24:	eb0ef8f7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546b28:	e3550000 	cmp	r5, #0	; 0x0
  546b2c:	0a000020 	beq	546bb4 <_ZN7Android18isUserMusicPlayingEv+0x118>
  546b30:	e59d3000 	ldr	r3, [sp]
  546b34:	e1a01005 	mov	r1, r5
  546b38:	e59f20c8 	ldr	r2, [pc, #200]	; 546c08 <_ZN7Android18isUserMusicPlayingEv+0x16c>
  546b3c:	e1a00003 	mov	r0, r3
  546b40:	e593c000 	ldr	ip, [r3]
  546b44:	e08f2002 	add	r2, pc, r2
  546b48:	e59f30bc 	ldr	r3, [pc, #188]	; 546c0c <_ZN7Android18isUserMusicPlayingEv+0x170>
  546b4c:	e08f3003 	add	r3, pc, r3
  546b50:	e1a0e00f 	mov	lr, pc
  546b54:	e59cf1c4 	ldr	pc, [ip, #452]
  546b58:	e1a07000 	mov	r7, r0
  546b5c:	e1a01000 	mov	r1, r0
  546b60:	e59f00a8 	ldr	r0, [pc, #168]	; 546c10 <_ZN7Android18isUserMusicPlayingEv+0x174>
  546b64:	e08f0000 	add	r0, pc, r0
  546b68:	eb0ef8e6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546b6c:	e3570000 	cmp	r7, #0	; 0x0
  546b70:	0a00000f 	beq	546bb4 <_ZN7Android18isUserMusicPlayingEv+0x118>
  546b74:	e59f0098 	ldr	r0, [pc, #152]	; 546c14 <_ZN7Android18isUserMusicPlayingEv+0x178>
  546b78:	e08f0000 	add	r0, pc, r0
  546b7c:	eb0ef8e1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546b80:	e1a01005 	mov	r1, r5
  546b84:	e1a02007 	mov	r2, r7
  546b88:	e59d0000 	ldr	r0, [sp]
  546b8c:	ebf8aafe 	bl	37178c <_ZN7_JNIEnv23CallStaticBooleanMethodEP7_jclassP10_jmethodIDz>
  546b90:	e1a05000 	mov	r5, r0
  546b94:	e59f007c 	ldr	r0, [pc, #124]	; 546c18 <_ZN7Android18isUserMusicPlayingEv+0x17c>
  546b98:	e08f0000 	add	r0, pc, r0
  546b9c:	eb0ef8d9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546ba0:	e3550000 	cmp	r5, #0	; 0x0
  546ba4:	159f1070 	ldrne	r1, [pc, #112]	; 546c1c <_ZN7Android18isUserMusicPlayingEv+0x180>
  546ba8:	13a05001 	movne	r5, #1	; 0x1
  546bac:	108f1001 	addne	r1, pc, r1
  546bb0:	1a000002 	bne	546bc0 <_ZN7Android18isUserMusicPlayingEv+0x124>
  546bb4:	e59f1064 	ldr	r1, [pc, #100]	; 546c20 <_ZN7Android18isUserMusicPlayingEv+0x184>
  546bb8:	e3a05000 	mov	r5, #0	; 0x0
  546bbc:	e08f1001 	add	r1, pc, r1
  546bc0:	e59f005c 	ldr	r0, [pc, #92]	; 546c24 <_ZN7Android18isUserMusicPlayingEv+0x188>
  546bc4:	e08f0000 	add	r0, pc, r0
  546bc8:	eb0ef8ce 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546bcc:	e7943006 	ldr	r3, [r4, r6]
  546bd0:	e59d2044 	ldr	r2, [sp, #68]
  546bd4:	e1a00005 	mov	r0, r5
  546bd8:	e5933000 	ldr	r3, [r3]
  546bdc:	e1520003 	cmp	r2, r3
  546be0:	1a000001 	bne	546bec <_ZN7Android18isUserMusicPlayingEv+0x150>
  546be4:	e28dd04c 	add	sp, sp, #76	; 0x4c
  546be8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  546bec:	ebf8a78e 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  546bf0:	0093e9f4 	.word	0x0093e9f4
  546bf4:	00004038 	.word	0x00004038
  546bf8:	00001cfc 	.word	0x00001cfc
  546bfc:	00800064 	.word	0x00800064
  546c00:	007e2dc4 	.word	0x007e2dc4
  546c04:	00800144 	.word	0x00800144
  546c08:	00800150 	.word	0x00800150
  546c0c:	00748e44 	.word	0x00748e44
  546c10:	00800110 	.word	0x00800110
  546c14:	00800130 	.word	0x00800130
  546c18:	00800118 	.word	0x00800118
  546c1c:	00849ff8 	.word	0x00849ff8
  546c20:	00849ff4 	.word	0x00849ff4
  546c24:	008000f4 	.word	0x008000f4
