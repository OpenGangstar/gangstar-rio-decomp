/* _ZNK7MiniMap11_isOnBorderEN6glitch4core8vector2dIiEE
 * MiniMap::_isOnBorder(glitch::core::vector2d<int>) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36349
 * Address: 0x00436888  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 36349
 * Status: analysis listing
 */

00436888 <_ZNK7MiniMap11_isOnBorderEN6glitch4core8vector2dIiEE>:
  436888:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  43688c:	e1a05000 	mov	r5, r0
  436890:	e1a06001 	mov	r6, r1
  436894:	e590002c 	ldr	r0, [r0, #44]
  436898:	e5951030 	ldr	r1, [r5, #48]
  43689c:	eb06d256 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  4368a0:	e1a03000 	mov	r3, r0
  4368a4:	e595002c 	ldr	r0, [r5, #44]
  4368a8:	e5d31015 	ldrb	r1, [r3, #21]
  4368ac:	e5d33014 	ldrb	r3, [r3, #20]
  4368b0:	e1831401 	orr	r1, r3, r1, lsl #8
  4368b4:	e6bf1071 	sxth	r1, r1
  4368b8:	eb06d256 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  4368bc:	e1a04000 	mov	r4, r0
  4368c0:	e595002c 	ldr	r0, [r5, #44]
  4368c4:	e5d41001 	ldrb	r1, [r4, #1]
  4368c8:	e5d43000 	ldrb	r3, [r4]
  4368cc:	e1831401 	orr	r1, r3, r1, lsl #8
  4368d0:	eb06d255 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  4368d4:	e5d41003 	ldrb	r1, [r4, #3]
  4368d8:	e5d42002 	ldrb	r2, [r4, #2]
  4368dc:	e5953088 	ldr	r3, [r5, #136]
  4368e0:	e1821401 	orr	r1, r2, r1, lsl #8
  4368e4:	e5962000 	ldr	r2, [r6]
  4368e8:	e5d45005 	ldrb	r5, [r4, #5]
  4368ec:	e6bf1071 	sxth	r1, r1
  4368f0:	e081c003 	add	ip, r1, r3
  4368f4:	e152000c 	cmp	r2, ip
  4368f8:	e5d4c004 	ldrb	ip, [r4, #4]
  4368fc:	e18cc405 	orr	ip, ip, r5, lsl #8
  436900:	e5d07009 	ldrb	r7, [r0, #9]
  436904:	e5d0a007 	ldrb	sl, [r0, #7]
  436908:	e5d08006 	ldrb	r8, [r0, #6]
  43690c:	e5d00008 	ldrb	r0, [r0, #8]
  436910:	e188840a 	orr	r8, r8, sl, lsl #8
  436914:	e1807407 	orr	r7, r0, r7, lsl #8
  436918:	da00000e 	ble	436958 <_ZNK7MiniMap11_isOnBorderEN6glitch4core8vector2dIiEE+0xd0>
  43691c:	e6b18078 	sxtah	r8, r1, r8
  436920:	e0638008 	rsb	r8, r3, r8
  436924:	e1520008 	cmp	r2, r8
  436928:	aa00000a 	bge	436958 <_ZNK7MiniMap11_isOnBorderEN6glitch4core8vector2dIiEE+0xd0>
  43692c:	e6bfc07c 	sxth	ip, ip
  436930:	e5962004 	ldr	r2, [r6, #4]
  436934:	e08c1003 	add	r1, ip, r3
  436938:	e1520001 	cmp	r2, r1
  43693c:	da000005 	ble	436958 <_ZNK7MiniMap11_isOnBorderEN6glitch4core8vector2dIiEE+0xd0>
  436940:	e6bcc077 	sxtah	ip, ip, r7
  436944:	e063300c 	rsb	r3, r3, ip
  436948:	e1520003 	cmp	r2, r3
  43694c:	b3a00000 	movlt	r0, #0	; 0x0
  436950:	a3a00001 	movge	r0, #1	; 0x1
  436954:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  436958:	e3a00001 	mov	r0, #1	; 0x1
  43695c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
