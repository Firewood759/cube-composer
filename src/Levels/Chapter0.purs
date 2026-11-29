module Levels.Chapter0 where

import Prelude
import Data.List (List(..), (:), snoc)
import Data.Maybe (Maybe(..))

import Helper (fromArray, (:->), (:>))
import Transformer (mapReject, replaceMultiple, replaceSingle)
import Types (Chapter, Cube(..), Difficulty(..))

chapter0 :: Chapter
chapter0 = {
    name: "튜토리얼 (Introduction)",

    transformers: fromArray [
        "replaceYbyR" :> {
            name: "map {Yellow}↦{Red}",
            function: replaceSingle Yellow Red
        },
        "stackY" :> {
            name: "map (stack {Yellow})",
            function: map (_ `snoc` Yellow)
        },
        "replaceYbyYR" :> {
            name: "map {Yellow}↦[{Red}{Yellow}]",
            function: replaceMultiple Yellow (Yellow : Red : Nil)
        },
        "rejectY" :> {
            name: "map (reject {Yellow})",
            function: mapReject Yellow
        }
    ],

    levels: fromArray [
        "0.1" :-> {
            name: "변환하기 (Transformation)",
            help: Just """이 게임의 목표는 색깔 있는 큐브들을 위에 표시된 목표 패턴으로 변환하는
                          함수 시퀀스를 만드는 것입니다. 노란색 큐브를 빨간색 큐브로 바꾸려면
                          프로그램에 `replaceYbyR` 함수를 추가하세요.
                          함수를 클릭하거나 오른쪽 프로그램 영역으로 드래그하여 추가할 수 있습니다.""",
            difficulty: Easy,
            initial: [[Yellow, Yellow, Red], [Yellow, Red], [Red], [Red], [Yellow, Red], [Yellow, Yellow, Red]],
            target: [[Red, Red, Red], [Red, Red], [Red], [Red], [Red, Red], [Red, Red, Red]]
        },
        "0.2" :-> {
            name: "제거하기 (Rejection)",
            help: Just """지정된 색상의 모든 큐브를 제거하려면 <code>reject</code>
                          함수를 사용하세요.""",
            difficulty: Easy,
            initial: [[Yellow, Yellow, Red], [Yellow, Red], [Red], [Red], [Yellow, Red], [Yellow, Yellow, Red]],
            target: [[Red], [Red], [Red], [Red], [Red], [Red]]
        },
        "0.3" :-> {
            name: "함수 합성 (Composition)",
            help: Just """대부분의 스테이지는 두 개 이상의 함수를 조합해야 합니다.
                          프로그램에 `stackY`와 `rejectY` 함수를 추가해 보세요.
                          드래그 앤 드롭으로 함수의 순서를 바꿀 수 있습니다.
                          큐브가 어떻게 변하는지 관찰하며 `stackY`의 효과를 이해해 보세요.""",
            difficulty: Easy,
            initial: [[Yellow, Yellow, Red], [Yellow, Red], [Red], [Red], [Yellow, Red], [Yellow, Yellow, Red]],
            target: [[Red, Yellow], [Red, Yellow], [Red, Yellow], [Red, Yellow], [Red, Yellow], [Red, Yellow]]
        },
        "0.4" :-> {
            name: "스페인 국기 (Spanish flag)",
            help: Just """이번에는 스스로 해결해 보세요. 세 개의 함수를
                          합성해야 합니다.""",
            difficulty: Medium,
            initial: [[Yellow, Yellow, Red], [Yellow, Red], [Red], [Red], [Yellow, Red], [Yellow, Yellow, Red]],
            target: [[Red, Yellow, Red], [Red, Yellow, Red], [Red, Yellow, Red], [Red, Yellow, Red], [Red, Yellow, Red], [Red, Yellow, Red]]
        }
    ]
}
