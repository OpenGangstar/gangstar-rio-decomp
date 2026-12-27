/* _ZN9GSTestSwf6updateEP12StateMachine
 * GSTestSwf::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24534
 * Address: 0x003c764c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSTestSwf
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24534
 * Status: analysis listing
 */

003c764c <_ZN9GSTestSwf6updateEP12StateMachine>:
  3c764c:	e92d4010 	push	{r4, lr}
  3c7650:	e5904004 	ldr	r4, [r0, #4]
  3c7654:	e1a00001 	mov	r0, r1
  3c7658:	ebff7b8c 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3c765c:	ec410b16 	vmov	d6, r0, r1
  3c7660:	eefd7bc6 	ftosizd	s15, d6
  3c7664:	e1a00004 	mov	r0, r4
  3c7668:	ee171a90 	fmrs	r1, s15
  3c766c:	e8bd4010 	pop	{r4, lr}
  3c7670:	ea07ce42 	b	5baf80 <_ZN7MenuMgr6UpdateEi>
