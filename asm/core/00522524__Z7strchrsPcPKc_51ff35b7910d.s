/* _Z7strchrsPcPKc
 * strchrs(char*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5068
 * Address: 0x00522524  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:strchrs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5068
 * Status: analysis listing
 */

00522524 <_Z7strchrsPcPKc>:
  522524:	e92d4070 	push	{r4, r5, r6, lr}
  522528:	e1a04001 	mov	r4, r1
  52252c:	e1a05000 	mov	r5, r0
  522530:	ebf9380b 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  522534:	e1a06000 	mov	r6, r0
  522538:	e1a00004 	mov	r0, r4
  52253c:	ebf93808 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  522540:	e3560000 	cmp	r6, #0	; 0x0
  522544:	c3a0c000 	movgt	ip, #0	; 0x0
  522548:	da000010 	ble	522590 <_Z7strchrsPcPKc+0x6c>
  52254c:	e3500000 	cmp	r0, #0	; 0x0
  522550:	da00000b 	ble	522584 <_Z7strchrsPcPKc+0x60>
  522554:	e1d430d0 	ldrsb	r3, [r4]
  522558:	e19510dc 	ldrsb	r1, [r5, ip]
  52255c:	e1530001 	cmp	r3, r1
  522560:	0a00000c 	beq	522598 <_Z7strchrsPcPKc+0x74>
  522564:	e3a03000 	mov	r3, #0	; 0x0
  522568:	ea000002 	b	522578 <_Z7strchrsPcPKc+0x54>
  52256c:	e19420d3 	ldrsb	r2, [r4, r3]
  522570:	e1520001 	cmp	r2, r1
  522574:	0a000007 	beq	522598 <_Z7strchrsPcPKc+0x74>
  522578:	e2833001 	add	r3, r3, #1	; 0x1
  52257c:	e1500003 	cmp	r0, r3
  522580:	1afffff9 	bne	52256c <_Z7strchrsPcPKc+0x48>
  522584:	e28cc001 	add	ip, ip, #1	; 0x1
  522588:	e156000c 	cmp	r6, ip
  52258c:	1affffee 	bne	52254c <_Z7strchrsPcPKc+0x28>
  522590:	e3a00000 	mov	r0, #0	; 0x0
  522594:	e8bd8070 	pop	{r4, r5, r6, pc}
  522598:	e085000c 	add	r0, r5, ip
  52259c:	e8bd8070 	pop	{r4, r5, r6, pc}
