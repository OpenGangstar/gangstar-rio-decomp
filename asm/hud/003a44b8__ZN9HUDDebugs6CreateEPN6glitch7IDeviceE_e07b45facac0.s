/* _ZN9HUDDebugs6CreateEPN6glitch7IDeviceE
 * HUDDebugs::Create(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25071
 * Address: 0x003a44b8  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HUDDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25071
 * Status: analysis listing
 */

003a44b8 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE>:
  3a44b8:	e59f10d4 	ldr	r1, [pc, #212]	; 3a4594 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xdc>
  3a44bc:	e3a03001 	mov	r3, #1	; 0x1
  3a44c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3a44c4:	e3002503 	movw	r2, #1283	; 0x503
  3a44c8:	e1a05000 	mov	r5, r0
  3a44cc:	e08f1001 	add	r1, pc, r1
  3a44d0:	e3a00060 	mov	r0, #96	; 0x60
  3a44d4:	e59f60bc 	ldr	r6, [pc, #188]	; 3a4598 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xe0>
  3a44d8:	ebff9f73 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3a44dc:	e08f6006 	add	r6, pc, r6
  3a44e0:	e1a04000 	mov	r4, r0
  3a44e4:	eb15a932 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  3a44e8:	e59fc0ac 	ldr	ip, [pc, #172]	; 3a459c <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xe4>
  3a44ec:	e3a02003 	mov	r2, #3	; 0x3
  3a44f0:	e59f30a8 	ldr	r3, [pc, #168]	; 3a45a0 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xe8>
  3a44f4:	e2840040 	add	r0, r4, #64	; 0x40
  3a44f8:	e59f10a4 	ldr	r1, [pc, #164]	; 3a45a4 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xec>
  3a44fc:	e796c00c 	ldr	ip, [r6, ip]
  3a4500:	e7963003 	ldr	r3, [r6, r3]
  3a4504:	e08f1001 	add	r1, pc, r1
  3a4508:	e28cc008 	add	ip, ip, #8	; 0x8
  3a450c:	e5845054 	str	r5, [r4, #84]
  3a4510:	e584c000 	str	ip, [r4]
  3a4514:	e283300c 	add	r3, r3, #12	; 0xc
  3a4518:	e584305c 	str	r3, [r4, #92]
  3a451c:	e5843058 	str	r3, [r4, #88]
  3a4520:	eb232e18 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  3a4524:	e59f307c 	ldr	r3, [pc, #124]	; 3a45a8 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xf0>
  3a4528:	e59f107c 	ldr	r1, [pc, #124]	; 3a45ac <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xf4>
  3a452c:	e1a00004 	mov	r0, r4
  3a4530:	e59f5078 	ldr	r5, [pc, #120]	; 3a45b0 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xf8>
  3a4534:	e7967003 	ldr	r7, [r6, r3]
  3a4538:	e08f1001 	add	r1, pc, r1
  3a453c:	e08f5005 	add	r5, pc, r5
  3a4540:	e1a02007 	mov	r2, r7
  3a4544:	ebff9cdf 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a4548:	e59f1064 	ldr	r1, [pc, #100]	; 3a45b4 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0xfc>
  3a454c:	e1a02007 	mov	r2, r7
  3a4550:	e1a00004 	mov	r0, r4
  3a4554:	e08f1001 	add	r1, pc, r1
  3a4558:	ebff9cda 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  3a455c:	e59f3054 	ldr	r3, [pc, #84]	; 3a45b8 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0x100>
  3a4560:	e1a00004 	mov	r0, r4
  3a4564:	e1a01005 	mov	r1, r5
  3a4568:	e7962003 	ldr	r2, [r6, r3]
  3a456c:	ebff9c6f 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  3a4570:	e59f2044 	ldr	r2, [pc, #68]	; 3a45bc <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0x104>
  3a4574:	e59f3044 	ldr	r3, [pc, #68]	; 3a45c0 <_ZN9HUDDebugs6CreateEPN6glitch7IDeviceE+0x108>
  3a4578:	e1a00004 	mov	r0, r4
  3a457c:	e1a01005 	mov	r1, r5
  3a4580:	e08f2002 	add	r2, pc, r2
  3a4584:	e08f3003 	add	r3, pc, r3
  3a4588:	ebff9d67 	bl	38bb2c <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_>
  3a458c:	e1a00004 	mov	r0, r4
  3a4590:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3a4594:	00986b84 	.word	0x00986b84
  3a4598:	00ae0fc8 	.word	0x00ae0fc8
  3a459c:	000019cc 	.word	0x000019cc
  3a45a0:	00004b4c 	.word	0x00004b4c
  3a45a4:	00987b1c 	.word	0x00987b1c
  3a45a8:	00003e14 	.word	0x00003e14
  3a45ac:	00987aec 	.word	0x00987aec
  3a45b0:	009ac4c8 	.word	0x009ac4c8
  3a45b4:	00987adc 	.word	0x00987adc
  3a45b8:	00003750 	.word	0x00003750
  3a45bc:	00987ac0 	.word	0x00987ac0
  3a45c0:	009cff60 	.word	0x009cff60
