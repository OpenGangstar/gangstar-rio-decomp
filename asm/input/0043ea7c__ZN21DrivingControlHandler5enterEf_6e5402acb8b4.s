/* _ZN21DrivingControlHandler5enterEf
 * DrivingControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29611
 * Address: 0x0043ea7c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29611
 * Status: analysis listing
 */

0043ea7c <_ZN21DrivingControlHandler5enterEf>:
  43ea7c:	e59f3050 	ldr	r3, [pc, #80]	; 43ead4 <_ZN21DrivingControlHandler5enterEf+0x58>
  43ea80:	e3072af4 	movw	r2, #31476	; 0x7af4
  43ea84:	e92d4030 	push	{r4, r5, lr}
  43ea88:	e79f3003 	ldr	r3, [pc, r3]
  43ea8c:	e3402001 	movt	r2, #1	; 0x1
  43ea90:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43ea94:	e5933000 	ldr	r3, [r3]
  43ea98:	e1a04000 	mov	r4, r0
  43ea9c:	e1a05001 	mov	r5, r1
  43eaa0:	e7933002 	ldr	r3, [r3, r2]
  43eaa4:	e5d33022 	ldrb	r3, [r3, #34]
  43eaa8:	e3530000 	cmp	r3, #0	; 0x0
  43eaac:	0a000006 	beq	43eacc <_ZN21DrivingControlHandler5enterEf+0x50>
  43eab0:	eb030abb 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43eab4:	e5942004 	ldr	r2, [r4, #4]
  43eab8:	e1a03005 	mov	r3, r5
  43eabc:	e3a01001 	mov	r1, #1	; 0x1
  43eac0:	e3a0c000 	mov	ip, #0	; 0x0
  43eac4:	e58dc000 	str	ip, [sp]
  43eac8:	eb030dfc 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  43eacc:	e28dd00c 	add	sp, sp, #12	; 0xc
  43ead0:	e8bd8030 	pop	{r4, r5, pc}
  43ead4:	00a4b1fc 	.word	0x00a4b1fc
