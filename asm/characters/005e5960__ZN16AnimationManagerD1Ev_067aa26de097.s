/* _ZN16AnimationManagerD1Ev
 * AnimationManager::~AnimationManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34263
 * Address: 0x005e5960  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34263
 * Status: analysis listing
 */

005e5960 <_ZN16AnimationManagerD1Ev>:
  5e5960:	e59f3080 	ldr	r3, [pc, #128]	; 5e59e8 <_ZN16AnimationManagerD1Ev+0x88>
  5e5964:	e92d0070 	push	{r4, r5, r6}
  5e5968:	e59f607c 	ldr	r6, [pc, #124]	; 5e59ec <_ZN16AnimationManagerD1Ev+0x8c>
  5e596c:	e08f3003 	add	r3, pc, r3
  5e5970:	e7932006 	ldr	r2, [r3, r6]
  5e5974:	e5921004 	ldr	r1, [r2, #4]
  5e5978:	e5924000 	ldr	r4, [r2]
  5e597c:	e1540001 	cmp	r4, r1
  5e5980:	0a000006 	beq	5e59a0 <_ZN16AnimationManagerD1Ev+0x40>
  5e5984:	e59fc064 	ldr	ip, [pc, #100]	; 5e59f0 <_ZN16AnimationManagerD1Ev+0x90>
  5e5988:	e1a02004 	mov	r2, r4
  5e598c:	e793c00c 	ldr	ip, [r3, ip]
  5e5990:	e28cc008 	add	ip, ip, #8	; 0x8
  5e5994:	e482c3b4 	str	ip, [r2], #948
  5e5998:	e1510002 	cmp	r1, r2
  5e599c:	1afffffc 	bne	5e5994 <_ZN16AnimationManagerD1Ev+0x34>
  5e59a0:	e59f504c 	ldr	r5, [pc, #76]	; 5e59f4 <_ZN16AnimationManagerD1Ev+0x94>
  5e59a4:	e7931006 	ldr	r1, [r3, r6]
  5e59a8:	e7932005 	ldr	r2, [r3, r5]
  5e59ac:	e5814004 	str	r4, [r1, #4]
  5e59b0:	e8921004 	ldm	r2, {r2, ip}
  5e59b4:	e152000c 	cmp	r2, ip
  5e59b8:	0a000006 	beq	5e59d8 <_ZN16AnimationManagerD1Ev+0x78>
  5e59bc:	e59f4034 	ldr	r4, [pc, #52]	; 5e59f8 <_ZN16AnimationManagerD1Ev+0x98>
  5e59c0:	e1a01002 	mov	r1, r2
  5e59c4:	e7934004 	ldr	r4, [r3, r4]
  5e59c8:	e2844008 	add	r4, r4, #8	; 0x8
  5e59cc:	e481401c 	str	r4, [r1], #28
  5e59d0:	e15c0001 	cmp	ip, r1
  5e59d4:	1afffffc 	bne	5e59cc <_ZN16AnimationManagerD1Ev+0x6c>
  5e59d8:	e7933005 	ldr	r3, [r3, r5]
  5e59dc:	e5832004 	str	r2, [r3, #4]
  5e59e0:	e8bd0070 	pop	{r4, r5, r6}
  5e59e4:	e12fff1e 	bx	lr
  5e59e8:	0089fb38 	.word	0x0089fb38
  5e59ec:	00004254 	.word	0x00004254
  5e59f0:	00002a0c 	.word	0x00002a0c
  5e59f4:	00003f10 	.word	0x00003f10
  5e59f8:	0000232c 	.word	0x0000232c
