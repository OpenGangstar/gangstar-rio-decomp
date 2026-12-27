/* _Z11find_minmaxIfEvT_S0_S0_RS0_S1_
 * void find_minmax<float>(float, float, float, float&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22947
 * Address: 0x003f7db0  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:find_minmax
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22947
 * Status: analysis listing
 */

003f7db0 <_Z11find_minmaxIfEvT_S0_S0_RS0_S1_>:
  3f7db0:	ee071a10 	fmsr	s14, r1
  3f7db4:	ee060a90 	fmsr	s13, r0
  3f7db8:	eef46ac7 	fcmpes	s13, s14
  3f7dbc:	e59d1000 	ldr	r1, [sp]
  3f7dc0:	ee072a90 	fmsr	s15, r2
  3f7dc4:	e5810000 	str	r0, [r1]
  3f7dc8:	eef1fa10 	fmstat
  3f7dcc:	cef06a47 	fcpysgt	s13, s14
  3f7dd0:	edc36a00 	fsts	s13, [r3]
  3f7dd4:	edd16a00 	flds	s13, [r1]
  3f7dd8:	eef46ac7 	fcmpes	s13, s14
  3f7ddc:	eef1fa10 	fmstat
  3f7de0:	5eb07a66 	fcpyspl	s14, s13
  3f7de4:	ed817a00 	fsts	s14, [r1]
  3f7de8:	ed937a00 	flds	s14, [r3]
  3f7dec:	eeb47a67 	fcmps	s14, s15
  3f7df0:	eef1fa10 	fmstat
  3f7df4:	ceb07a67 	fcpysgt	s14, s15
  3f7df8:	ed837a00 	fsts	s14, [r3]
  3f7dfc:	ed917a00 	flds	s14, [r1]
  3f7e00:	eeb47ae7 	fcmpes	s14, s15
  3f7e04:	eef1fa10 	fmstat
  3f7e08:	5ef07a47 	fcpyspl	s15, s14
  3f7e0c:	edc17a00 	fsts	s15, [r1]
  3f7e10:	e12fff1e 	bx	lr
