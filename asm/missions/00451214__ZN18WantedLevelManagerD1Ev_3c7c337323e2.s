/* _ZN18WantedLevelManagerD1Ev
 * WantedLevelManager::~WantedLevelManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21096
 * Address: 0x00451214  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 21096
 * Status: analysis listing
 */

00451214 <_ZN18WantedLevelManagerD1Ev>:
  451214:	e59f309c 	ldr	r3, [pc, #156]	; 4512b8 <_ZN18WantedLevelManagerD1Ev+0xa4>
  451218:	e59f209c 	ldr	r2, [pc, #156]	; 4512bc <_ZN18WantedLevelManagerD1Ev+0xa8>
  45121c:	e92d4070 	push	{r4, r5, r6, lr}
  451220:	e08f3003 	add	r3, pc, r3
  451224:	e5901010 	ldr	r1, [r0, #16]
  451228:	e1a06000 	mov	r6, r0
  45122c:	e7932002 	ldr	r2, [r3, r2]
  451230:	e3510000 	cmp	r1, #0	; 0x0
  451234:	e2822008 	add	r2, r2, #8	; 0x8
  451238:	e5802000 	str	r2, [r0]
  45123c:	d5900014 	ldrle	r0, [r0, #20]
  451240:	da000015 	ble	45129c <_ZN18WantedLevelManagerD1Ev+0x88>
  451244:	e5960014 	ldr	r0, [r6, #20]
  451248:	e3a04000 	mov	r4, #0	; 0x0
  45124c:	e7903104 	ldr	r3, [r0, r4, lsl #2]
  451250:	e3a01000 	mov	r1, #0	; 0x0
  451254:	e5932000 	ldr	r2, [r3]
  451258:	e5832004 	str	r2, [r3, #4]
  45125c:	e5960014 	ldr	r0, [r6, #20]
  451260:	e7905104 	ldr	r5, [r0, r4, lsl #2]
  451264:	e2844001 	add	r4, r4, #1	; 0x1
  451268:	e1550001 	cmp	r5, r1
  45126c:	0a000007 	beq	451290 <_ZN18WantedLevelManagerD1Ev+0x7c>
  451270:	e5953000 	ldr	r3, [r5]
  451274:	e1530001 	cmp	r3, r1
  451278:	e1a00003 	mov	r0, r3
  45127c:	0a000000 	beq	451284 <_ZN18WantedLevelManagerD1Ev+0x70>
  451280:	ebfcec3e 	bl	38c380 <_Z10CustomFreePvi>
  451284:	e1a00005 	mov	r0, r5
  451288:	ebfcecf5 	bl	38c664 <_ZdlPv>
  45128c:	e5960014 	ldr	r0, [r6, #20]
  451290:	e5963010 	ldr	r3, [r6, #16]
  451294:	e1530004 	cmp	r3, r4
  451298:	caffffeb 	bgt	45124c <_ZN18WantedLevelManagerD1Ev+0x38>
  45129c:	e3500000 	cmp	r0, #0	; 0x0
  4512a0:	0a000000 	beq	4512a8 <_ZN18WantedLevelManagerD1Ev+0x94>
  4512a4:	ebfcecf0 	bl	38c66c <_ZdaPv>
  4512a8:	e3a03000 	mov	r3, #0	; 0x0
  4512ac:	e1a00006 	mov	r0, r6
  4512b0:	e5863014 	str	r3, [r6, #20]
  4512b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4512b8:	00a34284 	.word	0x00a34284
  4512bc:	00001c0c 	.word	0x00001c0c
