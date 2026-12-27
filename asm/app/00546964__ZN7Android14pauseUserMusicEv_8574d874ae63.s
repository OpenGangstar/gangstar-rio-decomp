/* _ZN7Android14pauseUserMusicEv
 * Android::pauseUserMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10727
 * Address: 0x00546964  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Android
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10727
 * Status: analysis listing
 */

00546964 <_ZN7Android14pauseUserMusicEv>:
  546964:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  546968:	e59f4108 	ldr	r4, [pc, #264]	; 546a78 <_ZN7Android14pauseUserMusicEv+0x114>
  54696c:	e59f6108 	ldr	r6, [pc, #264]	; 546a7c <_ZN7Android14pauseUserMusicEv+0x118>
  546970:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  546974:	e08f4004 	add	r4, pc, r4
  546978:	e59f7100 	ldr	r7, [pc, #256]	; 546a80 <_ZN7Android14pauseUserMusicEv+0x11c>
  54697c:	e28d5004 	add	r5, sp, #4	; 0x4
  546980:	e7943006 	ldr	r3, [r4, r6]
  546984:	e08f7007 	add	r7, pc, r7
  546988:	e1a00007 	mov	r0, r7
  54698c:	e5933000 	ldr	r3, [r3]
  546990:	e58d3044 	str	r3, [sp, #68]
  546994:	eb0ef95b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546998:	e59f30e4 	ldr	r3, [pc, #228]	; 546a84 <_ZN7Android14pauseUserMusicEv+0x120>
  54699c:	e1a0100d 	mov	r1, sp
  5469a0:	e3a02000 	mov	r2, #0	; 0x0
  5469a4:	e7943003 	ldr	r3, [r4, r3]
  5469a8:	e5933000 	ldr	r3, [r3]
  5469ac:	e1a00003 	mov	r0, r3
  5469b0:	e5933000 	ldr	r3, [r3]
  5469b4:	e1a0e00f 	mov	lr, pc
  5469b8:	e593f010 	ldr	pc, [r3, #16]
  5469bc:	e59f10c4 	ldr	r1, [pc, #196]	; 546a88 <_ZN7Android14pauseUserMusicEv+0x124>
  5469c0:	e59f20c4 	ldr	r2, [pc, #196]	; 546a8c <_ZN7Android14pauseUserMusicEv+0x128>
  5469c4:	e1a00005 	mov	r0, r5
  5469c8:	e08f1001 	add	r1, pc, r1
  5469cc:	e08f2002 	add	r2, pc, r2
  5469d0:	ebf8aa0d 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5469d4:	e59d3000 	ldr	r3, [sp]
  5469d8:	e1a01005 	mov	r1, r5
  5469dc:	e1a00003 	mov	r0, r3
  5469e0:	e5933000 	ldr	r3, [r3]
  5469e4:	e1a0e00f 	mov	lr, pc
  5469e8:	e593f018 	ldr	pc, [r3, #24]
  5469ec:	e1a05000 	mov	r5, r0
  5469f0:	e1a01000 	mov	r1, r0
  5469f4:	e59f0094 	ldr	r0, [pc, #148]	; 546a90 <_ZN7Android14pauseUserMusicEv+0x12c>
  5469f8:	e08f0000 	add	r0, pc, r0
  5469fc:	eb0ef941 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546a00:	e3550000 	cmp	r5, #0	; 0x0
  546a04:	0a000013 	beq	546a58 <_ZN7Android14pauseUserMusicEv+0xf4>
  546a08:	e59dc000 	ldr	ip, [sp]
  546a0c:	e1a02007 	mov	r2, r7
  546a10:	e59f307c 	ldr	r3, [pc, #124]	; 546a94 <_ZN7Android14pauseUserMusicEv+0x130>
  546a14:	e1a01005 	mov	r1, r5
  546a18:	e1a0000c 	mov	r0, ip
  546a1c:	e08f3003 	add	r3, pc, r3
  546a20:	e59cc000 	ldr	ip, [ip]
  546a24:	e1a0e00f 	mov	lr, pc
  546a28:	e59cf1c4 	ldr	pc, [ip, #452]
  546a2c:	e1a07000 	mov	r7, r0
  546a30:	e1a01000 	mov	r1, r0
  546a34:	e59f005c 	ldr	r0, [pc, #92]	; 546a98 <_ZN7Android14pauseUserMusicEv+0x134>
  546a38:	e08f0000 	add	r0, pc, r0
  546a3c:	eb0ef931 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  546a40:	e3570000 	cmp	r7, #0	; 0x0
  546a44:	0a000003 	beq	546a58 <_ZN7Android14pauseUserMusicEv+0xf4>
  546a48:	e1a01005 	mov	r1, r5
  546a4c:	e1a02007 	mov	r2, r7
  546a50:	e59d0000 	ldr	r0, [sp]
  546a54:	ebf8ab73 	bl	371828 <_ZN7_JNIEnv20CallStaticVoidMethodEP7_jclassP10_jmethodIDz>
  546a58:	e7943006 	ldr	r3, [r4, r6]
  546a5c:	e59d2044 	ldr	r2, [sp, #68]
  546a60:	e5933000 	ldr	r3, [r3]
  546a64:	e1520003 	cmp	r2, r3
  546a68:	1a000001 	bne	546a74 <_ZN7Android14pauseUserMusicEv+0x110>
  546a6c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  546a70:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  546a74:	ebf8a7ec 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  546a78:	0093eb30 	.word	0x0093eb30
  546a7c:	00004038 	.word	0x00004038
  546a80:	00800300 	.word	0x00800300
  546a84:	00001cfc 	.word	0x00001cfc
  546a88:	0080018c 	.word	0x0080018c
  546a8c:	007e2eec 	.word	0x007e2eec
  546a90:	0080026c 	.word	0x0080026c
  546a94:	00748e8c 	.word	0x00748e8c
  546a98:	0080023c 	.word	0x0080023c
