
import Combine
protocol PostRepository {
    func fetchProducts(page: Int, limit: Int) -> AnyPublisher<[Post], Error>
}
