/* _ZN14ScriptCommands11CineFadeOut6updateEi
 * ScriptCommands::CineFadeOut::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26739
 * Address: 0x00605774  Size: 0x1ac
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26739
 * Status: analysis listing
 */

00605774 <_ZN14ScriptCommands11CineFadeOut6updateEi>:
  605774:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  605778:	e59f4180 	ldr	r4, [pc, #384]	; 605900 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x18c>
  60577c:	e59f6180 	ldr	r6, [pc, #384]	; 605904 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x190>
  605780:	e1a05000 	mov	r5, r0
  605784:	e08f4004 	add	r4, pc, r4
  605788:	e1a07001 	mov	r7, r1
  60578c:	e7943006 	ldr	r3, [r4, r6]
  605790:	e5d33000 	ldrb	r3, [r3]
  605794:	e3530000 	cmp	r3, #0	; 0x0
  605798:	1a00001f 	bne	60581c <_ZN14ScriptCommands11CineFadeOut6updateEi+0xa8>
  60579c:	e5953010 	ldr	r3, [r5, #16]
  6057a0:	e3530000 	cmp	r3, #0	; 0x0
  6057a4:	da000051 	ble	6058f0 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x17c>
  6057a8:	e59f8158 	ldr	r8, [pc, #344]	; 605908 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x194>
  6057ac:	e30f3c19 	movw	r3, #64537	; 0xfc19
  6057b0:	e34f3fff 	movt	r3, #65535	; 0xffff
  6057b4:	e7942008 	ldr	r2, [r4, r8]
  6057b8:	e5922000 	ldr	r2, [r2]
  6057bc:	e1520003 	cmp	r2, r3
  6057c0:	0a000020 	beq	605848 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xd4>
  6057c4:	e59fa140 	ldr	sl, [pc, #320]	; 60590c <_ZN14ScriptCommands11CineFadeOut6updateEi+0x198>
  6057c8:	e794900a 	ldr	r9, [r4, sl]
  6057cc:	e5990000 	ldr	r0, [r9]
  6057d0:	e3500000 	cmp	r0, #0	; 0x0
  6057d4:	da000029 	ble	605880 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x10c>
  6057d8:	e7943006 	ldr	r3, [r4, r6]
  6057dc:	e5d33000 	ldrb	r3, [r3]
  6057e0:	e3530000 	cmp	r3, #0	; 0x0
  6057e4:	1a00003c 	bne	6058dc <_ZN14ScriptCommands11CineFadeOut6updateEi+0x168>
  6057e8:	e794300a 	ldr	r3, [r4, sl]
  6057ec:	e0677000 	rsb	r7, r7, r0
  6057f0:	e3e000fe 	mvn	r0, #254	; 0xfe
  6057f4:	e7944008 	ldr	r4, [r4, r8]
  6057f8:	e5837000 	str	r7, [r3]
  6057fc:	e0000790 	mul	r0, r0, r7
  605800:	e5951010 	ldr	r1, [r5, #16]
  605804:	ebf5ef49 	bl	381530 <__aeabi_idiv>
  605808:	e3a03000 	mov	r3, #0	; 0x0
  60580c:	e28000ff 	add	r0, r0, #255	; 0xff
  605810:	e5840000 	str	r0, [r4]
  605814:	e1a00003 	mov	r0, r3
  605818:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  60581c:	e59f30e8 	ldr	r3, [pc, #232]	; 60590c <_ZN14ScriptCommands11CineFadeOut6updateEi+0x198>
  605820:	e59f00e8 	ldr	r0, [pc, #232]	; 605910 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x19c>
  605824:	e5951010 	ldr	r1, [r5, #16]
  605828:	e7942003 	ldr	r2, [r4, r3]
  60582c:	e08f0000 	add	r0, pc, r0
  605830:	e59f30d0 	ldr	r3, [pc, #208]	; 605908 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x194>
  605834:	e5922000 	ldr	r2, [r2]
  605838:	e7943003 	ldr	r3, [r4, r3]
  60583c:	e5933000 	ldr	r3, [r3]
  605840:	eb0bfdb0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  605844:	eaffffd4 	b	60579c <_ZN14ScriptCommands11CineFadeOut6updateEi+0x28>
  605848:	e7943006 	ldr	r3, [r4, r6]
  60584c:	e5d33000 	ldrb	r3, [r3]
  605850:	e3530000 	cmp	r3, #0	; 0x0
  605854:	1a00001c 	bne	6058cc <_ZN14ScriptCommands11CineFadeOut6updateEi+0x158>
  605858:	e7941008 	ldr	r1, [r4, r8]
  60585c:	e3a02000 	mov	r2, #0	; 0x0
  605860:	e1a03002 	mov	r3, r2
  605864:	e1a00003 	mov	r0, r3
  605868:	e5812000 	str	r2, [r1]
  60586c:	e59f2098 	ldr	r2, [pc, #152]	; 60590c <_ZN14ScriptCommands11CineFadeOut6updateEi+0x198>
  605870:	e5951010 	ldr	r1, [r5, #16]
  605874:	e7942002 	ldr	r2, [r4, r2]
  605878:	e5821000 	str	r1, [r2]
  60587c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  605880:	e7943006 	ldr	r3, [r4, r6]
  605884:	e5d33000 	ldrb	r3, [r3]
  605888:	e3530000 	cmp	r3, #0	; 0x0
  60588c:	0a000002 	beq	60589c <_ZN14ScriptCommands11CineFadeOut6updateEi+0x128>
  605890:	e59f007c 	ldr	r0, [pc, #124]	; 605914 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x1a0>
  605894:	e08f0000 	add	r0, pc, r0
  605898:	eb0bfd9a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  60589c:	e794100a 	ldr	r1, [r4, sl]
  6058a0:	e30f3c19 	movw	r3, #64537	; 0xfc19
  6058a4:	e7942008 	ldr	r2, [r4, r8]
  6058a8:	e34f3fff 	movt	r3, #65535	; 0xffff
  6058ac:	e5813000 	str	r3, [r1]
  6058b0:	e3a030ff 	mov	r3, #255	; 0xff
  6058b4:	e5823000 	str	r3, [r2]
  6058b8:	ebf96d77 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6058bc:	ebf9710a 	bl	461cec <_ZN12StoryManager18missionSkipFadeOutEv>
  6058c0:	e3a03001 	mov	r3, #1	; 0x1
  6058c4:	e1a00003 	mov	r0, r3
  6058c8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  6058cc:	e59f0044 	ldr	r0, [pc, #68]	; 605918 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x1a4>
  6058d0:	e08f0000 	add	r0, pc, r0
  6058d4:	eb0bfd8b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6058d8:	eaffffde 	b	605858 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xe4>
  6058dc:	e59f0038 	ldr	r0, [pc, #56]	; 60591c <_ZN14ScriptCommands11CineFadeOut6updateEi+0x1a8>
  6058e0:	e08f0000 	add	r0, pc, r0
  6058e4:	eb0bfd87 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  6058e8:	e5990000 	ldr	r0, [r9]
  6058ec:	eaffffbd 	b	6057e8 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x74>
  6058f0:	e1a00005 	mov	r0, r5
  6058f4:	eb000010 	bl	60593c <_ZN14ScriptCommands11CineFadeOut4initEv>
  6058f8:	e3a03001 	mov	r3, #1	; 0x1
  6058fc:	eaffffc4 	b	605814 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xa0>
  605900:	0087fd20 	.word	0x0087fd20
  605904:	000044e4 	.word	0x000044e4
  605908:	000015a4 	.word	0x000015a4
  60590c:	00000db4 	.word	0x00000db4
  605910:	0074e840 	.word	0x0074e840
  605914:	0074e710 	.word	0x0074e710
  605918:	0074e6b4 	.word	0x0074e6b4
  60591c:	0074e6e0 	.word	0x0074e6e0
