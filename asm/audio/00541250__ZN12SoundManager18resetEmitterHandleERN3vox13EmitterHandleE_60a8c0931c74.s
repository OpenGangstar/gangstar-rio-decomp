/* _ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE
 * SoundManager::resetEmitterHandle(vox::EmitterHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14762
 * Address: 0x00541250  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 14762
 * Status: analysis listing
 */

00541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>:
  541250:	e59f205c 	ldr	r2, [pc, #92]	; 5412b4 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE+0x64>
  541254:	e1a00001 	mov	r0, r1
  541258:	e59fc058 	ldr	ip, [pc, #88]	; 5412b8 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE+0x68>
  54125c:	e3a03000 	mov	r3, #0	; 0x0
  541260:	e08f2002 	add	r2, pc, r2
  541264:	e92d40d0 	push	{r4, r6, r7, lr}
  541268:	e24dd028 	sub	sp, sp, #40	; 0x28
  54126c:	e792c00c 	ldr	ip, [r2, ip]
  541270:	e28d4028 	add	r4, sp, #40	; 0x28
  541274:	e1a0100d 	mov	r1, sp
  541278:	e58d3020 	str	r3, [sp, #32]
  54127c:	e28cc008 	add	ip, ip, #8	; 0x8
  541280:	e3e06000 	mvn	r6, #0	; 0x0
  541284:	e3e07000 	mvn	r7, #0	; 0x0
  541288:	e524c028 	str	ip, [r4, #-40]!
  54128c:	e1cd60f8 	strd	r6, [sp, #8]
  541290:	e58d3010 	str	r3, [sp, #16]
  541294:	e58d3014 	str	r3, [sp, #20]
  541298:	e58d3018 	str	r3, [sp, #24]
  54129c:	e58d301c 	str	r3, [sp, #28]
  5412a0:	eb0f5db7 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5412a4:	e1a0000d 	mov	r0, sp
  5412a8:	eb0f5d52 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5412ac:	e28dd028 	add	sp, sp, #40	; 0x28
  5412b0:	e8bd80d0 	pop	{r4, r6, r7, pc}
  5412b4:	00944244 	.word	0x00944244
  5412b8:	00002e28 	.word	0x00002e28
