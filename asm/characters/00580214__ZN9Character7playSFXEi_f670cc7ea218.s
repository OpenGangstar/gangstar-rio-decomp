/* _ZN9Character7playSFXEi
 * Character::playSFX(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 878
 * Address: 0x00580214  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 878
 * Status: analysis listing
 */

00580214 <_ZN9Character7playSFXEi>:
  580214:	e59f3054 	ldr	r3, [pc, #84]	; 580270 <_ZN9Character7playSFXEi+0x5c>
  580218:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  58021c:	e79f4003 	ldr	r4, [pc, r3]
  580220:	e1a06000 	mov	r6, r0
  580224:	e1a05001 	mov	r5, r1
  580228:	e5947000 	ldr	r7, [r4]
  58022c:	e3570000 	cmp	r7, #0	; 0x0
  580230:	0a000004 	beq	580248 <_ZN9Character7playSFXEi+0x34>
  580234:	e1a00007 	mov	r0, r7
  580238:	e1a01006 	mov	r1, r6
  58023c:	e1a02005 	mov	r2, r5
  580240:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  580244:	eafef2af 	b	53cd08 <_ZNK19CharacterSFXManager7playSFXEP9Characteri>
  580248:	e59f1024 	ldr	r1, [pc, #36]	; 580274 <_ZN9Character7playSFXEi+0x60>
  58024c:	e3a02031 	mov	r2, #49	; 0x31
  580250:	e3a03001 	mov	r3, #1	; 0x1
  580254:	e3a00014 	mov	r0, #20	; 0x14
  580258:	e08f1001 	add	r1, pc, r1
  58025c:	ebf83012 	bl	38c2ac <_Z11CustomAllocjPKcii>
  580260:	e1a07000 	mov	r7, r0
  580264:	ebfeecb9 	bl	53b550 <_ZN19CharacterSFXManagerC1Ev>
  580268:	e5847000 	str	r7, [r4]
  58026c:	eafffff0 	b	580234 <_ZN9Character7playSFXEi+0x20>
  580270:	009066b8 	.word	0x009066b8
  580274:	007bab84 	.word	0x007bab84
