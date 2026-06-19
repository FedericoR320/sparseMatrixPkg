library(ggplot2)
library(Matrix)
library(data.table)

# Question 4 - corrected and commented version 

plotCounts <- function(df){
  p <- ggplot(df, aes(x=sample, y=count)) +   #error n°1, missing comma and x=/y= between sample and count
    geom_bar(stat = "identity")
  ggsave("plot.pdf", plot=p)                  #needs plot=p and maybe width and heights infos
  return(p)                                   #p is the variable inside the funciton, that's the one needing to be returned
}

# Question 5 corrected and commented version 

matrixInfo <- function(mat){
  nrows <- nrow(mat)
  ncols <- ncol(mat)            #it appeared that nrows  variable and nrow command are inverted with the ncols and ncol
  cat("Rows:", nrows, "\n")     #cols and rows do not exists, our two variable are nrow and ncols.
  cat("Cols:", ncols, "\n")
}
runMatrixInfo <- function(file){
  data <- read.csv(file)
  matrixInfo(data)  #new line and the previous function was matrixInfo, not matrixinfo
}

# ESERCIZIO 1

readAndSaveSparseMatrix <- function(mtx_file, output_file = "dense_matrix.csv") {
  S <- readMM(mtx_file)
  D <- as.matrix(S)
  write.table(D, file = output_file, sep = ",", col.names = NA, quote = FALSE)
  nrows <- nrow(D)
  ncols <- ncol(D)
  return(list(nrows, ncols))
}

# ESERCIZIO 2

run_container <- function(local_dir) {
  system("docker build -t matrix_container .")
  system(paste0("docker run --rm -v \"", local_dir, ":/data\" matrix_container Rscript /app/convertMatrix.R"))
}

# ESERCIZIO 3
devtools::create("sparseMatrixPkg")
devtools::document("sparseMatrixPkg")
devtools::build("sparseMatrixPkg")
devtools::check("sparseMatrixPkg")

# git init
# git add .
# git commit -m "first commit"
# git remote add origin https://github.com/tuonome/sparseMatrixPkg
# git push -u origin main
https://github.com/FedericoR320/sparseMatrixPkg
# git push -u origin main

