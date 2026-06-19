FROM r-base
COPY convertMatrix.R /app/
RUN R -e "install.packages('Matrix')"