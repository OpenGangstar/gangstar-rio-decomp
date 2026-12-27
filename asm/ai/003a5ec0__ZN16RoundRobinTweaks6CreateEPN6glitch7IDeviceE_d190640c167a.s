/* _ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE
 * RoundRobinTweaks::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2685
 * Address: 0x003a5ec0  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:RoundRobinTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2685
 * Status: analysis listing
 */

003a5ec0 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE>:
  3a5ec0:	e59f10d4 	ldr	r1, [pc, #212]	; 3a5f9c <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xdc>
  3a5ec4:	e3a03001 	mov	r3, #1	; 0x1
  3a5ec8:	e92d4070 	push	{r4, r5, r6, lr}
  3a5ecc:	e3002702 	movw	r2, #1794	; 0x702
  3a5ed0:	e1a04000 	mov	r4, r0
  3a5ed4:	e08f1001 	add	r1, pc, r1
  3a5ed8:	e3a00058 	mov	r0, #88	; 0x58
  3a5edc:	e59f60bc 	ldr	r6, [pc, #188]	; 3a5fa0 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xe0>
  3a5ee0:	ebff98f1 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a5ee4:	e08f6006 	add	r6, pc, r6
  3a5ee8:	e1a05000 	mov	r5, r0
  3a5eec:	eb15a2b0 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a5ef0:	e59f30ac 	ldr	r3, [pc, #172]	; 3a5fa4 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xe4>
  3a5ef4:	e1a00005 	mov	r0, r5
  3a5ef8:	e59f10a8 	ldr	r1, [pc, #168]	; 3a5fa8 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xe8>
  3a5efc:	e3a0200b 	mov	r2, #11	; 0xb
  3a5f00:	e5854054 	str	r4, [r5, #84]
  3a5f04:	e7963003 	ldr	r3, [r6, r3]
  3a5f08:	e08f1001 	add	r1, pc, r1
  3a5f0c:	e2833008 	add	r3, r3, #8	; 0x8
  3a5f10:	e4803040 	str	r3, [r0], #64
  3a5f14:	eb23279b 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a5f18:	e59f108c 	ldr	r1, [pc, #140]	; 3a5fac <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xec>
  3a5f1c:	e1a00005 	mov	r0, r5
  3a5f20:	e08f1001 	add	r1, pc, r1
  3a5f24:	ebff973d 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  3a5f28:	e59f3080 	ldr	r3, [pc, #128]	; 3a5fb0 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xf0>
  3a5f2c:	e59f1080 	ldr	r1, [pc, #128]	; 3a5fb4 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xf4>
  3a5f30:	e1a00005 	mov	r0, r5
  3a5f34:	e7962003 	ldr	r2, [r6, r3]
  3a5f38:	e08f1001 	add	r1, pc, r1
  3a5f3c:	ebff9694 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a5f40:	e59f3070 	ldr	r3, [pc, #112]	; 3a5fb8 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xf8>
  3a5f44:	e59f1070 	ldr	r1, [pc, #112]	; 3a5fbc <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0xfc>
  3a5f48:	e1a00005 	mov	r0, r5
  3a5f4c:	e7962003 	ldr	r2, [r6, r3]
  3a5f50:	e08f1001 	add	r1, pc, r1
  3a5f54:	ebff968e 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  3a5f58:	e59f3060 	ldr	r3, [pc, #96]	; 3a5fc0 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0x100>
  3a5f5c:	e59f1060 	ldr	r1, [pc, #96]	; 3a5fc4 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0x104>
  3a5f60:	e1a00005 	mov	r0, r5
  3a5f64:	e7962003 	ldr	r2, [r6, r3]
  3a5f68:	e08f1001 	add	r1, pc, r1
  3a5f6c:	ebff95ef 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a5f70:	e59f3050 	ldr	r3, [pc, #80]	; 3a5fc8 <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0x108>
  3a5f74:	e59f1050 	ldr	r1, [pc, #80]	; 3a5fcc <_ZN16RoundRobinTweaks6CreateEPN6glitch7IDeviceE+0x10c>
  3a5f78:	e1a00005 	mov	r0, r5
  3a5f7c:	e7962003 	ldr	r2, [r6, r3]
  3a5f80:	e08f1001 	add	r1, pc, r1
  3a5f84:	ebff961c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  3a5f88:	e595303c 	ldr	r3, [r5, #60]
  3a5f8c:	e1a00005 	mov	r0, r5
  3a5f90:	e593301c 	ldr	r3, [r3, #28]
  3a5f94:	e585303c 	str	r3, [r5, #60]
  3a5f98:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a5f9c:	0098517c 	.word	0x0098517c
  3a5fa0:	00adf5c0 	.word	0x00adf5c0
  3a5fa4:	00000dec 	.word	0x00000dec
  3a5fa8:	009869e8 	.word	0x009869e8
  3a5fac:	009869dc 	.word	0x009869dc
  3a5fb0:	00003cac 	.word	0x00003cac
  3a5fb4:	00986a04 	.word	0x00986a04
  3a5fb8:	00000fa0 	.word	0x00000fa0
  3a5fbc:	00986a0c 	.word	0x00986a0c
  3a5fc0:	000037a4 	.word	0x000037a4
  3a5fc4:	00986a10 	.word	0x00986a10
  3a5fc8:	00002a8c 	.word	0x00002a8c
  3a5fcc:	00986a1c 	.word	0x00986a1c
