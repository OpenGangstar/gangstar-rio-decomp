/* _ZN16RoundRobinTweaksD1Ev
 * RoundRobinTweaks::~RoundRobinTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33613
 * Address: 0x00413784  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:RoundRobinTweaks
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33613
 * Status: analysis listing
 */

00413784 <_ZN16RoundRobinTweaksD1Ev>:
  413784:	e59f3024 	ldr	r3, [pc, #36]	; 4137b0 <_ZN16RoundRobinTweaksD1Ev+0x2c>
  413788:	e59f2024 	ldr	r2, [pc, #36]	; 4137b4 <_ZN16RoundRobinTweaksD1Ev+0x30>
  41378c:	e08f3003 	add	r3, pc, r3
  413790:	e92d4010 	push	{r4, lr}
  413794:	e7932002 	ldr	r2, [r3, r2]
  413798:	e1a04000 	mov	r4, r0
  41379c:	e2822008 	add	r2, r2, #8	; 0x8
  4137a0:	e5802000 	str	r2, [r0]
  4137a4:	eb13ecca 	bl	90ead4 <_ZN3glf8debugger9TweakableD2Ev>
  4137a8:	e1a00004 	mov	r0, r4
  4137ac:	e8bd8010 	pop	{r4, pc}
  4137b0:	00a71d18 	.word	0x00a71d18
  4137b4:	00003e54 	.word	0x00003e54
