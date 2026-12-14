# =============================================================================
# Helper functions for analysis.Rmd
#
# Richness, recurrence and coverage indicators for property listing data
# (Chao2-BC estimator, Lagos et al., 2026).
# =============================================================================


# Clean concept names so that the FACT output and the domain file match:
# remove spaces, "_" and "-", and convert to lower case.
clean_concept <- function(x) {
  x <- gsub("[ _-]", "", x)
  tolower(x)
}


# Incidence matrix for ONE concept.
# Rows = coded properties, columns = participants.
# A cell is 1 if the participant mentioned the property, 0 otherwise.
# (A participant who gave two responses with the same code counts once.)
incidence_matrix <- function(properties, participants) {
  counts <- table(properties, participants)
  (unclass(counts) > 0) * 1
}


# Q vector: Q[k] = number of properties mentioned by exactly k participants.
get_Q <- function(mtI) {
  n_participants <- ncol(mtI)
  freq <- rowSums(mtI)
  Q <- tabulate(freq, nbins = n_participants)
  names(Q) <- paste0("Q", 1:n_participants)
  Q
}


# Bias-corrected Chao2 estimator of total property richness.
chao2_bc <- function(Q) {
  n_participants <- length(Q)
  S_obs <- sum(Q)
  Q1 <- Q[1]
  Q2 <- Q[2]
  A  <- (n_participants - 1) / n_participants
  unname(S_obs + A * Q1 * (Q1 - 1) / (2 * (Q2 + 1)))
}


# Estimated sample coverage.
coverage <- function(Q) {
  n_participants <- length(Q)
  U  <- sum(Q * 1:n_participants)
  Q1 <- Q[1]
  Q2 <- Q[2]
  if (Q1 == 0 && Q2 == 0) return(1)
  unname(1 - Q1 / U * (Q1 * (n_participants - 1)) /
                      (Q1 * (n_participants - 1) + 2 * Q2))
}


# All indicators for ONE concept, from its incidence matrix.
concept_indicators <- function(mtI) {
  Q <- get_Q(mtI)
  data.frame(
    T        = ncol(mtI),                 # contributing participants
    U        = sum(Q * seq_along(Q)),     # total coded property mentions
    Sobs     = sum(Q),                    # observed property richness
    Scut     = sum(Q[-(1:2)]),            # properties mentioned by >= 3 participants
    Q1       = unname(Q[1]),
    Q2       = unname(Q[2]),
    Chao2BC  = chao2_bc(Q),
    Coverage = coverage(Q)
  )
}


# Cosine similarity between the COLUMNS of a matrix.
cosine_similarity <- function(m) {
  norms <- sqrt(colSums(m^2))
  crossprod(m) / outer(norms, norms)
}


# Percentage of values in x that are lower than a reference value.
percentile_below <- function(x, value) {
  round(100 * mean(x < value))
}
