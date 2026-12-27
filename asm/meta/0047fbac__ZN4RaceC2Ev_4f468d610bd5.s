/* _ZN4RaceC2Ev
 * Race::Race()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15153
 * Address: 0x0047fbac  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15153
 * Status: analysis listing
 */

0047fbac <_ZN4RaceC2Ev>:
  47fbac:	e59f3050 	ldr	r3, [pc, #80]	; 47fc04 <_ZN4RaceC2Ev+0x58>
  47fbb0:	e59f2050 	ldr	r2, [pc, #80]	; 47fc08 <_ZN4RaceC2Ev+0x5c>
  47fbb4:	e08f3003 	add	r3, pc, r3
  47fbb8:	e92d4070 	push	{r4, r5, r6, lr}
  47fbbc:	e7932002 	ldr	r2, [r3, r2]
  47fbc0:	e1a04000 	mov	r4, r0
  47fbc4:	e3a05000 	mov	r5, #0	; 0x0
  47fbc8:	e2822008 	add	r2, r2, #8	; 0x8
  47fbcc:	e5805004 	str	r5, [r0, #4]
  47fbd0:	e5805008 	str	r5, [r0, #8]
  47fbd4:	e580500c 	str	r5, [r0, #12]
  47fbd8:	e5802000 	str	r2, [r0]
  47fbdc:	e5805010 	str	r5, [r0, #16]
  47fbe0:	e5805014 	str	r5, [r0, #20]
  47fbe4:	e5805024 	str	r5, [r0, #36]
  47fbe8:	e5805028 	str	r5, [r0, #40]
  47fbec:	ebff5dff 	bl	4573f0 <_ZN4Race6encodeEv>
  47fbf0:	e5845020 	str	r5, [r4, #32]
  47fbf4:	e5845018 	str	r5, [r4, #24]
  47fbf8:	e1a00004 	mov	r0, r4
  47fbfc:	e584501c 	str	r5, [r4, #28]
  47fc00:	e8bd8070 	pop	{r4, r5, r6, pc}
  47fc04:	00a058f0 	.word	0x00a058f0
  47fc08:	0000348c 	.word	0x0000348c
