/* _ZN4RaceC1Ev
 * Race::Race()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29364
 * Address: 0x0047fc0c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29364
 * Status: analysis listing
 */

0047fc0c <_ZN4RaceC1Ev>:
  47fc0c:	e59f3050 	ldr	r3, [pc, #80]	; 47fc64 <_ZN4RaceC1Ev+0x58>
  47fc10:	e59f2050 	ldr	r2, [pc, #80]	; 47fc68 <_ZN4RaceC1Ev+0x5c>
  47fc14:	e08f3003 	add	r3, pc, r3
  47fc18:	e92d4070 	push	{r4, r5, r6, lr}
  47fc1c:	e7932002 	ldr	r2, [r3, r2]
  47fc20:	e1a04000 	mov	r4, r0
  47fc24:	e3a05000 	mov	r5, #0	; 0x0
  47fc28:	e2822008 	add	r2, r2, #8	; 0x8
  47fc2c:	e5805004 	str	r5, [r0, #4]
  47fc30:	e5805008 	str	r5, [r0, #8]
  47fc34:	e580500c 	str	r5, [r0, #12]
  47fc38:	e5802000 	str	r2, [r0]
  47fc3c:	e5805010 	str	r5, [r0, #16]
  47fc40:	e5805014 	str	r5, [r0, #20]
  47fc44:	e5805024 	str	r5, [r0, #36]
  47fc48:	e5805028 	str	r5, [r0, #40]
  47fc4c:	ebff5de7 	bl	4573f0 <_ZN4Race6encodeEv>
  47fc50:	e5845020 	str	r5, [r4, #32]
  47fc54:	e5845018 	str	r5, [r4, #24]
  47fc58:	e1a00004 	mov	r0, r4
  47fc5c:	e584501c 	str	r5, [r4, #28]
  47fc60:	e8bd8070 	pop	{r4, r5, r6, pc}
  47fc64:	00a05890 	.word	0x00a05890
  47fc68:	0000348c 	.word	0x0000348c
