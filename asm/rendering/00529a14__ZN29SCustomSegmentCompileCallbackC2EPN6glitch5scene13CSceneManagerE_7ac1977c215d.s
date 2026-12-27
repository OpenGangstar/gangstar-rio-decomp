/* _ZN29SCustomSegmentCompileCallbackC2EPN6glitch5scene13CSceneManagerE
 * SCustomSegmentCompileCallback::SCustomSegmentCompileCallback(glitch::scene::CSceneManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35828
 * Address: 0x00529a14  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomSegmentCompileCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35828
 * Status: analysis listing
 */

00529a14 <_ZN29SCustomSegmentCompileCallbackC2EPN6glitch5scene13CSceneManagerE>:
  529a14:	e59fc054 	ldr	ip, [pc, #84]	; 529a70 <_ZN29SCustomSegmentCompileCallbackC2EPN6glitch5scene13CSceneManagerE+0x5c>
  529a18:	e59f2054 	ldr	r2, [pc, #84]	; 529a74 <_ZN29SCustomSegmentCompileCallbackC2EPN6glitch5scene13CSceneManagerE+0x60>
  529a1c:	e08fc00c 	add	ip, pc, ip
  529a20:	e5801010 	str	r1, [r0, #16]
  529a24:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  529a28:	e79c2002 	ldr	r2, [ip, r2]
  529a2c:	e3a04000 	mov	r4, #0	; 0x0
  529a30:	e2801018 	add	r1, r0, #24	; 0x18
  529a34:	e282c050 	add	ip, r2, #80	; 0x50
  529a38:	e5804028 	str	r4, [r0, #40]
  529a3c:	e580c00c 	str	ip, [r0, #12]
  529a40:	e282c008 	add	ip, r2, #8	; 0x8
  529a44:	e5801024 	str	r1, [r0, #36]
  529a48:	e580c000 	str	ip, [r0]
  529a4c:	e282c028 	add	ip, r2, #40	; 0x28
  529a50:	e5804018 	str	r4, [r0, #24]
  529a54:	e282203c 	add	r2, r2, #60	; 0x3c
  529a58:	e580c004 	str	ip, [r0, #4]
  529a5c:	e5802008 	str	r2, [r0, #8]
  529a60:	e580401c 	str	r4, [r0, #28]
  529a64:	e5801020 	str	r1, [r0, #32]
  529a68:	e8bd0010 	pop	{r4}
  529a6c:	e12fff1e 	bx	lr
  529a70:	0095ba88 	.word	0x0095ba88
  529a74:	00004650 	.word	0x00004650
