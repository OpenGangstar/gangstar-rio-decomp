/* _ZN13StringManagerC2Ev
 * StringManager::StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12085
 * Address: 0x00521f8c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12085
 * Status: analysis listing
 */

00521f8c <_ZN13StringManagerC2Ev>:
  521f8c:	e59f2048 	ldr	r2, [pc, #72]	; 521fdc <_ZN13StringManagerC2Ev+0x50>
  521f90:	e3a03000 	mov	r3, #0	; 0x0
  521f94:	e59f1044 	ldr	r1, [pc, #68]	; 521fe0 <_ZN13StringManagerC2Ev+0x54>
  521f98:	e08f2002 	add	r2, pc, r2
  521f9c:	e92d4010 	push	{r4, lr}
  521fa0:	e7921001 	ldr	r1, [r2, r1]
  521fa4:	e1a04000 	mov	r4, r0
  521fa8:	e3e02000 	mvn	r2, #0	; 0x0
  521fac:	e2811008 	add	r1, r1, #8	; 0x8
  521fb0:	e5803018 	str	r3, [r0, #24]
  521fb4:	e5803004 	str	r3, [r0, #4]
  521fb8:	e580201c 	str	r2, [r0, #28]
  521fbc:	e5801000 	str	r1, [r0]
  521fc0:	e5803008 	str	r3, [r0, #8]
  521fc4:	e580300c 	str	r3, [r0, #12]
  521fc8:	e5803010 	str	r3, [r0, #16]
  521fcc:	e5803014 	str	r3, [r0, #20]
  521fd0:	eb000225 	bl	52286c <_ZN13StringManager4initEv>
  521fd4:	e1a00004 	mov	r0, r4
  521fd8:	e8bd8010 	pop	{r4, pc}
  521fdc:	0096350c 	.word	0x0096350c
  521fe0:	00000a48 	.word	0x00000a48
