/* _ZN20SniperControlHandler5enterEf
 * SniperControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23176
 * Address: 0x00442254  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23176
 * Status: analysis listing
 */

00442254 <_ZN20SniperControlHandler5enterEf>:
  442254:	e92d4030 	push	{r4, r5, lr}
  442258:	e5903004 	ldr	r3, [r0, #4]
  44225c:	e1a05001 	mov	r5, r1
  442260:	e3a01000 	mov	r1, #0	; 0x0
  442264:	e1a02001 	mov	r2, r1
  442268:	e24dd00c 	sub	sp, sp, #12	; 0xc
  44226c:	e593c000 	ldr	ip, [r3]
  442270:	e1a04000 	mov	r4, r0
  442274:	e1a00003 	mov	r0, r3
  442278:	e1a0e00f 	mov	lr, pc
  44227c:	e59cf18c 	ldr	pc, [ip, #396]
  442280:	e59f2050 	ldr	r2, [pc, #80]	; 4422d8 <_ZN20SniperControlHandler5enterEf+0x84>
  442284:	e3073af4 	movw	r3, #31476	; 0x7af4
  442288:	e79f2002 	ldr	r2, [pc, r2]
  44228c:	e3403001 	movt	r3, #1	; 0x1
  442290:	e5922000 	ldr	r2, [r2]
  442294:	e7923003 	ldr	r3, [r2, r3]
  442298:	e5d33022 	ldrb	r3, [r3, #34]
  44229c:	e3530000 	cmp	r3, #0	; 0x0
  4422a0:	0a000006 	beq	4422c0 <_ZN20SniperControlHandler5enterEf+0x6c>
  4422a4:	eb02fcbe 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4422a8:	e5942004 	ldr	r2, [r4, #4]
  4422ac:	e1a03005 	mov	r3, r5
  4422b0:	e3a01004 	mov	r1, #4	; 0x4
  4422b4:	e3a0c000 	mov	ip, #0	; 0x0
  4422b8:	e58dc000 	str	ip, [sp]
  4422bc:	eb02ffff 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  4422c0:	e59f3014 	ldr	r3, [pc, #20]	; 4422dc <_ZN20SniperControlHandler5enterEf+0x88>
  4422c4:	e3a02000 	mov	r2, #0	; 0x0
  4422c8:	e79f3003 	ldr	r3, [pc, r3]
  4422cc:	e5c32000 	strb	r2, [r3]
  4422d0:	e28dd00c 	add	sp, sp, #12	; 0xc
  4422d4:	e8bd8030 	pop	{r4, r5, pc}
  4422d8:	00a479fc 	.word	0x00a479fc
  4422dc:	00a4743c 	.word	0x00a4743c
