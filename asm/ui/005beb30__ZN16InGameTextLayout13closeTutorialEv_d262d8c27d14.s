/* _ZN16InGameTextLayout13closeTutorialEv
 * InGameTextLayout::closeTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22065
 * Address: 0x005beb30  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22065
 * Status: analysis listing
 */

005beb30 <_ZN16InGameTextLayout13closeTutorialEv>:
  5beb30:	e59f305c 	ldr	r3, [pc, #92]	; 5beb94 <_ZN16InGameTextLayout13closeTutorialEv+0x64>
  5beb34:	e92d4030 	push	{r4, r5, lr}
  5beb38:	e79f5003 	ldr	r5, [pc, r3]
  5beb3c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5beb40:	e5953000 	ldr	r3, [r5]
  5beb44:	e1a0400d 	mov	r4, sp
  5beb48:	e58d3024 	str	r3, [sp, #36]
  5beb4c:	e5901004 	ldr	r1, [r0, #4]
  5beb50:	e1a0000d 	mov	r0, sp
  5beb54:	eb117e2b 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5beb58:	e59f1038 	ldr	r1, [pc, #56]	; 5beb98 <_ZN16InGameTextLayout13closeTutorialEv+0x68>
  5beb5c:	e3a02000 	mov	r2, #0	; 0x0
  5beb60:	e1a0000d 	mov	r0, sp
  5beb64:	e1a03002 	mov	r3, r2
  5beb68:	e08f1001 	add	r1, pc, r1
  5beb6c:	eb0f6fee 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5beb70:	e1a0000d 	mov	r0, sp
  5beb74:	eb0f6b9b 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5beb78:	e59d2024 	ldr	r2, [sp, #36]
  5beb7c:	e5953000 	ldr	r3, [r5]
  5beb80:	e1520003 	cmp	r2, r3
  5beb84:	1a000001 	bne	5beb90 <_ZN16InGameTextLayout13closeTutorialEv+0x60>
  5beb88:	e28dd02c 	add	sp, sp, #44	; 0x2c
  5beb8c:	e8bd8030 	pop	{r4, r5, pc}
  5beb90:	ebf6c7a5 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5beb94:	008ca9a4 	.word	0x008ca9a4
  5beb98:	00792ea4 	.word	0x00792ea4
