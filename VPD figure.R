sat.e <- function(T){
  0.611*exp((17.502*T)/(T+240.97))
}

tempP <- seq(-10,35,by=0.1)
plot(tempP,sat.e(tempP), type="l", ylab="Vapor pressure (KPa)", xlab="Temperature (C)", ylim=c(0,6),
     xlim=c(0,36),axes=FALSE, lwd=2)
axis(1, seq(-10,35,by=5) )
axis(2,seq(0,6,by=0.5), las=2)
text(36,sat.e(35)+0.15, "100%")
gridx <- seq(0,35,by=5)
for(i in 1:length(gridx)){
  abline(v=gridx[i], col="gray80", lty=3)
}
gridy <- seq(0,6,by=0.5)
for(i in 1:length(gridy)){
  abline(h=gridy[i], col="gray80", lty=3)
}

for(i in 1:9){
points(tempP,sat.e(tempP)*(i/10), type="l")
text(36,(sat.e(35)*(i/10)), paste0(i*10,"%"))
}

