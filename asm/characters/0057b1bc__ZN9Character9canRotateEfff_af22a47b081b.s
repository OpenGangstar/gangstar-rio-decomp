/* _ZN9Character9canRotateEfff
 * Character::canRotate(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20041
 * Address: 0x0057b1bc  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20041
 * Status: analysis listing
 */

0057b1bc <_ZN9Character9canRotateEfff>:
  57b1bc:	ee061a90 	fmsr	s13, r1
  57b1c0:	eef05ae6 	fabss	s11, s13
  57b1c4:	ed9f6a3b 	flds	s12, [pc, #236]
  57b1c8:	ee053a10 	fmsr	s10, r3
  57b1cc:	e2803c0a 	add	r3, r0, #2560	; 0xa00
  57b1d0:	ed937a00 	flds	s14, [r3]
  57b1d4:	ee072a90 	fmsr	s15, r2
  57b1d8:	e1a01000 	mov	r1, r0
  57b1dc:	eef45ac6 	fcmpes	s11, s12
  57b1e0:	eef1fa10 	fmstat
  57b1e4:	eef56ac0 	fcmpezs	s13
  57b1e8:	53a03000 	movpl	r3, #0	; 0x0
  57b1ec:	43a03001 	movmi	r3, #1	; 0x1
  57b1f0:	eef1fa10 	fmstat
  57b1f4:	eeb57ac0 	fcmpezs	s14
  57b1f8:	53a02000 	movpl	r2, #0	; 0x0
  57b1fc:	43a02001 	movmi	r2, #1	; 0x1
  57b200:	eef1fa10 	fmstat
  57b204:	5a000006 	bpl	57b224 <_ZN9Character9canRotateEfff+0x68>
  57b208:	eeb07a67 	fcpys	s14, s15
  57b20c:	e5d009b2 	ldrb	r0, [r0, #2482]
  57b210:	ee17ca90 	fmrs	ip, s15
  57b214:	e5c13a04 	strb	r3, [r1, #2564]
  57b218:	e581ca00 	str	ip, [r1, #2560]
  57b21c:	e5c10a06 	strb	r0, [r1, #2566]
  57b220:	e5c12a05 	strb	r2, [r1, #2565]
  57b224:	ee776a67 	fsubs	s13, s14, s15
  57b228:	eef47ac7 	fcmpes	s15, s14
  57b22c:	eeb07ae6 	fabss	s14, s13
  57b230:	eef1fa10 	fmstat
  57b234:	ba000002 	blt	57b244 <_ZN9Character9canRotateEfff+0x88>
  57b238:	eeb47ac5 	fcmpes	s14, s10
  57b23c:	eef1fa10 	fmstat
  57b240:	9a000010 	bls	57b288 <_ZN9Character9canRotateEfff+0xcc>
  57b244:	eeb57ac0 	fcmpezs	s14
  57b248:	eef1fa10 	fmstat
  57b24c:	da000009 	ble	57b278 <_ZN9Character9canRotateEfff+0xbc>
  57b250:	e5d10a04 	ldrb	r0, [r1, #2564]
  57b254:	e1500003 	cmp	r0, r3
  57b258:	0a000012 	beq	57b2a8 <_ZN9Character9canRotateEfff+0xec>
  57b25c:	e5d139b2 	ldrb	r3, [r1, #2482]
  57b260:	e5d12a06 	ldrb	r2, [r1, #2566]
  57b264:	e1530002 	cmp	r3, r2
  57b268:	02233001 	eoreq	r3, r3, #1	; 0x1
  57b26c:	03a00000 	moveq	r0, #0	; 0x0
  57b270:	05c139b2 	strbeq	r3, [r1, #2482]
  57b274:	0a000000 	beq	57b27c <_ZN9Character9canRotateEfff+0xc0>
  57b278:	e3a00000 	mov	r0, #0	; 0x0
  57b27c:	ee173a90 	fmrs	r3, s15
  57b280:	e5813a00 	str	r3, [r1, #2560]
  57b284:	e12fff1e 	bx	lr
  57b288:	e5d1c9b2 	ldrb	ip, [r1, #2482]
  57b28c:	e3a00001 	mov	r0, #1	; 0x1
  57b290:	e5c13a04 	strb	r3, [r1, #2564]
  57b294:	ee173a90 	fmrs	r3, s15
  57b298:	e5c12a05 	strb	r2, [r1, #2565]
  57b29c:	e5c1ca06 	strb	ip, [r1, #2566]
  57b2a0:	e5813a00 	str	r3, [r1, #2560]
  57b2a4:	e12fff1e 	bx	lr
  57b2a8:	e5d13a05 	ldrb	r3, [r1, #2565]
  57b2ac:	e1530002 	cmp	r3, r2
  57b2b0:	1affffe9 	bne	57b25c <_ZN9Character9canRotateEfff+0xa0>
  57b2b4:	eaffffef 	b	57b278 <_ZN9Character9canRotateEfff+0xbc>
  57b2b8:	3fc90fdb 	.word	0x3fc90fdb
