#pragma once
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
struct SDL_Window;
union SDL_Event;
#include "display_layout.h"
#include "frame_views.h"
#include "desktop/hires_present.h"
void SomFeaturesInit(void);
bool SomSidebarEnabled(void);
void SomPrepareFrame(int drawable_w,int drawable_h,int *frame_w,int *frame_h);
int SomDrawFrame(uint8_t *dst,size_t pitch,const uint8_t *field,int frame_w,int frame_h,double alpha);
int SomDrawHiresFrame(uint8_t *dst,size_t pitch,const SnesHiresField *field,int frame_w,int frame_h,double alpha);
int SomPresentFrame(const uint8_t *field,int field_w,int field_h,int drawable_w,int drawable_h,SnesDesktopPresentSurface *out_surface);
void SomComputeViewport(int frame_w,int frame_h,int drawable_w,int drawable_h,SnesDisplayViewport *viewport);
void SomAttachWindow(struct SDL_Window *window);
int SomWindowBaseWidth(int frame_w);
int SomWindowBaseHeight(void);
int SomHandleEvent(const union SDL_Event *event);
bool SomFrameBegin(uint32_t *inputs);
void SomFrameEnd(void);
void SomHaptic(int strength); /* 1 button, 2 hit; iOS bridge / no-op elsewhere */
const char *SomDocumentsDir(void); /* iOS Documents for SNES.log; NULL elsewhere */
