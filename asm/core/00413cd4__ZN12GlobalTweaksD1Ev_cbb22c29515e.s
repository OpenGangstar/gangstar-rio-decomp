/* _ZN12GlobalTweaksD1Ev
 * GlobalTweaks::~GlobalTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5484
 * Address: 0x00413cd4  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlobalTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5484
 * Status: analysis listing
 */

00413cd4 <_ZN12GlobalTweaksD1Ev>:
  413cd4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  413cd8:	e59f50dc 	ldr	r5, [pc, #220]	; 413dbc <_ZN12GlobalTweaksD1Ev+0xe8>
  413cdc:	e59f30dc 	ldr	r3, [pc, #220]	; 413dc0 <_ZN12GlobalTweaksD1Ev+0xec>
  413ce0:	e1a04000 	mov	r4, r0
  413ce4:	e08f5005 	add	r5, pc, r5
  413ce8:	e5900070 	ldr	r0, [r0, #112]
  413cec:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  413cf0:	e7953003 	ldr	r3, [r5, r3]
  413cf4:	e28d1014 	add	r1, sp, #20	; 0x14
  413cf8:	e240000c 	sub	r0, r0, #12	; 0xc
  413cfc:	e2833008 	add	r3, r3, #8	; 0x8
  413d00:	e5843000 	str	r3, [r4]
  413d04:	eb21689b 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  413d08:	e594006c 	ldr	r0, [r4, #108]
  413d0c:	e28d1010 	add	r1, sp, #16	; 0x10
  413d10:	e240000c 	sub	r0, r0, #12	; 0xc
  413d14:	eb216897 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  413d18:	e5940068 	ldr	r0, [r4, #104]
  413d1c:	e28d100c 	add	r1, sp, #12	; 0xc
  413d20:	e240000c 	sub	r0, r0, #12	; 0xc
  413d24:	eb216893 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  413d28:	e59f3094 	ldr	r3, [pc, #148]	; 413dc4 <_ZN12GlobalTweaksD1Ev+0xf0>
  413d2c:	e5947064 	ldr	r7, [r4, #100]
  413d30:	e7956003 	ldr	r6, [r5, r3]
  413d34:	e247700c 	sub	r7, r7, #12	; 0xc
  413d38:	e1570006 	cmp	r7, r6
  413d3c:	1a00000c 	bne	413d74 <_ZN12GlobalTweaksD1Ev+0xa0>
  413d40:	e5947060 	ldr	r7, [r4, #96]
  413d44:	e247700c 	sub	r7, r7, #12	; 0xc
  413d48:	e1560007 	cmp	r6, r7
  413d4c:	1a000011 	bne	413d98 <_ZN12GlobalTweaksD1Ev+0xc4>
  413d50:	e59f3070 	ldr	r3, [pc, #112]	; 413dc8 <_ZN12GlobalTweaksD1Ev+0xf4>
  413d54:	e1a00004 	mov	r0, r4
  413d58:	e7953003 	ldr	r3, [r5, r3]
  413d5c:	e2833008 	add	r3, r3, #8	; 0x8
  413d60:	e5843000 	str	r3, [r4]
  413d64:	eb13eb5a 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  413d68:	e1a00004 	mov	r0, r4
  413d6c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  413d70:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  413d74:	e2870008 	add	r0, r7, #8	; 0x8
  413d78:	e3e01000 	mvn	r1, #0	; 0x0
  413d7c:	eb21c057 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  413d80:	e3500000 	cmp	r0, #0	; 0x0
  413d84:	caffffed 	bgt	413d40 <_ZN12GlobalTweaksD1Ev+0x6c>
  413d88:	e1a00007 	mov	r0, r7
  413d8c:	e28d1008 	add	r1, sp, #8	; 0x8
  413d90:	eb216877 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  413d94:	eaffffe9 	b	413d40 <_ZN12GlobalTweaksD1Ev+0x6c>
  413d98:	e2870008 	add	r0, r7, #8	; 0x8
  413d9c:	e3e01000 	mvn	r1, #0	; 0x0
  413da0:	eb21c04e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  413da4:	e3500000 	cmp	r0, #0	; 0x0
  413da8:	caffffe8 	bgt	413d50 <_ZN12GlobalTweaksD1Ev+0x7c>
  413dac:	e1a00007 	mov	r0, r7
  413db0:	e28d1004 	add	r1, sp, #4	; 0x4
  413db4:	eb21686e 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  413db8:	eaffffe4 	b	413d50 <_ZN12GlobalTweaksD1Ev+0x7c>
  413dbc:	00a717c0 	.word	0x00a717c0
  413dc0:	0000180c 	.word	0x0000180c
  413dc4:	00004b4c 	.word	0x00004b4c
  413dc8:	00003e54 	.word	0x00003e54
