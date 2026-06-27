data_bodyfat<-read.csv("bodyfat.csv",header=TRUE,sep=",")
names(data_bodyfat)
str(data_bodyfat)
head(data_bodyfat)
summary(data_bodyfat)
colnames(data_bodyfat)[1]<-"triceps"
colnames(data_bodyfat)[2]<-"thigh"
colnames(data_bodyfat)[3]<-"midarm"
colnames(data_bodyfat)[4]<-"bodyfat"
attach(data_bodyfat)
mod<-lm(bodyfat~triceps+thigh+midarm)
summary(mod)
plot(mod)


y<-c(7,9,14)
x1<-c(1,2,3)
x2<-c(2,1,3)
matriks<-rbind(y,x1,x2)
matriks<-as.data.frame(matriks)
colnames(matriks)[1]<-"penjualan"
colnames(matriks)[2]<-"iklan"
colnames(matriks)[3]<-"sales"
model_dugaan<-lm(penjualan~iklan+sales,data=matriks)
summary(model_dugaan) 


