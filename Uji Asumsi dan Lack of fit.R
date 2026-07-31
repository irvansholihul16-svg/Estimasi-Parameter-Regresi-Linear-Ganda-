library(readr)
tobaco<-read_xlsx("tobacco.xlsx")
str(tobaco)
mod_tobaco<-lm(Tobacco~Alcohol,data=tobaco)
summary(mod_tobaco)
#Uji Asumsi
#Asumsi Normalitas
shapiro.test(mod_tobaco$residuals)
plot(mod_tobaco,which = 2)
#Homokesdatisitas
lmtest::bptest(mod_tobaco)
plot(mod_tobaco, which=1)
#uji non autokorelasi
lmtest::dwtest(mod_tobaco)
# multikolinearitas
#hanya untuk model regresi ganda 
#uji linearitas
lmtest::resettest(mod_tobaco)

#Kesimpulan
#uji shapiro wilk menunjukan nilai p-value yang 0.01 yang lebih kecil dari 0.05 
#sehingga keputusan tolak Ho dan dapat disimpulkan bahwa data tidak berdistribusi normal

#Uji Homogenitas menunujukan nilai p-value sebesar 0.6 sehingga lebih dari alpha 0.05 dan dapat disimpulkan 
#bahwa residual dari data tersebut homogen

#Uji non-autokorelasi menunjukan hasil p-value sebesar 0.03 yang lebih kecil dari alpha 0.05 sehingga 
#tolak ho maka dapat disimpulkan bahwa data tersebut terjadi autokorelasi atau residual saling berhubungan 

#Uji Linearitas memberikan hasil p-value sebesar 0.4 yang lebih besar dari 0.05 sehingga dapat disimpulkan
#bahwa data tersebut memiliki hubungan linear


#______Penanganan pelanggaran asumsi_______
#karena bbrp asumsi yaitu normalitas dan non autokorelasi terlanggar maka kit akan menggunakan model regresi robust 
#dengan pertimbangan terdapat outlier ekstrem pada data setelah dilakukan pengecekan dengan plot diagnostik 
install.packages("MASS")
library(MASS)
mod_robust<-rlm(Tobacco~Alcohol,data=tobaco)
summary(mod_robust)
plot(mod_robust)


