/* _Z10AddTweakerPKcPFPN3glf8debugger9TweakableEvE
 * AddTweaker(char const*, glf::debugger::Tweakable* (*)())
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27659
 * Address: 0x00528d24  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:AddTweaker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27659
 * Status: analysis listing
 */

00528d24 <_Z10AddTweakerPKcPFPN3glf8debugger9TweakableEvE>:
  528d24:	e59f303c 	ldr	r3, [pc, #60]	; 528d68 <_Z10AddTweakerPKcPFPN3glf8debugger9TweakableEvE+0x44>
  528d28:	e3a02000 	mov	r2, #0	; 0x0
  528d2c:	e92d0030 	push	{r4, r5}
  528d30:	e79f4003 	ldr	r4, [pc, r3]
  528d34:	e59f3030 	ldr	r3, [pc, #48]	; 528d6c <_Z10AddTweakerPKcPFPN3glf8debugger9TweakableEvE+0x48>
  528d38:	e79fc003 	ldr	ip, [pc, r3]
  528d3c:	e5943000 	ldr	r3, [r4]
  528d40:	e2835001 	add	r5, r3, #1	; 0x1
  528d44:	e5845000 	str	r5, [r4]
  528d48:	e0834103 	add	r4, r3, r3, lsl #2
  528d4c:	e08c3104 	add	r3, ip, r4, lsl #2
  528d50:	e78c0104 	str	r0, [ip, r4, lsl #2]
  528d54:	e5832010 	str	r2, [r3, #16]
  528d58:	e9830006 	stmib	r3, {r1, r2}
  528d5c:	e583200c 	str	r2, [r3, #12]
  528d60:	e8bd0030 	pop	{r4, r5}
  528d64:	e12fff1e 	bx	lr
  528d68:	0096083c 	.word	0x0096083c
  528d6c:	0095ed00 	.word	0x0095ed00
