// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-ipa-cp --param large-unit-insns=0 --param inline-unit-growth=1000
// This function has a file of its own because GCC's inlining limits and the order of the assertion blocks depend on the
// other functions in the file. The extern templates stand for instantiations in the rest of the original file.
// ~intrusive_ptr<CVertexStreams> is only declared because retail calls it.

#include "CustomSkyBoxSceneNode.h"

namespace boost {
template <> intrusive_ptr<glitch::video::CVertexStreams>::~intrusive_ptr();
}

extern template glitch::scene::IMesh *boost::intrusive_ptr<glitch::scene::IMesh>::operator->() const;
extern template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;
extern template glitch::video::CVertexStreams *boost::intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;
extern template glitch::video::IBuffer *boost::intrusive_ptr<glitch::video::IBuffer>::operator->() const;

// Colors the sky by height. The names of the last three parameters are uncertain.
void CustomSkyBoxSceneNode::setSkyColor(SkyBoxColors &colors, float amount, float first, float second, float third)
{
    using namespace glitch;
    boost::intrusive_ptr<scene::IMesh> mesh = skyNode->getMesh();
    boost::intrusive_ptr<scene::CMeshBuffer> buffer = mesh->getMeshBuffer(0);
    boost::intrusive_ptr<video::CVertexStreams> streams = buffer->getVertexStreams();
    video::SVertexStream *stream = streams->getStream(video::EVA_COLOR0);
    unsigned char *data =
        static_cast<unsigned char *>(stream->buffer->map(video::EBMA_UNKNOWN_5)) + stream->offset;

    video::SColor previous(255, 255, 255, 255);
    for (int row = 7; row > 3; --row) {
        video::SColor color(255, 255, 255, 255);
        switch (row) {
        case 7:
            color = colors.colors[0];
            break;
        case 6:
            lerpColor(color, colors.colors[1], previous, amount * first);
            break;
        case 5:
            lerpColor(color, colors.colors[2], previous, amount * second);
            break;
        case 4:
            lerpColor(color, colors.colors[3], previous, amount * third);
            break;
        }
        if (cells[row]) {
            for (unsigned int i = 0; i < cells[row]->size(); ++i)
                *reinterpret_cast<video::SColor *>(data + (*cells[row])[i] * stream->stride) = color;
        }
        previous = color;
    }
    for (int row = 0; row < 4; ++row) {
        video::SColor color(255, 255, 255, 255);
        switch (row) {
        case 1:
            lerpColor(color, colors.colors[6], previous, amount * first);
            break;
        case 2:
            lerpColor(color, colors.colors[5], previous, amount * second);
            break;
        case 3:
            lerpColor(color, colors.colors[4], previous, amount * second);
            break;
        case 0:
            color = colors.colors[7];
            break;
        }
        if (cells[row]) {
            for (unsigned int i = 0; i < cells[row]->size(); ++i)
                *reinterpret_cast<video::SColor *>(data + (*cells[row])[i] * stream->stride) = color;
        }
        previous = color;
    }
    if (data)
        stream->buffer->unmap();
}
