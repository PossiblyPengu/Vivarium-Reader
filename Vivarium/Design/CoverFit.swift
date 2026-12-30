import Foundation

/// How a cover's art takes the front board. Art close to the board's own shape fills it (a few percent lost at the
/// edges is how every jacket is trimmed); art of another shape — an audiobook's square, a letter-size PDF page, a
/// wide comic spread — is shown whole instead, on its own blurred colour, because filling would cut a third of it:
/// the first letter of the title, the last of the author's name.
enum CoverFit {
    /// The most of the art, as a fraction of it, that filling the board may crop: a jacket's own trim, plus the common
    /// 3:5 (0.60) and 3:4 (0.75) covers, which are still book-shaped and would otherwise sit inset on a dark blurred
    /// border — on a dark cover that reads as a book out of line with its row. A letter-size page (0.77) and a square
    /// audiobook cover (1.0) are still shown whole.
    static let tolerance = 0.12

    /// The fraction of the art that filling the board would crop (0 when they are the same shape).
    static func cropped(artWidth: Double, artHeight: Double, boardWidth: Double, boardHeight: Double) -> Double {
        guard artWidth > 0, artHeight > 0, boardWidth > 0, boardHeight > 0 else { return 0 }
        let art = artWidth / artHeight, board = boardWidth / boardHeight
        return art > board ? 1 - board / art : 1 - art / board
    }

    static func fills(artWidth: Double, artHeight: Double, boardWidth: Double, boardHeight: Double) -> Bool {
        cropped(artWidth: artWidth, artHeight: artHeight, boardWidth: boardWidth, boardHeight: boardHeight) <= tolerance
    }
}
