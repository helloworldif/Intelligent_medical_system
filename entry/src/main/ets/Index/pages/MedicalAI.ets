import { SmartConsultationModule } from '../view/SmartConsultationModule';
import { HealthAssessmentModule } from '../view/HealthAssessmentModule';
import { RecommendedDoctorsModule } from '../view/RecommendedDoctorsModule';
import { HealthArticleCardModule } from '../view/HealthArticleCardModule';

@Component
export struct MedicalAI {
  private scroller: Scroller = new Scroller();

  build() {
    Scroll(this.scroller) {
      Column() {
        SmartConsultationModule()
        HealthAssessmentModule()
        RecommendedDoctorsModule()
        HealthArticleCardModule()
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