/* _ZN11Application20OnOrientationChangedEN3glf11OrientationE
 * Application::OnOrientationChanged(glf::Orientation)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17254
 * Address: 0x0039f9d8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 17254
 * Status: analysis listing
 */

0039f9d8 <_ZN11Application20OnOrientationChangedEN3glf11OrientationE>:
  39f9d8:	e3072b1c 	movw	r2, #31516	; 0x7b1c
  39f9dc:	e3510004 	cmp	r1, #4	; 0x4
  39f9e0:	e3402001 	movt	r2, #1	; 0x1
  39f9e4:	e7801002 	str	r1, [r0, r2]
  39f9e8:	0a000005 	beq	39fa04 <_ZN11Application20OnOrientationChangedEN3glf11OrientationE+0x2c>
  39f9ec:	e3510008 	cmp	r1, #8	; 0x8
  39f9f0:	0a000003 	beq	39fa04 <_ZN11Application20OnOrientationChangedEN3glf11OrientationE+0x2c>
  39f9f4:	e3510001 	cmp	r1, #1	; 0x1
  39f9f8:	0a000001 	beq	39fa04 <_ZN11Application20OnOrientationChangedEN3glf11OrientationE+0x2c>
  39f9fc:	e3510002 	cmp	r1, #2	; 0x2
  39fa00:	112fff1e 	bxne	lr
  39fa04:	eafff94f 	b	39df48 <_ZN11Application18SetGameOrientationEi>
