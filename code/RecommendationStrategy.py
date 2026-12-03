from abc import ABC, abstractmethod
from typing import List, Dict, Any


class RecommendationStrategy(ABC):
    """Абстрактная стратегия подбора оправ очков."""

    @abstractmethod
    def recommend(self, face_shape: str, frames: List[Dict[str, Any]]) -> List[Dict[str, Any]]:
        pass


class FaceShapeMatchStrategy(RecommendationStrategy):
    """Подбор оправ с максимальным коэффициентом совместимости с формой лица."""

    def recommend(self, face_shape: str, frames: List[Dict[str, Any]]) -> List[Dict[str, Any]]:
        matched = [f for f in frames if face_shape in f.get("compatible_shapes", []) and f.get("is_available")]
        return sorted(matched, key=lambda item: item.get("compatibility_score", 0), reverse=True)


class BudgetFilterStrategy(RecommendationStrategy):
    """Подбор подходящих оправ с приоритетом доступной цены."""

    def __init__(self, max_price: float):
        self.max_price = max_price

    def recommend(self, face_shape: str, frames: List[Dict[str, Any]]) -> List[Dict[str, Any]]:
        matched = [
            f for f in frames
            if face_shape in f.get("compatible_shapes", [])
            and f.get("is_available")
            and f.get("price", 0) <= self.max_price
        ]
        return sorted(matched, key=lambda item: item.get("price", 0))


class RecommendationContext:
    """Контекст, использующий выбранную стратегию рекомендаций."""

    def __init__(self, strategy: RecommendationStrategy):
        self._strategy = strategy

    def set_strategy(self, strategy: RecommendationStrategy) -> None:
        self._strategy = strategy

    def execute_recommendation(self, face_shape: str, frames: List[Dict[str, Any]]) -> List[Dict[str, Any]]:
        return self._strategy.recommend(face_shape, frames)
