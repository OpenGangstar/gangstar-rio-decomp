/* _ZN13WeaponManager6encodeER11WeaponInfos
 * WeaponManager::encode(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21141
 * Address: 0x0044b8dc  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 21141
 * Status: analysis listing
 */

0044b8dc <_ZN13WeaponManager6encodeER11WeaponInfos>:
  44b8dc:	e92d4030 	push	{r4, r5, lr}
  44b8e0:	e59fe07c 	ldr	lr, [pc, #124]	; 44b964 <_ZN13WeaponManager6encodeER11WeaponInfos+0x88>
  44b8e4:	e1a05000 	mov	r5, r0
  44b8e8:	e1a04001 	mov	r4, r1
  44b8ec:	e08fe00e 	add	lr, pc, lr
  44b8f0:	e24dd024 	sub	sp, sp, #36	; 0x24
  44b8f4:	e28dc004 	add	ip, sp, #4	; 0x4
  44b8f8:	e28440c4 	add	r4, r4, #196	; 0xc4
  44b8fc:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  44b900:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  44b904:	e89e0007 	ldm	lr, {r0, r1, r2}
  44b908:	e88c0007 	stm	ip, {r0, r1, r2}
  44b90c:	ebfc96f5 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  44b910:	e3022493 	movw	r2, #9363	; 0x2493
  44b914:	e3492249 	movt	r2, #37449	; 0x9249
  44b918:	e3a03000 	mov	r3, #0	; 0x0
  44b91c:	e0c2c092 	smull	ip, r2, r2, r0
  44b920:	e1a01fc0 	asr	r1, r0, #31
  44b924:	e0822000 	add	r2, r2, r0
  44b928:	e0612142 	rsb	r2, r1, r2, asr #2
  44b92c:	e0622182 	rsb	r2, r2, r2, lsl #3
  44b930:	e0620000 	rsb	r0, r2, r0
  44b934:	e28d2020 	add	r2, sp, #32	; 0x20
  44b938:	e0820100 	add	r0, r2, r0, lsl #2
  44b93c:	e510101c 	ldr	r1, [r0, #-28]
  44b940:	e5a5100c 	str	r1, [r5, #12]!
  44b944:	e5b42004 	ldr	r2, [r4, #4]!
  44b948:	e2833001 	add	r3, r3, #1	; 0x1
  44b94c:	e3530017 	cmp	r3, #23	; 0x17
  44b950:	e0020192 	mul	r2, r2, r1
  44b954:	e5a52004 	str	r2, [r5, #4]!
  44b958:	1afffff9 	bne	44b944 <_ZN13WeaponManager6encodeER11WeaponInfos+0x68>
  44b95c:	e28dd024 	add	sp, sp, #36	; 0x24
  44b960:	e8bd8030 	pop	{r4, r5, pc}
  44b964:	008eb6d8 	.word	0x008eb6d8
