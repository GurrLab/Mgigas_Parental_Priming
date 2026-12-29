# modified for personal Lenovo PC at PT Whitney summer 2018
# last modification on 20261216 by SJG

# Objective: view the regression for the tris cal curve 
# Why? required for downstream seacarb adjustment of discrete pH to total scale following guide to best practices 

# Which lines to change? 
# line 13 - change directory to your computer to access pH_Calibration_Files folder
# line 15, change the name to the target file for plotting within the folder pH_Calibration_Files
# line 24 - change the pdf name at the end of the directory to the same name as the input file in line 15 ( simply change change .csv to .pdf)
# how to execute plot? highlight lines 24 - 28 and hit Cntrl+Enter 
# view the plot, is your regression >0.9 R2? Proceed. If not, the tris in your subsample needs to be replaced. Rerun the tris curve 
setwd("C:/Users/gurrs/Documents/6_Github_repositories/GurrLab/Mgigas_Parental_Priming/RAnalysis/Data/pH_Calibration_Files") #set working directory

Calib.Data <-read.table("20190121_EXAMPLE.csv", header=TRUE, sep=",", na.string="NA", as.is=TRUE) #reads in the data files
model <-lm(mVTris ~ TTris, data=Calib.Data) #runs a linear regression of mV as a function of temperature
coe <- coef(model) #extracts the coeffecients
R2<-summary(model)$r.squared
plot(mVTris ~ TTris, data=Calib.Data)
abline(lm(mVTris ~ TTris, data=Calib.Data))
legend('topleft', legend = bquote(R^2 == .(format(R2, digits = 3))), bty='n')


pdf("C:/Users/gurrs/Documents/6_Github_repositories/GurrLab/Mgigas_Parental_Priming/RAnalysis/Data/pH_Calibration_Files/plots/20190121_EXAMPLE.pdf")
plot(mVTris ~ TTris, data=Calib.Data)
abline(lm(mVTris ~ TTris, data=Calib.Data))
legend('topleft', legend = bquote(R^2 == .(format(R2, digits = 3))), bty='n')
dev.off()
