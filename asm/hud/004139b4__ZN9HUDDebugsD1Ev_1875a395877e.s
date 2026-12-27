/* _ZN9HUDDebugsD1Ev
 * HUDDebugs::~HUDDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4931
 * Address: 0x004139b4  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HUDDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4931
 * Status: analysis listing
 */

004139b4 <_ZN9HUDDebugsD1Ev>:
  4139b4:	e92d4030 	push	{r4, r5, lr}
  4139b8:	e59f505c 	ldr	r5, [pc, #92]	; 413a1c <_ZN9HUDDebugsD1Ev+0x68>
  4139bc:	e59f305c 	ldr	r3, [pc, #92]	; 413a20 <_ZN9HUDDebugsD1Ev+0x6c>
  4139c0:	e1a04000 	mov	r4, r0
  4139c4:	e08f5005 	add	r5, pc, r5
  4139c8:	e590005c 	ldr	r0, [r0, #92]
  4139cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4139d0:	e7953003 	ldr	r3, [r5, r3]
  4139d4:	e28d1004 	add	r1, sp, #4	; 0x4
  4139d8:	e240000c 	sub	r0, r0, #12	; 0xc
  4139dc:	e2833008 	add	r3, r3, #8	; 0x8
  4139e0:	e5843000 	str	r3, [r4]
  4139e4:	eb216963 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  4139e8:	e5940058 	ldr	r0, [r4, #88]
  4139ec:	e1a0100d 	mov	r1, sp
  4139f0:	e240000c 	sub	r0, r0, #12	; 0xc
  4139f4:	eb21695f 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  4139f8:	e59f3024 	ldr	r3, [pc, #36]	; 413a24 <_ZN9HUDDebugsD1Ev+0x70>
  4139fc:	e1a00004 	mov	r0, r4
  413a00:	e7953003 	ldr	r3, [r5, r3]
  413a04:	e2833008 	add	r3, r3, #8	; 0x8
  413a08:	e5843000 	str	r3, [r4]
  413a0c:	eb13ec30 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413a10:	e1a00004 	mov	r0, r4
  413a14:	e28dd00c 	add	sp, sp, #12	; 0xc
  413a18:	e8bd8030 	pop	{r4, r5, pc}
  413a1c:	00a71ae0 	.word	0x00a71ae0
  413a20:	000019cc 	.word	0x000019cc
  413a24:	00003e54 	.word	0x00003e54
