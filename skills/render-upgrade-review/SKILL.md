---
name: render-upgrade-review
description: Review and upgrade the rendering of a 3D game or scene, with matched before and after screenshots. Use for 렌더링 검수,
  그래픽 검수, 그래픽 업그레이드, 화면 퀄리티 점검, or "make it look AAA". Not for text, 2D pages or gameplay-only reviews.
---
# Render upgrade review
The user's brief, to follow as written:
> 렌더링 파이프라인 전체를 AAA급 수준으로 업그레이드해. HDRI 기반 이미지 라이팅, 노멀 맵과 러프니스 맵이 적용된 물리 기반 머티리얼,
> 사실적인 접지 그림자, 대기 원근감, 물리적으로 정확한 반사, 시네마틱 톤 매핑, 은은한 블룸, 시간적 안티앨리어싱, 속도 기반 모션 블러, 그
> 외 관련 후처리 기법을 모두 구현해. 이 모든 것을 씬의 모든 오브젝트에 일관되게 적용해. 게임플레이는 유지하고 실시간 성능을 위해
> 최적화해. 같은 위치에서 전과 후의 스크린샷을 찍고 비교한 다음, 폰으로 봐도 차이가 확연히 보일 때까지 계속해.

1. Before any edit: save the current version. Fix 3 camera spots, time, seed and size. Capture them at desktop size and 390 px
   wide, and record frame time, draw calls and the device used. List every object and material, so none is missed.
2. Work in this order, one change at a time: light and HDRI, materials, contact shadows, reflections, air and depth, tone
   mapping, bloom, anti-aliasing, motion blur, then the rest. Keep a table: technique, done or not, where, frame cost.
3. If the project has an agreed style (cozy, cartoon), apply the techniques inside that style. Realism does not replace it.
4. After each round, capture the same spots and put before and after side by side. Look at the images at 390 px. Ask a fresh
   agent, with the pair unlabelled and in random order, which looks better and what differs. Undo what did not help.
5. Play the game again: controls, collisions, goals, saves and text must work as before. Aim for 60 fps on desktop and 30 or
   more on a phone. Give phones a lighter tier: reflections, motion blur and temporal passes are the first to drop.
6. Stop when the difference is plain at 390 px in all 3 spots and step 5 passes. If two rounds in a row change nothing visible,
   stop and say what blocks it. Report the pairs, the table and the numbers. Say what was skipped or not tested on a real phone.
For a review only ("검수만"), do steps 1 and 4 on the current build, list what is missing by impact, and change nothing.
