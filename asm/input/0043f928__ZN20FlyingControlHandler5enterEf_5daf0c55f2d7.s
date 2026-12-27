/* _ZN20FlyingControlHandler5enterEf
 * FlyingControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15619
 * Address: 0x0043f928  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15619
 * Status: analysis listing
 */

0043f928 <_ZN20FlyingControlHandler5enterEf>:
  43f928:	e59f3050 	ldr	r3, [pc, #80]	; 43f980 <_ZN20FlyingControlHandler5enterEf+0x58>
  43f92c:	e3072af4 	movw	r2, #31476	; 0x7af4
  43f930:	e92d4030 	push	{r4, r5, lr}
  43f934:	e79f3003 	ldr	r3, [pc, r3]
  43f938:	e3402001 	movt	r2, #1	; 0x1
  43f93c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43f940:	e5933000 	ldr	r3, [r3]
  43f944:	e1a04000 	mov	r4, r0
  43f948:	e1a05001 	mov	r5, r1
  43f94c:	e7933002 	ldr	r3, [r3, r2]
  43f950:	e5d33022 	ldrb	r3, [r3, #34]
  43f954:	e3530000 	cmp	r3, #0	; 0x0
  43f958:	0a000006 	beq	43f978 <_ZN20FlyingControlHandler5enterEf+0x50>
  43f95c:	eb030710 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43f960:	e5942004 	ldr	r2, [r4, #4]
  43f964:	e1a03005 	mov	r3, r5
  43f968:	e3a01002 	mov	r1, #2	; 0x2
  43f96c:	e3a0c000 	mov	ip, #0	; 0x0
  43f970:	e58dc000 	str	ip, [sp]
  43f974:	eb030a51 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  43f978:	e28dd00c 	add	sp, sp, #12	; 0xc
  43f97c:	e8bd8030 	pop	{r4, r5, pc}
  43f980:	00a4a350 	.word	0x00a4a350
