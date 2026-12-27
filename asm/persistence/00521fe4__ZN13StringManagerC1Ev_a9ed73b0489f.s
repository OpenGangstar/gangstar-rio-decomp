/* _ZN13StringManagerC1Ev
 * StringManager::StringManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18740
 * Address: 0x00521fe4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18740
 * Status: analysis listing
 */

00521fe4 <_ZN13StringManagerC1Ev>:
  521fe4:	e59f2048 	ldr	r2, [pc, #72]	; 522034 <_ZN13StringManagerC1Ev+0x50>
  521fe8:	e3a03000 	mov	r3, #0	; 0x0
  521fec:	e59f1044 	ldr	r1, [pc, #68]	; 522038 <_ZN13StringManagerC1Ev+0x54>
  521ff0:	e08f2002 	add	r2, pc, r2
  521ff4:	e92d4010 	push	{r4, lr}
  521ff8:	e7921001 	ldr	r1, [r2, r1]
  521ffc:	e1a04000 	mov	r4, r0
  522000:	e3e02000 	mvn	r2, #0	; 0x0
  522004:	e2811008 	add	r1, r1, #8	; 0x8
  522008:	e5803018 	str	r3, [r0, #24]
  52200c:	e5803004 	str	r3, [r0, #4]
  522010:	e580201c 	str	r2, [r0, #28]
  522014:	e5801000 	str	r1, [r0]
  522018:	e5803008 	str	r3, [r0, #8]
  52201c:	e580300c 	str	r3, [r0, #12]
  522020:	e5803010 	str	r3, [r0, #16]
  522024:	e5803014 	str	r3, [r0, #20]
  522028:	eb00020f 	bl	52286c <_ZN13StringManager4initEv>
  52202c:	e1a00004 	mov	r0, r4
  522030:	e8bd8010 	pop	{r4, pc}
  522034:	009634b4 	.word	0x009634b4
  522038:	00000a48 	.word	0x00000a48
