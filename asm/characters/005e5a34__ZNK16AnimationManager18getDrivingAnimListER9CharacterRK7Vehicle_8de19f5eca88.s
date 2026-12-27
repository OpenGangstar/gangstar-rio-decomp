/* _ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle
 * AnimationManager::getDrivingAnimList(Character&, Vehicle const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30448
 * Address: 0x005e5a34  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30448
 * Status: analysis listing
 */

005e5a34 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>:
  5e5a34:	e59fc020 	ldr	ip, [pc, #32]	; 5e5a5c <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle+0x28>
  5e5a38:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5e5a3c:	e79fc00c 	ldr	ip, [pc, ip]
  5e5a40:	e59230e4 	ldr	r3, [r2, #228]
  5e5a44:	e3a04fed 	mov	r4, #948	; 0x3b4
  5e5a48:	e59cc000 	ldr	ip, [ip]
  5e5a4c:	e2812070 	add	r2, r1, #112	; 0x70
  5e5a50:	e023c394 	mla	r3, r4, r3, ip
  5e5a54:	e8bd0010 	pop	{r4}
  5e5a58:	ea000000 	b	5e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>
  5e5a5c:	008a3cbc 	.word	0x008a3cbc
