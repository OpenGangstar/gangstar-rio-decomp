/* _ZN9HUDDebugsD0Ev
 * HUDDebugs::~HUDDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11468
 * Address: 0x00413a28  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HUDDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11468
 * Status: analysis listing
 */

00413a28 <_ZN9HUDDebugsD0Ev>:
  413a28:	e92d4030 	push	{r4, r5, lr}
  413a2c:	e59f5064 	ldr	r5, [pc, #100]	; 413a98 <_ZN9HUDDebugsD0Ev+0x70>
  413a30:	e59f3064 	ldr	r3, [pc, #100]	; 413a9c <_ZN9HUDDebugsD0Ev+0x74>
  413a34:	e1a04000 	mov	r4, r0
  413a38:	e08f5005 	add	r5, pc, r5
  413a3c:	e590005c 	ldr	r0, [r0, #92]
  413a40:	e24dd00c 	sub	sp, sp, #12	; 0xc
  413a44:	e7953003 	ldr	r3, [r5, r3]
  413a48:	e28d1004 	add	r1, sp, #4	; 0x4
  413a4c:	e240000c 	sub	r0, r0, #12	; 0xc
  413a50:	e2833008 	add	r3, r3, #8	; 0x8
  413a54:	e5843000 	str	r3, [r4]
  413a58:	eb216946 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  413a5c:	e5940058 	ldr	r0, [r4, #88]
  413a60:	e1a0100d 	mov	r1, sp
  413a64:	e240000c 	sub	r0, r0, #12	; 0xc
  413a68:	eb216942 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  413a6c:	e59f302c 	ldr	r3, [pc, #44]	; 413aa0 <_ZN9HUDDebugsD0Ev+0x78>
  413a70:	e1a00004 	mov	r0, r4
  413a74:	e7953003 	ldr	r3, [r5, r3]
  413a78:	e2833008 	add	r3, r3, #8	; 0x8
  413a7c:	e5843000 	str	r3, [r4]
  413a80:	eb13ec13 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413a84:	e1a00004 	mov	r0, r4
  413a88:	ebfde2f5 	bl	38c664 <_ZdlPv>
  413a8c:	e1a00004 	mov	r0, r4
  413a90:	e28dd00c 	add	sp, sp, #12	; 0xc
  413a94:	e8bd8030 	pop	{r4, r5, pc}
  413a98:	00a71a6c 	.word	0x00a71a6c
  413a9c:	000019cc 	.word	0x000019cc
  413aa0:	00003e54 	.word	0x00003e54
