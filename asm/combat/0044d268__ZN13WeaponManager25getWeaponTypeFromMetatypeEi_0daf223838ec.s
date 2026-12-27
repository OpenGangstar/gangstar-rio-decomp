/* _ZN13WeaponManager25getWeaponTypeFromMetatypeEi
 * WeaponManager::getWeaponTypeFromMetatype(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13148
 * Address: 0x0044d268  Size: 0x240
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 13148
 * Status: analysis listing
 */

0044d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>:
  44d268:	e35100f8 	cmp	r1, #248	; 0xf8
  44d26c:	03a0001e 	moveq	r0, #30	; 0x1e
  44d270:	012fff1e 	bxeq	lr
  44d274:	da000012 	ble	44d2c4 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x5c>
  44d278:	e300317b 	movw	r3, #379	; 0x17b
  44d27c:	e1510003 	cmp	r1, r3
  44d280:	03a00021 	moveq	r0, #33	; 0x21
  44d284:	012fff1e 	bxeq	lr
  44d288:	da00001d 	ble	44d304 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x9c>
  44d28c:	e300319a 	movw	r3, #410	; 0x19a
  44d290:	e1510003 	cmp	r1, r3
  44d294:	03a00013 	moveq	r0, #19	; 0x13
  44d298:	012fff1e 	bxeq	lr
  44d29c:	da000047 	ble	44d3c0 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x158>
  44d2a0:	e30031fa 	movw	r3, #506	; 0x1fa
  44d2a4:	e1510003 	cmp	r1, r3
  44d2a8:	03a0000e 	moveq	r0, #14	; 0xe
  44d2ac:	012fff1e 	bxeq	lr
  44d2b0:	ca000064 	bgt	44d448 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x1e0>
  44d2b4:	e3510e1a 	cmp	r1, #416	; 0x1a0
  44d2b8:	1a000034 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d2bc:	e3a0001a 	mov	r0, #26	; 0x1a
  44d2c0:	e12fff1e 	bx	lr
  44d2c4:	e35100b1 	cmp	r1, #177	; 0xb1
  44d2c8:	03a0000c 	moveq	r0, #12	; 0xc
  44d2cc:	012fff1e 	bxeq	lr
  44d2d0:	da00001a 	ble	44d340 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0xd8>
  44d2d4:	e35100c8 	cmp	r1, #200	; 0xc8
  44d2d8:	03a00015 	moveq	r0, #21	; 0x15
  44d2dc:	012fff1e 	bxeq	lr
  44d2e0:	da000022 	ble	44d370 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x108>
  44d2e4:	e35100cb 	cmp	r1, #203	; 0xcb
  44d2e8:	03a00011 	moveq	r0, #17	; 0x11
  44d2ec:	012fff1e 	bxeq	lr
  44d2f0:	ca00005d 	bgt	44d46c <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x204>
  44d2f4:	e35100ca 	cmp	r1, #202	; 0xca
  44d2f8:	1a000024 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d2fc:	e3a0000f 	mov	r0, #15	; 0xf
  44d300:	e12fff1e 	bx	lr
  44d304:	e3003135 	movw	r3, #309	; 0x135
  44d308:	e1510003 	cmp	r1, r3
  44d30c:	03a00004 	moveq	r0, #4	; 0x4
  44d310:	012fff1e 	bxeq	lr
  44d314:	da000034 	ble	44d3ec <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x184>
  44d318:	e3003146 	movw	r3, #326	; 0x146
  44d31c:	e1510003 	cmp	r1, r3
  44d320:	03a0001d 	moveq	r0, #29	; 0x1d
  44d324:	012fff1e 	bxeq	lr
  44d328:	ca000056 	bgt	44d488 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x220>
  44d32c:	e3003141 	movw	r3, #321	; 0x141
  44d330:	e1510003 	cmp	r1, r3
  44d334:	1a000015 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d338:	e3a00023 	mov	r0, #35	; 0x23
  44d33c:	e12fff1e 	bx	lr
  44d340:	e351000f 	cmp	r1, #15	; 0xf
  44d344:	03a0001f 	moveq	r0, #31	; 0x1f
  44d348:	012fff1e 	bxeq	lr
  44d34c:	da000011 	ble	44d398 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x130>
  44d350:	e3510050 	cmp	r1, #80	; 0x50
  44d354:	03a00006 	moveq	r0, #6	; 0x6
  44d358:	012fff1e 	bxeq	lr
  44d35c:	ca000032 	bgt	44d42c <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x1c4>
  44d360:	e3510033 	cmp	r1, #51	; 0x33
  44d364:	1a000009 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d368:	e3a00008 	mov	r0, #8	; 0x8
  44d36c:	e12fff1e 	bx	lr
  44d370:	e35100c4 	cmp	r1, #196	; 0xc4
  44d374:	03a0000b 	moveq	r0, #11	; 0xb
  44d378:	012fff1e 	bxeq	lr
  44d37c:	e35100c5 	cmp	r1, #197	; 0xc5
  44d380:	03a0000d 	moveq	r0, #13	; 0xd
  44d384:	012fff1e 	bxeq	lr
  44d388:	e35100c2 	cmp	r1, #194	; 0xc2
  44d38c:	0a000022 	beq	44d41c <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x1b4>
  44d390:	e3e00000 	mvn	r0, #0	; 0x0
  44d394:	e12fff1e 	bx	lr
  44d398:	e3510002 	cmp	r1, #2	; 0x2
  44d39c:	03a00017 	moveq	r0, #23	; 0x17
  44d3a0:	012fff1e 	bxeq	lr
  44d3a4:	e3510008 	cmp	r1, #8	; 0x8
  44d3a8:	03a00002 	moveq	r0, #2	; 0x2
  44d3ac:	012fff1e 	bxeq	lr
  44d3b0:	e3510001 	cmp	r1, #1	; 0x1
  44d3b4:	1afffff5 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d3b8:	e3a00016 	mov	r0, #22	; 0x16
  44d3bc:	e12fff1e 	bx	lr
  44d3c0:	e300318e 	movw	r3, #398	; 0x18e
  44d3c4:	e1510003 	cmp	r1, r3
  44d3c8:	0a000015 	beq	44d424 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x1bc>
  44d3cc:	e3003191 	movw	r3, #401	; 0x191
  44d3d0:	e1510003 	cmp	r1, r3
  44d3d4:	03a00014 	moveq	r0, #20	; 0x14
  44d3d8:	012fff1e 	bxeq	lr
  44d3dc:	e3510f5f 	cmp	r1, #380	; 0x17c
  44d3e0:	1affffea 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d3e4:	e3a00022 	mov	r0, #34	; 0x22
  44d3e8:	e12fff1e 	bx	lr
  44d3ec:	e3003126 	movw	r3, #294	; 0x126
  44d3f0:	e1510003 	cmp	r1, r3
  44d3f4:	03a00018 	moveq	r0, #24	; 0x18
  44d3f8:	012fff1e 	bxeq	lr
  44d3fc:	e300312d 	movw	r3, #301	; 0x12d
  44d400:	e1510003 	cmp	r1, r3
  44d404:	03a00019 	moveq	r0, #25	; 0x19
  44d408:	012fff1e 	bxeq	lr
  44d40c:	e3510f43 	cmp	r1, #268	; 0x10c
  44d410:	1affffde 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d414:	e3a0001c 	mov	r0, #28	; 0x1c
  44d418:	e12fff1e 	bx	lr
  44d41c:	e3a00009 	mov	r0, #9	; 0x9
  44d420:	e12fff1e 	bx	lr
  44d424:	e3a00007 	mov	r0, #7	; 0x7
  44d428:	e12fff1e 	bx	lr
  44d42c:	e35100ae 	cmp	r1, #174	; 0xae
  44d430:	03a0001b 	moveq	r0, #27	; 0x1b
  44d434:	012fff1e 	bxeq	lr
  44d438:	e35100b0 	cmp	r1, #176	; 0xb0
  44d43c:	1affffd3 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d440:	e3a0000a 	mov	r0, #10	; 0xa
  44d444:	e12fff1e 	bx	lr
  44d448:	e30031fb 	movw	r3, #507	; 0x1fb
  44d44c:	e1510003 	cmp	r1, r3
  44d450:	03a00010 	moveq	r0, #16	; 0x10
  44d454:	012fff1e 	bxeq	lr
  44d458:	e3003207 	movw	r3, #519	; 0x207
  44d45c:	e1510003 	cmp	r1, r3
  44d460:	1affffca 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d464:	e3a00012 	mov	r0, #18	; 0x12
  44d468:	e12fff1e 	bx	lr
  44d46c:	e35100f4 	cmp	r1, #244	; 0xf4
  44d470:	03a00001 	moveq	r0, #1	; 0x1
  44d474:	012fff1e 	bxeq	lr
  44d478:	e35100f5 	cmp	r1, #245	; 0xf5
  44d47c:	1affffc3 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d480:	e3a00020 	mov	r0, #32	; 0x20
  44d484:	e12fff1e 	bx	lr
  44d488:	e300314d 	movw	r3, #333	; 0x14d
  44d48c:	e1510003 	cmp	r1, r3
  44d490:	03a00003 	moveq	r0, #3	; 0x3
  44d494:	012fff1e 	bxeq	lr
  44d498:	e3510e17 	cmp	r1, #368	; 0x170
  44d49c:	1affffbb 	bne	44d390 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi+0x128>
  44d4a0:	e3a00005 	mov	r0, #5	; 0x5
  44d4a4:	e12fff1e 	bx	lr
