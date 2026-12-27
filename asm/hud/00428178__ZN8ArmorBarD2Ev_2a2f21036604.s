/* _ZN8ArmorBarD2Ev
 * ArmorBar::~ArmorBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23001
 * Address: 0x00428178  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23001
 * Status: analysis listing
 */

00428178 <_ZN8ArmorBarD2Ev>:
  428178:	e59f2030 	ldr	r2, [pc, #48]	; 4281b0 <_ZN8ArmorBarD2Ev+0x38>
  42817c:	e59f3030 	ldr	r3, [pc, #48]	; 4281b4 <_ZN8ArmorBarD2Ev+0x3c>
  428180:	e08f2002 	add	r2, pc, r2
  428184:	e92d4010 	push	{r4, lr}
  428188:	e7923003 	ldr	r3, [r2, r3]
  42818c:	e1a04000 	mov	r4, r0
  428190:	e2832080 	add	r2, r3, #128	; 0x80
  428194:	e580200c 	str	r2, [r0, #12]
  428198:	e2832008 	add	r2, r3, #8	; 0x8
  42819c:	e2833060 	add	r3, r3, #96	; 0x60
  4281a0:	e880000c 	stm	r0, {r2, r3}
  4281a4:	eb00083f 	bl	42a2a8 <_ZN5GaugeD2Ev>
  4281a8:	e1a00004 	mov	r0, r4
  4281ac:	e8bd8010 	pop	{r4, pc}
  4281b0:	00a5d324 	.word	0x00a5d324
  4281b4:	00002000 	.word	0x00002000
