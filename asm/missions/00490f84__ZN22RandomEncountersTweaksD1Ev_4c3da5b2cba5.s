/* _ZN22RandomEncountersTweaksD1Ev
 * RandomEncountersTweaks::~RandomEncountersTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11815
 * Address: 0x00490f84  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:RandomEncountersTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11815
 * Status: analysis listing
 */

00490f84 <_ZN22RandomEncountersTweaksD1Ev>:
  490f84:	e92d4030 	push	{r4, r5, lr}
  490f88:	e59f50ac 	ldr	r5, [pc, #172]	; 49103c <_ZN22RandomEncountersTweaksD1Ev+0xb8>
  490f8c:	e59f30ac 	ldr	r3, [pc, #172]	; 491040 <_ZN22RandomEncountersTweaksD1Ev+0xbc>
  490f90:	e1a04000 	mov	r4, r0
  490f94:	e08f5005 	add	r5, pc, r5
  490f98:	e5900078 	ldr	r0, [r0, #120]
  490f9c:	e24dd024 	sub	sp, sp, #36	; 0x24
  490fa0:	e7953003 	ldr	r3, [r5, r3]
  490fa4:	e28d101c 	add	r1, sp, #28	; 0x1c
  490fa8:	e240000c 	sub	r0, r0, #12	; 0xc
  490fac:	e2833008 	add	r3, r3, #8	; 0x8
  490fb0:	e5843000 	str	r3, [r4]
  490fb4:	eb1f73ef 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  490fb8:	e5940074 	ldr	r0, [r4, #116]
  490fbc:	e28d1018 	add	r1, sp, #24	; 0x18
  490fc0:	e240000c 	sub	r0, r0, #12	; 0xc
  490fc4:	eb1f73eb 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  490fc8:	e5940070 	ldr	r0, [r4, #112]
  490fcc:	e28d1014 	add	r1, sp, #20	; 0x14
  490fd0:	e240000c 	sub	r0, r0, #12	; 0xc
  490fd4:	eb1f73e7 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  490fd8:	e594006c 	ldr	r0, [r4, #108]
  490fdc:	e28d1010 	add	r1, sp, #16	; 0x10
  490fe0:	e240000c 	sub	r0, r0, #12	; 0xc
  490fe4:	eb1f73e3 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  490fe8:	e5940068 	ldr	r0, [r4, #104]
  490fec:	e28d100c 	add	r1, sp, #12	; 0xc
  490ff0:	e240000c 	sub	r0, r0, #12	; 0xc
  490ff4:	eb1f73df 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  490ff8:	e5940064 	ldr	r0, [r4, #100]
  490ffc:	e28d1008 	add	r1, sp, #8	; 0x8
  491000:	e240000c 	sub	r0, r0, #12	; 0xc
  491004:	eb1f73db 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  491008:	e5940060 	ldr	r0, [r4, #96]
  49100c:	e28d1004 	add	r1, sp, #4	; 0x4
  491010:	e240000c 	sub	r0, r0, #12	; 0xc
  491014:	eb1f73d7 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  491018:	e59f3024 	ldr	r3, [pc, #36]	; 491044 <_ZN22RandomEncountersTweaksD1Ev+0xc0>
  49101c:	e1a00004 	mov	r0, r4
  491020:	e7953003 	ldr	r3, [r5, r3]
  491024:	e2833008 	add	r3, r3, #8	; 0x8
  491028:	e5843000 	str	r3, [r4]
  49102c:	eb11f6a8 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  491030:	e1a00004 	mov	r0, r4
  491034:	e28dd024 	add	sp, sp, #36	; 0x24
  491038:	e8bd8030 	pop	{r4, r5, pc}
  49103c:	009f4510 	.word	0x009f4510
  491040:	00002f6c 	.word	0x00002f6c
  491044:	00003e54 	.word	0x00003e54
