library(Matrix)

readAndSaveSparseMatrix <- function(mtx_file, output_file = "dense_matrix.csv") {
  S <- readMM(mtx_file)
  D <- as.matrix(S)
  write.table(D, file = output_file, sep = ",", col.names = NA, quote = FALSE)
  nrows <- nrow(D)
  ncols <- ncol(D)
  return(list(nrows, ncols))
}

readAndSaveSparseMatrix(
  mtx_file    = "/data/matrix.mtx",
  output_file = "/data/dense_matrix.csv"
)