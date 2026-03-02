import { UserProfileModule } from '../view/UserProfileModule';
import { FeatureEntryModule } from '../view/FeatureEntryModule';
import { HealthToolsModule } from '../view/HealthToolsModule';
import { MessageCenterModule } from '../view/MessageCenterModule';

@Component
export struct UserCenter {
  private scroller: Scroller = new Scroller();

  build() {
    Scroll(this.scroller) {
      Column() {
        UserProfileModule()
        FeatureEntryModule()
        HealthToolsModule()
        MessageCenterModule()
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .scrollable(ScrollDirection.Vertical)
    .scrollBar(BarState.Off)
    .height("100%")
    .width('100%')
    .align(Alignment.Top)
    .backgroundColor($r('app.color.page_bg_color'))
  }
}