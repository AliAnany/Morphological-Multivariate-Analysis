###############################################################
# Morphological Data Analysis
# PCA + PCoA + AHC + Heatmap
# Input: morphological data.xlsx
###############################################################

############################
# Install packages
############################

packages <- c(
  "readxl",
  "tidyverse",
  "FactoMineR",
  "factoextra",
  "ape",
  "cluster",
  "vegan",
  "pheatmap",
  "RColorBrewer"
)

new.packages <- packages[!(packages %in% installed.packages()[,"Package"])]

if(length(new.packages))
  install.packages(new.packages)

lapply(packages, library, character.only = TRUE)

###############################################################
# Read Excel File
###############################################################

data <- read_excel("morphological data.xlsx")

head(data)

###############################################################
# Row names
###############################################################

rownames(data) <- paste0("G", data$Genotypes)

data <- data[,-1]

###############################################################
# Missing values
###############################################################

sum(is.na(data))

for(i in 1:ncol(data))
{
  data[is.na(data[,i]),i] <-
    mean(data[[i]],na.rm=TRUE)
}

###############################################################
# Standardization
###############################################################

data.scaled <- scale(data)

###############################################################
# PCA
###############################################################

pca <- PCA(data.scaled,
           graph=FALSE)

###############################################################
# Eigenvalues
###############################################################

eig <- get_eigenvalue(pca)

print(eig)

write.csv(eig,
          "PCA_Eigenvalues.csv")

###############################################################
# Scree Plot
###############################################################

pdf("PCA_ScreePlot.pdf",8,6)

fviz_eig(
  pca,
  addlabels=TRUE,
  ylim=c(0,60)
)

dev.off()

###############################################################
# PCA Individuals
###############################################################

pdf("PCA_Individuals.pdf",8,6)

fviz_pca_ind(
  pca,
  geom="point",
  repel=TRUE,
  pointsize=3,
  col.ind="steelblue"
)

dev.off()

###############################################################
# PCA Variables
###############################################################

pdf("PCA_Variables.pdf",8,6)

fviz_pca_var(
  pca,
  col.var="contrib",
  gradient.cols=c("blue","yellow","red")
)

dev.off()

###############################################################
# PCA Biplot
###############################################################

pdf("PCA_Biplot.pdf",9,7)

fviz_pca_biplot(
  pca,
  repel=TRUE,
  col.var="red",
  col.ind="darkblue"
)

dev.off()

###############################################################
# PCoA
###############################################################

distance <- dist(data.scaled,
                 method="euclidean")

pcoa.result <- ape::pcoa(distance)

coordinates <- data.frame(
  Genotype=rownames(data),
  Axis1=pcoa.result$vectors[,1],
  Axis2=pcoa.result$vectors[,2]
)

write.csv(coordinates,
          "PCoA_Coordinates.csv",
          row.names=FALSE)

###############################################################
# PCoA Plot
###############################################################

pdf("PCoA.pdf",8,6)

ggplot(coordinates,
       aes(Axis1,
           Axis2,
           label=Genotype))+
  
  geom_point(size=3,
             colour="blue")+
  
  geom_text(vjust=-0.5,
            size=3)+
  
  theme_bw()+
  
  labs(
    title="Principal Coordinate Analysis",
    x="PCoA1",
    y="PCoA2"
  )

dev.off()

###############################################################
# Agglomerative Hierarchical Clustering
###############################################################

hc <- hclust(distance,
             method="ward.D2")

###############################################################
# Dendrogram
###############################################################

pdf("AHC_Dendrogram.pdf",8,8)

fviz_dend(
  hc,
  k=4,
  rect=TRUE,
  rect_fill=TRUE,
  cex=.7
)

dev.off()

###############################################################
# Cluster membership
###############################################################

clusters <- cutree(hc,k=4)

write.csv(
  data.frame(
    Genotype=rownames(data),
    Cluster=clusters
  ),
  "AHC_Clusters.csv",
  row.names=FALSE
)

###############################################################
# Heatmap
###############################################################

colors <- colorRampPalette(
  brewer.pal(9,"RdYlBu")
)(100)

annotation <- data.frame(
  Cluster=as.factor(clusters)
)

rownames(annotation) <- rownames(data)

pdf("Heatmap.pdf",
    width=9,
    height=11)

pheatmap(
  data.scaled,
  color=colors,
  annotation_row=annotation,
  clustering_method="ward.D2",
  clustering_distance_rows="euclidean",
  clustering_distance_cols="euclidean",
  fontsize=8,
  border_color=NA
)

dev.off()

###############################################################
# Trait Correlation
###############################################################

correlation <- cor(data.scaled)

write.csv(
  correlation,
  "Trait_Correlation.csv"
)

###############################################################
# Export PCA Scores
###############################################################

scores <- as.data.frame(pca$ind$coord)

scores$Genotype <- rownames(data)

write.csv(
  scores,
  "PCA_Scores.csv",
  row.names=FALSE
)

###############################################################
# Export Variable Contributions
###############################################################

variables <- as.data.frame(pca$var$contrib)

variables$Trait <- rownames(variables)

write.csv(
  variables,
  "PCA_Trait_Contribution.csv",
  row.names=FALSE
)

###############################################################
# Finished
###############################################################

cat("Analysis completed successfully!\n")

cat("Generated files:\n")

cat("PCA_Eigenvalues.csv\n")
cat("PCA_Scores.csv\n")
cat("PCA_Trait_Contribution.csv\n")
cat("PCoA_Coordinates.csv\n")
cat("AHC_Clusters.csv\n")
cat("Trait_Correlation.csv\n")
cat("PCA_ScreePlot.pdf\n")
cat("PCA_Individuals.pdf\n")
cat("PCA_Variables.pdf\n")
cat("PCA_Biplot.pdf\n")
cat("PCoA.pdf\n")
cat("AHC_Dendrogram.pdf\n")
cat("Heatmap.pdf\n")
