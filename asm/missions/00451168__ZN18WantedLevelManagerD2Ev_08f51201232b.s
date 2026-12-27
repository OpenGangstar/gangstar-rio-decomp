/* _ZN18WantedLevelManagerD2Ev
 * WantedLevelManager::~WantedLevelManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27463
 * Address: 0x00451168  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 27463
 * Status: analysis listing
 */

00451168 <_ZN18WantedLevelManagerD2Ev>:
  451168:	e59f309c 	ldr	r3, [pc, #156]	; 45120c <_ZN18WantedLevelManagerD2Ev+0xa4>
  45116c:	e59f209c 	ldr	r2, [pc, #156]	; 451210 <_ZN18WantedLevelManagerD2Ev+0xa8>
  451170:	e92d4070 	push	{r4, r5, r6, lr}
  451174:	e08f3003 	add	r3, pc, r3
  451178:	e5901010 	ldr	r1, [r0, #16]
  45117c:	e1a06000 	mov	r6, r0
  451180:	e7932002 	ldr	r2, [r3, r2]
  451184:	e3510000 	cmp	r1, #0	; 0x0
  451188:	e2822008 	add	r2, r2, #8	; 0x8
  45118c:	e5802000 	str	r2, [r0]
  451190:	d5900014 	ldrle	r0, [r0, #20]
  451194:	da000015 	ble	4511f0 <_ZN18WantedLevelManagerD2Ev+0x88>
  451198:	e5960014 	ldr	r0, [r6, #20]
  45119c:	e3a04000 	mov	r4, #0	; 0x0
  4511a0:	e7903104 	ldr	r3, [r0, r4, lsl #2]
  4511a4:	e3a01000 	mov	r1, #0	; 0x0
  4511a8:	e5932000 	ldr	r2, [r3]
  4511ac:	e5832004 	str	r2, [r3, #4]
  4511b0:	e5960014 	ldr	r0, [r6, #20]
  4511b4:	e7905104 	ldr	r5, [r0, r4, lsl #2]
  4511b8:	e2844001 	add	r4, r4, #1	; 0x1
  4511bc:	e1550001 	cmp	r5, r1
  4511c0:	0a000007 	beq	4511e4 <_ZN18WantedLevelManagerD2Ev+0x7c>
  4511c4:	e5953000 	ldr	r3, [r5]
  4511c8:	e1530001 	cmp	r3, r1
  4511cc:	e1a00003 	mov	r0, r3
  4511d0:	0a000000 	beq	4511d8 <_ZN18WantedLevelManagerD2Ev+0x70>
  4511d4:	ebfcec69 	bl	38c380 <_Z10CustomFreePvi>
  4511d8:	e1a00005 	mov	r0, r5
  4511dc:	ebfced20 	bl	38c664 <_ZdlPv>
  4511e0:	e5960014 	ldr	r0, [r6, #20]
  4511e4:	e5963010 	ldr	r3, [r6, #16]
  4511e8:	e1530004 	cmp	r3, r4
  4511ec:	caffffeb 	bgt	4511a0 <_ZN18WantedLevelManagerD2Ev+0x38>
  4511f0:	e3500000 	cmp	r0, #0	; 0x0
  4511f4:	0a000000 	beq	4511fc <_ZN18WantedLevelManagerD2Ev+0x94>
  4511f8:	ebfced1b 	bl	38c66c <_ZdaPv>
  4511fc:	e3a03000 	mov	r3, #0	; 0x0
  451200:	e1a00006 	mov	r0, r6
  451204:	e5863014 	str	r3, [r6, #20]
  451208:	e8bd8070 	pop	{r4, r5, r6, pc}
  45120c:	00a34330 	.word	0x00a34330
  451210:	00001c0c 	.word	0x00001c0c
