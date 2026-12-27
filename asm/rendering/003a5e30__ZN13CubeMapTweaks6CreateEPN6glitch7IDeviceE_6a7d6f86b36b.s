/* _ZN13CubeMapTweaks6CreateEPN6glitch7IDeviceE
 * CubeMapTweaks::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7722
 * Address: 0x003a5e30  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7722
 * Status: analysis listing
 */

003a5e30 <_ZN13CubeMapTweaks6CreateEPN6glitch7IDeviceE>:
  3a5e30:	e59f1070 	ldr	r1, [pc, #112]	; 3a5ea8 <_ZN13CubeMapTweaks6CreateEPN6glitch7IDeviceE+0x78>
  3a5e34:	e3a03001 	mov	r3, #1	; 0x1
  3a5e38:	e92d4070 	push	{r4, r5, r6, lr}
  3a5e3c:	e300269b 	movw	r2, #1691	; 0x69b
  3a5e40:	e1a04000 	mov	r4, r0
  3a5e44:	e08f1001 	add	r1, pc, r1
  3a5e48:	e3a00058 	mov	r0, #88	; 0x58
  3a5e4c:	e59f5058 	ldr	r5, [pc, #88]	; 3a5eac <_ZN13CubeMapTweaks6CreateEPN6glitch7IDeviceE+0x7c>
  3a5e50:	ebff9915 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a5e54:	e08f5005 	add	r5, pc, r5
  3a5e58:	e1a06000 	mov	r6, r0
  3a5e5c:	eb15a2d4 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a5e60:	e59f3048 	ldr	r3, [pc, #72]	; 3a5eb0 <_ZN13CubeMapTweaks6CreateEPN6glitch7IDeviceE+0x80>
  3a5e64:	e1a00006 	mov	r0, r6
  3a5e68:	e59f1044 	ldr	r1, [pc, #68]	; 3a5eb4 <_ZN13CubeMapTweaks6CreateEPN6glitch7IDeviceE+0x84>
  3a5e6c:	e3a02008 	mov	r2, #8	; 0x8
  3a5e70:	e5864054 	str	r4, [r6, #84]
  3a5e74:	e7953003 	ldr	r3, [r5, r3]
  3a5e78:	e08f1001 	add	r1, pc, r1
  3a5e7c:	e0833002 	add	r3, r3, r2
  3a5e80:	e4803040 	str	r3, [r0], #64
  3a5e84:	eb2327bf 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a5e88:	e59f3028 	ldr	r3, [pc, #40]	; 3a5eb8 <_ZN13CubeMapTweaks6CreateEPN6glitch7IDeviceE+0x88>
  3a5e8c:	e59f1028 	ldr	r1, [pc, #40]	; 3a5ebc <_ZN13CubeMapTweaks6CreateEPN6glitch7IDeviceE+0x8c>
  3a5e90:	e1a00006 	mov	r0, r6
  3a5e94:	e7952003 	ldr	r2, [r5, r3]
  3a5e98:	e08f1001 	add	r1, pc, r1
  3a5e9c:	ebff9656 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5ea0:	e1a00006 	mov	r0, r6
  3a5ea4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a5ea8:	0098520c 	.word	0x0098520c
  3a5eac:	00adf650 	.word	0x00adf650
  3a5eb0:	00002408 	.word	0x00002408
  3a5eb4:	00986a54 	.word	0x00986a54
  3a5eb8:	00003c10 	.word	0x00003c10
  3a5ebc:	00986a40 	.word	0x00986a40
