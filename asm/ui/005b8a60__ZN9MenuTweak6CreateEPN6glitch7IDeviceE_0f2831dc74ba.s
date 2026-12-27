/* _ZN9MenuTweak6CreateEPN6glitch7IDeviceE
 * MenuTweak::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9049
 * Address: 0x005b8a60  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9049
 * Status: analysis listing
 */

005b8a60 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE>:
  5b8a60:	e59f10d0 	ldr	r1, [pc, #208]	; 5b8b38 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xd8>
  5b8a64:	e3a03001 	mov	r3, #1	; 0x1
  5b8a68:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5b8a6c:	e3a020b7 	mov	r2, #183	; 0xb7
  5b8a70:	e1a06000 	mov	r6, r0
  5b8a74:	e08f1001 	add	r1, pc, r1
  5b8a78:	e3a00058 	mov	r0, #88	; 0x58
  5b8a7c:	e59f50b8 	ldr	r5, [pc, #184]	; 5b8b3c <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xdc>
  5b8a80:	ebf74e09 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5b8a84:	e59f70b4 	ldr	r7, [pc, #180]	; 5b8b40 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xe0>
  5b8a88:	e08f5005 	add	r5, pc, r5
  5b8a8c:	e08f7007 	add	r7, pc, r7
  5b8a90:	e1a04000 	mov	r4, r0
  5b8a94:	eb0d57c6 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  5b8a98:	e59f30a4 	ldr	r3, [pc, #164]	; 5b8b44 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xe4>
  5b8a9c:	e1a00004 	mov	r0, r4
  5b8aa0:	e59f10a0 	ldr	r1, [pc, #160]	; 5b8b48 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xe8>
  5b8aa4:	e3a02004 	mov	r2, #4	; 0x4
  5b8aa8:	e5846054 	str	r6, [r4, #84]
  5b8aac:	e7953003 	ldr	r3, [r5, r3]
  5b8ab0:	e08f1001 	add	r1, pc, r1
  5b8ab4:	e59f6090 	ldr	r6, [pc, #144]	; 5b8b4c <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xec>
  5b8ab8:	e2833008 	add	r3, r3, #8	; 0x8
  5b8abc:	e4803040 	str	r3, [r0], #64
  5b8ac0:	eb1adcb0 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  5b8ac4:	e59f2084 	ldr	r2, [pc, #132]	; 5b8b50 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xf0>
  5b8ac8:	e59f1084 	ldr	r1, [pc, #132]	; 5b8b54 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xf4>
  5b8acc:	e1a00004 	mov	r0, r4
  5b8ad0:	e1a03007 	mov	r3, r7
  5b8ad4:	e08f6006 	add	r6, pc, r6
  5b8ad8:	e7955002 	ldr	r5, [r5, r2]
  5b8adc:	e08f1001 	add	r1, pc, r1
  5b8ae0:	e1a02005 	mov	r2, r5
  5b8ae4:	eb0033dc 	bl	5c5a5c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_>
  5b8ae8:	e59f1068 	ldr	r1, [pc, #104]	; 5b8b58 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xf8>
  5b8aec:	e1a03007 	mov	r3, r7
  5b8af0:	e1a00004 	mov	r0, r4
  5b8af4:	e2852004 	add	r2, r5, #4	; 0x4
  5b8af8:	e08f1001 	add	r1, pc, r1
  5b8afc:	eb0033d6 	bl	5c5a5c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_>
  5b8b00:	e59f1054 	ldr	r1, [pc, #84]	; 5b8b5c <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0xfc>
  5b8b04:	e1a00004 	mov	r0, r4
  5b8b08:	e2852008 	add	r2, r5, #8	; 0x8
  5b8b0c:	e1a03006 	mov	r3, r6
  5b8b10:	e08f1001 	add	r1, pc, r1
  5b8b14:	eb0033d0 	bl	5c5a5c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_>
  5b8b18:	e59f1040 	ldr	r1, [pc, #64]	; 5b8b60 <_ZN9MenuTweak6CreateEPN6glitch7IDeviceE+0x100>
  5b8b1c:	e1a00004 	mov	r0, r4
  5b8b20:	e285200c 	add	r2, r5, #12	; 0xc
  5b8b24:	e1a03006 	mov	r3, r6
  5b8b28:	e08f1001 	add	r1, pc, r1
  5b8b2c:	eb0033ca 	bl	5c5a5c <_Z16RegisterVariableIiEvPN6glitch8debugger10CTweakableEPKcRT_S5_>
  5b8b30:	e1a00004 	mov	r0, r4
  5b8b34:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5b8b38:	00798d44 	.word	0x00798d44
  5b8b3c:	008cca1c 	.word	0x008cca1c
  5b8b40:	00798d70 	.word	0x00798d70
  5b8b44:	00000fe4 	.word	0x00000fe4
  5b8b48:	00775e90 	.word	0x00775e90
  5b8b4c:	00798d34 	.word	0x00798d34
  5b8b50:	00001014 	.word	0x00001014
  5b8b54:	007fadb0 	.word	0x007fadb0
  5b8b58:	007b5d9c 	.word	0x007b5d9c
  5b8b5c:	00784590 	.word	0x00784590
  5b8b60:	0079a8b8 	.word	0x0079a8b8
