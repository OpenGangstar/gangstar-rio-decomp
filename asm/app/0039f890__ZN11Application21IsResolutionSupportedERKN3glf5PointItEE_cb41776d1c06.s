/* _ZN11Application21IsResolutionSupportedERKN3glf5PointItEE
 * Application::IsResolutionSupported(glf::Point<unsigned short> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26997
 * Address: 0x0039f890  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 26997
 * Status: analysis listing
 */

0039f890 <_ZN11Application21IsResolutionSupportedERKN3glf5PointItEE>:
  39f890:	e1d100b2 	ldrh	r0, [r1, #2]
  39f894:	e3003438 	movw	r3, #1080	; 0x438
  39f898:	e1500003 	cmp	r0, r3
  39f89c:	83a00000 	movhi	r0, #0	; 0x0
  39f8a0:	93a00001 	movls	r0, #1	; 0x1
  39f8a4:	e12fff1e 	bx	lr
