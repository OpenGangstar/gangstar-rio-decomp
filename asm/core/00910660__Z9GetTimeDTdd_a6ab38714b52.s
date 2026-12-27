/* _Z9GetTimeDTdd
 * GetTimeDT(double, double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36216
 * Address: 0x00910660  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GetTimeDT
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36216
 * Status: analysis listing
 */

00910660 <_Z9GetTimeDTdd>:
  910660:	ec410b17 	vmov	d7, r0, r1
  910664:	ec432b15 	vmov	d5, r2, r3
  910668:	ee356b47 	fsubd	d6, d5, d7
  91066c:	ed9f7b05 	vldr	d7, [pc, #20]	; 910688 <_Z9GetTimeDTdd+0x28>
  910670:	eeb46bc7 	fcmped	d6, d7
  910674:	eef1fa10 	fmstat
  910678:	bc510b17 	vmovlt	r0, r1, d7
  91067c:	ac510b16 	vmovge	r0, r1, d6
  910680:	e12fff1e 	bx	lr
  910684:	e320f000 	nop	{0}
  910688:	00000000 	.word	0x00000000
  91068c:	00000000 	.word	0x00000000
