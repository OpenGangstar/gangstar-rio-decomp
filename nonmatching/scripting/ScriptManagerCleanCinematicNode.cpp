// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=55
// Releases the scene of a cinematic.
// Not matching: 952 bytes against 956, with the same calls. What is left:
// - retail has 40 more bytes of stack: another copy of the temporary element and an iterator, whose store survives;
// - it compares the size with the index in the other order, and copies unknown_10 while it tests it.
// A complete _M_fill_insert gives the order of the comparison and 24 of the 40 bytes, but moves two cold blocks.
// Tried also: the containers of LibraryContainers.h, resize() through end(), insert() or erase(), a local actor.
#include "../../src/game/scripting/ScriptManager.h"

// Retail's unit releases more than one type through intrusive_ptr_release.
template boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator>::~intrusive_ptr();

namespace boost {

// Boost assigns through a temporary. Dropping the old object directly reproduces the releases that
// retail expands in line: those of raw pointer assignments, but not those of other temporaries.
template<> inline intrusive_ptr<glitch::scene::ISceneNode> &
intrusive_ptr<glitch::scene::ISceneNode>::operator=(glitch::scene::ISceneNode *pointer)
{
    if (pointer)
        intrusive_ptr_add_ref(pointer);
    glitch::scene::ISceneNode *old = px;
    px = pointer;
    if (old)
        old->drop();
    return *this;
}

}

namespace std {

// Only the shape matters here: resize(0) never inserts, so the compiler drops the whole body.
template<class T, class Allocator>
void vector<T, Allocator>::_M_fill_insert(iterator position, unsigned int count, const T &value)
{
    if (count != 0) {
        T *insertion = position.base();
        const unsigned int length = size() + count;
        T *storage = static_cast<T *>(Allocator::allocate(length * sizeof(T)));
        T *last = storage;
        for (T *element = this->start; element != insertion; ++element, ++last)
            ::new (static_cast<void *>(last)) T(*element);
        for (; count > 0; --count, ++last)
            ::new (static_cast<void *>(last)) T(value);
        for (T *element = insertion; element != this->finish; ++element, ++last)
            ::new (static_cast<void *>(last)) T(*element);
        destroyRange(this->start, this->finish);
        this->deallocate(this->start);
        this->start = storage;
        this->finish = last;
        this->endOfStorage = storage + length;
    }
}

}

void ScriptManager::cleanCinematicNode()
{
    DayTime::Get()->RemoveCineLights();
    for (int i = 0; (unsigned int)i < gCineMeshes.size(); ++i) {
        CineMeshMapping &mesh = gCineMeshes[i];
        if (mesh.source) {
            mesh.source->remove();
            mesh.source = 0;
        }
        if (mesh.unknown_10) {
            mesh.unknown_10->unknown_34->slot_0c();
            mesh.unknown_10->unknown_24->slot_54(mesh.unknown_18);
            mesh.unknown_14->slot_08(mesh.unknown_10, 0);
        }
    }
    gCineMeshes.resize(0);
    if (cinematicNode) {
        if (gCineScenePositionMarker)
            gCineScenePositionMarker->remove();
        cinematicNode->remove();
        cinematicRoot = 0;
        cinematicController = 0;
        cinematicNode.reset();
    }
    cinematicSound = "";
}
