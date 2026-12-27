/* _ZN20CCustomLowResFactory21getVertexBufferConfigERKN6glitch7collada16CColladaDatabaseEPNS1_9SGeometryE
 * CCustomLowResFactory::getVertexBufferConfig(glitch::collada::CColladaDatabase const&, glitch::collada::SGeometry*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28075
 * Address: 0x00391028  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomLowResFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28075
 * Status: analysis listing
 */

00391028 <_ZN20CCustomLowResFactory21getVertexBufferConfigERKN6glitch7collada16CColladaDatabaseEPNS1_9SGeometryE>:
  391028:	e3a02000 	mov	r2, #0	; 0x0
  39102c:	e3a01006 	mov	r1, #6	; 0x6
  391030:	e5c02004 	strb	r2, [r0, #4]
  391034:	e5801008 	str	r1, [r0, #8]
  391038:	e5802000 	str	r2, [r0]
  39103c:	e12fff1e 	bx	lr
