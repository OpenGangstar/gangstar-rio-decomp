/* _ZN16InGameTextLayout18setInGameTextStuntEi
 * InGameTextLayout::setInGameTextStunt(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18573
 * Address: 0x005bde50  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18573
 * Status: analysis listing
 */

005bde50 <_ZN16InGameTextLayout18setInGameTextStuntEi>:
  5bde50:	e59f20c0 	ldr	r2, [pc, #192]	; 5bdf18 <_ZN16InGameTextLayout18setInGameTextStuntEi+0xc8>
  5bde54:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bde58:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bde5c:	e79f6002 	ldr	r6, [pc, r2]
  5bde60:	e59f20b4 	ldr	r2, [pc, #180]	; 5bdf1c <_ZN16InGameTextLayout18setInGameTextStuntEi+0xcc>
  5bde64:	e1a0a000 	mov	sl, r0
  5bde68:	e5960000 	ldr	r0, [r6]
  5bde6c:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5bde70:	e79f2002 	ldr	r2, [pc, r2]
  5bde74:	e3403001 	movt	r3, #1	; 0x1
  5bde78:	e3a07000 	mov	r7, #0	; 0x0
  5bde7c:	e28d5020 	add	r5, sp, #32	; 0x20
  5bde80:	e5922000 	ldr	r2, [r2]
  5bde84:	e3a08002 	mov	r8, #2	; 0x2
  5bde88:	e58d0044 	str	r0, [sp, #68]
  5bde8c:	e1a0400d 	mov	r4, sp
  5bde90:	e7920003 	ldr	r0, [r2, r3]
  5bde94:	ebfd99ab 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bde98:	e5cd7000 	strb	r7, [sp]
  5bde9c:	e5cd7001 	strb	r7, [sp, #1]
  5bdea0:	e1a01000 	mov	r1, r0
  5bdea4:	e1a0000d 	mov	r0, sp
  5bdea8:	eb116cff 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bdeac:	eeb37b03 	fconstd	d7, #51
  5bdeb0:	e59a1004 	ldr	r1, [sl, #4]
  5bdeb4:	e1a00005 	mov	r0, r5
  5bdeb8:	e5cd700d 	strb	r7, [sp, #13]
  5bdebc:	e5cd800c 	strb	r8, [sp, #12]
  5bdec0:	ed8d7b04 	vstr	d7, [sp, #16]
  5bdec4:	ed8d7b06 	vstr	d7, [sp, #24]
  5bdec8:	eb11814e 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bdecc:	e59f104c 	ldr	r1, [pc, #76]	; 5bdf20 <_ZN16InGameTextLayout18setInGameTextStuntEi+0xd0>
  5bded0:	e1a03008 	mov	r3, r8
  5bded4:	e1a0200d 	mov	r2, sp
  5bded8:	e1a00005 	mov	r0, r5
  5bdedc:	e08f1001 	add	r1, pc, r1
  5bdee0:	eb0f7311 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bdee4:	e1a00005 	mov	r0, r5
  5bdee8:	eb0f6ebe 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bdeec:	e28d000c 	add	r0, sp, #12	; 0xc
  5bdef0:	eb116a74 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bdef4:	e1a0000d 	mov	r0, sp
  5bdef8:	eb116a72 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bdefc:	e59d2044 	ldr	r2, [sp, #68]
  5bdf00:	e5963000 	ldr	r3, [r6]
  5bdf04:	e1520003 	cmp	r2, r3
  5bdf08:	1a000001 	bne	5bdf14 <_ZN16InGameTextLayout18setInGameTextStuntEi+0xc4>
  5bdf0c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5bdf10:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bdf14:	ebf6cac4 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bdf18:	008cb680 	.word	0x008cb680
  5bdf1c:	008cbe14 	.word	0x008cbe14
  5bdf20:	00793a6c 	.word	0x00793a6c
