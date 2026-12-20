#import <UIKit/UIKit.h>
#include <string.h>
/* App Documents directory (Files-visible) for SNES.log. */
const char *SomDocumentsDir(void) {
  static char buf[1024];
  NSArray<NSString *> *dirs = NSSearchPathForDirectoriesInDomains(
      NSDocumentDirectory, NSUserDomainMask, YES);
  NSString *docs = dirs.count ? dirs[0] : NSTemporaryDirectory();
  strncpy(buf, docs.UTF8String, sizeof(buf) - 1);
  buf[sizeof(buf) - 1] = 0;
  return buf;
}
/* Strong SomHaptic for Apple platforms; src/som_features.c provides a weak
 * no-op elsewhere. strength 1 = button press (light), 2 = heavy (reserved). */
void SomHaptic(int strength) {
  static UIImpactFeedbackGenerator *light, *heavy;
  dispatch_async(dispatch_get_main_queue(), ^{
    if (!light) {
      light = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
      heavy = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleHeavy];
      [light prepare]; [heavy prepare];
    }
    if (strength >= 2) [heavy impactOccurred]; else [light impactOccurred];
  });
}
