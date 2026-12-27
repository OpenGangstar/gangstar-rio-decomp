/* _ZN16AnimationManager4initEv
 * AnimationManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9918
 * Address: 0x005e59fc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9918
 * Status: analysis listing
 */

005e59fc <_ZN16AnimationManager4initEv>:
  5e59fc:	e59f1028 	ldr	r1, [pc, #40]	; 5e5a2c <_ZN16AnimationManager4initEv+0x30>
  5e5a00:	e92d4010 	push	{r4, lr}
  5e5a04:	e08f1001 	add	r1, pc, r1
  5e5a08:	e1a04000 	mov	r4, r0
  5e5a0c:	eb000111 	bl	5e5e58 <_ZN16AnimationManager14loadAnimationsEPKc>
  5e5a10:	e59f1018 	ldr	r1, [pc, #24]	; 5e5a30 <_ZN16AnimationManager4initEv+0x34>
  5e5a14:	e1a00004 	mov	r0, r4
  5e5a18:	e08f1001 	add	r1, pc, r1
  5e5a1c:	eb0003cf 	bl	5e6960 <_ZN16AnimationManager17loadAnimationSetsEPKc>
  5e5a20:	e3a030eb 	mov	r3, #235	; 0xeb
  5e5a24:	e5843048 	str	r3, [r4, #72]
  5e5a28:	e8bd8010 	pop	{r4, pc}
  5e5a2c:	0076d49c 	.word	0x0076d49c
  5e5a30:	0076d4a4 	.word	0x0076d4a4
