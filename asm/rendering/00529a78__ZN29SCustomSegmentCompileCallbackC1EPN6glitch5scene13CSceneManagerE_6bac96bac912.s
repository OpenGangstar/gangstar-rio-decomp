/* _ZN29SCustomSegmentCompileCallbackC1EPN6glitch5scene13CSceneManagerE
 * SCustomSegmentCompileCallback::SCustomSegmentCompileCallback(glitch::scene::CSceneManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30386
 * Address: 0x00529a78  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomSegmentCompileCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30386
 * Status: analysis listing
 */

00529a78 <_ZN29SCustomSegmentCompileCallbackC1EPN6glitch5scene13CSceneManagerE>:
  529a78:	e59fc054 	ldr	ip, [pc, #84]	; 529ad4 <_ZN29SCustomSegmentCompileCallbackC1EPN6glitch5scene13CSceneManagerE+0x5c>
  529a7c:	e59f2054 	ldr	r2, [pc, #84]	; 529ad8 <_ZN29SCustomSegmentCompileCallbackC1EPN6glitch5scene13CSceneManagerE+0x60>
  529a80:	e08fc00c 	add	ip, pc, ip
  529a84:	e5801010 	str	r1, [r0, #16]
  529a88:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  529a8c:	e79c2002 	ldr	r2, [ip, r2]
  529a90:	e3a04000 	mov	r4, #0	; 0x0
  529a94:	e2801018 	add	r1, r0, #24	; 0x18
  529a98:	e282c050 	add	ip, r2, #80	; 0x50
  529a9c:	e5804028 	str	r4, [r0, #40]
  529aa0:	e580c00c 	str	ip, [r0, #12]
  529aa4:	e282c008 	add	ip, r2, #8	; 0x8
  529aa8:	e5801024 	str	r1, [r0, #36]
  529aac:	e580c000 	str	ip, [r0]
  529ab0:	e282c028 	add	ip, r2, #40	; 0x28
  529ab4:	e5804018 	str	r4, [r0, #24]
  529ab8:	e282203c 	add	r2, r2, #60	; 0x3c
  529abc:	e580c004 	str	ip, [r0, #4]
  529ac0:	e5802008 	str	r2, [r0, #8]
  529ac4:	e580401c 	str	r4, [r0, #28]
  529ac8:	e5801020 	str	r1, [r0, #32]
  529acc:	e8bd0010 	pop	{r4}
  529ad0:	e12fff1e 	bx	lr
  529ad4:	0095ba24 	.word	0x0095ba24
  529ad8:	00004650 	.word	0x00004650
