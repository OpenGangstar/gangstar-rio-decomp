/* _ZN11CHudManager5blinkEi
 * CHudManager::blink(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9594
 * Address: 0x00424378  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 9594
 * Status: analysis listing
 */

00424378 <_ZN11CHudManager5blinkEi>:
  424378:	e92d4010 	push	{r4, lr}
  42437c:	e1a04000 	mov	r4, r0
  424380:	e351000d 	cmp	r1, #13	; 0xd
  424384:	908ff101 	addls	pc, pc, r1, lsl #2
  424388:	ea000067 	b	42452c <_ZN11CHudManager5blinkEi+0x1b4>
  42438c:	ea000011 	b	4243d8 <_ZN11CHudManager5blinkEi+0x60>
  424390:	ea000015 	b	4243ec <_ZN11CHudManager5blinkEi+0x74>
  424394:	ea00001d 	b	424410 <_ZN11CHudManager5blinkEi+0x98>
  424398:	ea000031 	b	424464 <_ZN11CHudManager5blinkEi+0xec>
  42439c:	ea000035 	b	424478 <_ZN11CHudManager5blinkEi+0x100>
  4243a0:	ea000039 	b	42448c <_ZN11CHudManager5blinkEi+0x114>
  4243a4:	ea00003d 	b	4244a0 <_ZN11CHudManager5blinkEi+0x128>
  4243a8:	ea000041 	b	4244b4 <_ZN11CHudManager5blinkEi+0x13c>
  4243ac:	ea000045 	b	4244c8 <_ZN11CHudManager5blinkEi+0x150>
  4243b0:	ea000049 	b	4244dc <_ZN11CHudManager5blinkEi+0x164>
  4243b4:	ea00004d 	b	4244f0 <_ZN11CHudManager5blinkEi+0x178>
  4243b8:	ea000051 	b	424504 <_ZN11CHudManager5blinkEi+0x18c>
  4243bc:	ea000055 	b	424518 <_ZN11CHudManager5blinkEi+0x1a0>
  4243c0:	eaffffff 	b	4243c4 <_ZN11CHudManager5blinkEi+0x4c>
  4243c4:	e3a01001 	mov	r1, #1	; 0x1
  4243c8:	e59000a0 	ldr	r0, [r0, #160]
  4243cc:	e1a02001 	mov	r2, r1
  4243d0:	e8bd4010 	pop	{r4, lr}
  4243d4:	ea003a17 	b	432c38 <_ZN10HudElement5blinkEbb>
  4243d8:	e5900038 	ldr	r0, [r0, #56]
  4243dc:	e3a01001 	mov	r1, #1	; 0x1
  4243e0:	e3a02000 	mov	r2, #0	; 0x0
  4243e4:	e8bd4010 	pop	{r4, lr}
  4243e8:	ea003a12 	b	432c38 <_ZN10HudElement5blinkEbb>
  4243ec:	e5900070 	ldr	r0, [r0, #112]
  4243f0:	e3a01001 	mov	r1, #1	; 0x1
  4243f4:	e3a02000 	mov	r2, #0	; 0x0
  4243f8:	eb003a0e 	bl	432c38 <_ZN10HudElement5blinkEbb>
  4243fc:	e594003c 	ldr	r0, [r4, #60]
  424400:	e3a01001 	mov	r1, #1	; 0x1
  424404:	e3a02000 	mov	r2, #0	; 0x0
  424408:	e8bd4010 	pop	{r4, lr}
  42440c:	ea003a09 	b	432c38 <_ZN10HudElement5blinkEbb>
  424410:	e5900068 	ldr	r0, [r0, #104]
  424414:	e3a01001 	mov	r1, #1	; 0x1
  424418:	e3a02000 	mov	r2, #0	; 0x0
  42441c:	eb003a05 	bl	432c38 <_ZN10HudElement5blinkEbb>
  424420:	e5940048 	ldr	r0, [r4, #72]
  424424:	e3a01001 	mov	r1, #1	; 0x1
  424428:	e3a02000 	mov	r2, #0	; 0x0
  42442c:	eb003a01 	bl	432c38 <_ZN10HudElement5blinkEbb>
  424430:	e5940050 	ldr	r0, [r4, #80]
  424434:	e3a01001 	mov	r1, #1	; 0x1
  424438:	e3a02000 	mov	r2, #0	; 0x0
  42443c:	eb0039fd 	bl	432c38 <_ZN10HudElement5blinkEbb>
  424440:	e594004c 	ldr	r0, [r4, #76]
  424444:	e3a01001 	mov	r1, #1	; 0x1
  424448:	e3a02000 	mov	r2, #0	; 0x0
  42444c:	eb0039f9 	bl	432c38 <_ZN10HudElement5blinkEbb>
  424450:	e5940054 	ldr	r0, [r4, #84]
  424454:	e3a01001 	mov	r1, #1	; 0x1
  424458:	e3a02000 	mov	r2, #0	; 0x0
  42445c:	e8bd4010 	pop	{r4, lr}
  424460:	ea0039f4 	b	432c38 <_ZN10HudElement5blinkEbb>
  424464:	e5900064 	ldr	r0, [r0, #100]
  424468:	e3a01001 	mov	r1, #1	; 0x1
  42446c:	e3a02000 	mov	r2, #0	; 0x0
  424470:	e8bd4010 	pop	{r4, lr}
  424474:	ea0039ef 	b	432c38 <_ZN10HudElement5blinkEbb>
  424478:	e3a01001 	mov	r1, #1	; 0x1
  42447c:	e5900058 	ldr	r0, [r0, #88]
  424480:	e1a02001 	mov	r2, r1
  424484:	e8bd4010 	pop	{r4, lr}
  424488:	ea0039ea 	b	432c38 <_ZN10HudElement5blinkEbb>
  42448c:	e3a01001 	mov	r1, #1	; 0x1
  424490:	e5900060 	ldr	r0, [r0, #96]
  424494:	e1a02001 	mov	r2, r1
  424498:	e8bd4010 	pop	{r4, lr}
  42449c:	ea0039e5 	b	432c38 <_ZN10HudElement5blinkEbb>
  4244a0:	e59000f8 	ldr	r0, [r0, #248]
  4244a4:	e3a01001 	mov	r1, #1	; 0x1
  4244a8:	e3a02000 	mov	r2, #0	; 0x0
  4244ac:	e8bd4010 	pop	{r4, lr}
  4244b0:	ea0039e0 	b	432c38 <_ZN10HudElement5blinkEbb>
  4244b4:	e5900084 	ldr	r0, [r0, #132]
  4244b8:	e3a01001 	mov	r1, #1	; 0x1
  4244bc:	e3a02000 	mov	r2, #0	; 0x0
  4244c0:	e8bd4010 	pop	{r4, lr}
  4244c4:	ea0039db 	b	432c38 <_ZN10HudElement5blinkEbb>
  4244c8:	e5900088 	ldr	r0, [r0, #136]
  4244cc:	e3a01001 	mov	r1, #1	; 0x1
  4244d0:	e3a02000 	mov	r2, #0	; 0x0
  4244d4:	e8bd4010 	pop	{r4, lr}
  4244d8:	ea0039d6 	b	432c38 <_ZN10HudElement5blinkEbb>
  4244dc:	e590008c 	ldr	r0, [r0, #140]
  4244e0:	e3a01001 	mov	r1, #1	; 0x1
  4244e4:	e3a02000 	mov	r2, #0	; 0x0
  4244e8:	e8bd4010 	pop	{r4, lr}
  4244ec:	ea0039d1 	b	432c38 <_ZN10HudElement5blinkEbb>
  4244f0:	e590009c 	ldr	r0, [r0, #156]
  4244f4:	e3a01001 	mov	r1, #1	; 0x1
  4244f8:	e3a02000 	mov	r2, #0	; 0x0
  4244fc:	e8bd4010 	pop	{r4, lr}
  424500:	ea0039cc 	b	432c38 <_ZN10HudElement5blinkEbb>
  424504:	e3a01001 	mov	r1, #1	; 0x1
  424508:	e59000a8 	ldr	r0, [r0, #168]
  42450c:	e1a02001 	mov	r2, r1
  424510:	e8bd4010 	pop	{r4, lr}
  424514:	ea0039c7 	b	432c38 <_ZN10HudElement5blinkEbb>
  424518:	e59000fc 	ldr	r0, [r0, #252]
  42451c:	e3a01001 	mov	r1, #1	; 0x1
  424520:	e3a02000 	mov	r2, #0	; 0x0
  424524:	e8bd4010 	pop	{r4, lr}
  424528:	ea0039c2 	b	432c38 <_ZN10HudElement5blinkEbb>
  42452c:	e8bd8010 	pop	{r4, pc}
