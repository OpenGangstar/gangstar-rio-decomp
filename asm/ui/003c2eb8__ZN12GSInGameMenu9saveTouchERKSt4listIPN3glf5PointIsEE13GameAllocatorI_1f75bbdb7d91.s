/* _ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE
 * GSInGameMenu::saveTouch(std::list<glf::Point<short>*, GameAllocator<glf::Point<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18657
 * Address: 0x003c2eb8  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18657
 * Status: analysis listing
 */

003c2eb8 <_ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>:
  3c2eb8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  3c2ebc:	e5912000 	ldr	r2, [r1]
  3c2ec0:	e1a03000 	mov	r3, r0
  3c2ec4:	e1510002 	cmp	r1, r2
  3c2ec8:	e2833004 	add	r3, r3, #4	; 0x4
  3c2ecc:	0a000008 	beq	3c2ef4 <_ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x3c>
  3c2ed0:	e592c008 	ldr	ip, [r2, #8]
  3c2ed4:	e1dc40b2 	ldrh	r4, [ip, #2]
  3c2ed8:	e1dcc0b0 	ldrh	ip, [ip]
  3c2edc:	e1c345be 	strh	r4, [r3, #94]
  3c2ee0:	e1c3c5bc 	strh	ip, [r3, #92]
  3c2ee4:	e2833004 	add	r3, r3, #4	; 0x4
  3c2ee8:	e5922000 	ldr	r2, [r2]
  3c2eec:	e1510002 	cmp	r1, r2
  3c2ef0:	1afffff6 	bne	3c2ed0 <_ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x18>
  3c2ef4:	e5923000 	ldr	r3, [r2]
  3c2ef8:	e1520003 	cmp	r2, r3
  3c2efc:	0a000006 	beq	3c2f1c <_ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x64>
  3c2f00:	e3a01000 	mov	r1, #0	; 0x0
  3c2f04:	e5933000 	ldr	r3, [r3]
  3c2f08:	e2811001 	add	r1, r1, #1	; 0x1
  3c2f0c:	e1520003 	cmp	r2, r3
  3c2f10:	1afffffb 	bne	3c2f04 <_ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x4c>
  3c2f14:	e3510002 	cmp	r1, #2	; 0x2
  3c2f18:	0a000003 	beq	3c2f2c <_ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x74>
  3c2f1c:	e3a03000 	mov	r3, #0	; 0x0
  3c2f20:	e5c03079 	strb	r3, [r0, #121]
  3c2f24:	e8bd0010 	pop	{r4}
  3c2f28:	e12fff1e 	bx	lr
  3c2f2c:	e1d0c6f2 	ldrsh	ip, [r0, #98]
  3c2f30:	e1d026f6 	ldrsh	r2, [r0, #102]
  3c2f34:	e1d036f4 	ldrsh	r3, [r0, #100]
  3c2f38:	e06c1002 	rsb	r1, ip, r2
  3c2f3c:	ee071a90 	fmsr	s15, r1
  3c2f40:	eef87ae7 	fsitos	s15, s15
  3c2f44:	e1d016f0 	ldrsh	r1, [r0, #96]
  3c2f48:	e08c2002 	add	r2, ip, r2
  3c2f4c:	e061c003 	rsb	ip, r1, r3
  3c2f50:	ee07ca10 	fmsr	s14, ip
  3c2f54:	e0813003 	add	r3, r1, r3
  3c2f58:	e0822fa2 	add	r2, r2, r2, lsr #31
  3c2f5c:	e7ef20d2 	ubfx	r2, r2, #1, #16
  3c2f60:	e1c028b8 	strh	r2, [r0, #136]
  3c2f64:	e0833fa3 	add	r3, r3, r3, lsr #31
  3c2f68:	ee677aa7 	fmuls	s15, s15, s15
  3c2f6c:	e1a030c3 	asr	r3, r3, #1
  3c2f70:	e1c038b6 	strh	r3, [r0, #134]
  3c2f74:	eeb87ac7 	fsitos	s14, s14
  3c2f78:	ee477a07 	fmacs	s15, s14, s14
  3c2f7c:	eefd7ae7 	ftosizs	s15, s15
  3c2f80:	edc07a24 	fsts	s15, [r0, #144]
  3c2f84:	eaffffe4 	b	3c2f1c <_ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x64>
