#' Read and save a sparse matrix
#'
#' @param mtx_file Path to the .mtx file
#' @param output_file Name of the output CSV file
#' @return A list with nrows and ncols
#' @importFrom Matrix readMM
#' @export
readAndSaveSparseMatrix <- function(mtx_file, output_file = "dense_matrix.csv") {
  S <- readMM(mtx_file)
  D <- as.matrix(S)
  write.table(D, file = output_file, sep = ",", col.names = NA, quote = FALSE)
  nrows <- nrow(D)
  ncols <- ncol(D)
  return(list(nrows, ncols))
}