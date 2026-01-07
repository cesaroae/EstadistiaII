using GLM, Distributions, DataFrames, Random, Plots, CSV

Random.seed!(123)

m=1000

x= rand(Normal(164,15),m);
y= -5 .+ 0.99.* x .+ randn(m);

df= DataFrame(x=x,y=y)

scatter(df.x,df.y,label="datos",xlabel="x",ylabel="y")

MLS = lm( @formula(y ~ x),df )

# si se van a ocupar varias variables explicativas la sintáxis quedaría comprobarlo

# MLS= lm( @formula(y ~ x + γ + τ ),df )

display(MLS)

xrango=range(minimum(df.x),maximum(df.x),length=200)
y_pred=predict(MLS,DataFrame(x = xrango))

plot!(xrango,y_pred,label="Recta estimada",lw=5,color=5)

println(coeftable(MLS))
α_estim=coef(MLS)[1]
β_estim=coef(MLS)[2]

df_1 = CSV.read("datos_regresion_1000.csv", DataFrame)

# altura de hijos = Y _i
# altura papás = x_i

MLS_2 = lm(@formula(altura_hijos ~ altura_papas), df_1)

display(MLS_2)

scatter(df_1.altura_papas, df_1.altura_hijos, xlabel="Altura papás", ylabel="Altura hijos", title="Altura hijos vs Altura papás",label="Datos")
plot!(df_1.altura_papas,predict(MLS_2),label="Recta ajustada",lw=3,color=8)

α1_estim=coef(MLS_2)[1]
β1_estim=coef(MLS_2)[2]

residuos2=residuals(MLS_2)
histogram(residuals(MLS_2),normalize=true, label="residuos",nbins=10)
rr = collect(range(-5,5,length=1000));
plot!(rr,pdf(Normal(mean(residuos2),std(residuos2)),rr),label="Normal")

# ¿eL ERROR se distribuye normal? 
# Se tienen que hacer prubeas de bondad de ajuste sobre los para poder comprobarlo

#=

La prueba de Shapiro-Wilk se utiliza para contrastar las siguientes hipótesis
H_0: ϵ ~ Normal (El error se distribuye normal)       H_1: ϵ no se distribuye normal

=#

using HypothesisTests
pruebaSW2=ShapiroWilkTest(residuos2)

# Para valores muy pequeños del p-value se rechaza que el error se disttribuye normal y para 
# valoresmuy grandes del p-value no se rechaza normalidad

# altura hijos = Y_i a explicar
# peso_hijos = x_i explicativa

MLS_3 = lm(@formula(altura_hijos ~ peso_hijos), df_1)

scatter(df_1.peso_hijos, df_1.altura_hijos, xlabel="Peso hijos", ylabel="Altura hijos", title="Altura hijos vs Peso hijos", label="Datos")
plot!(df_1.peso_hijos, predict(MLS_3), label="Recta ajustada")

α1_estim=coef(MLS_3)[1]
β1_estim=coef(MLS_3)[2]

residuos3=residuals(MLS_3)
histogram(residuals(MLS_3),normalize=true, label="residuos",nbins=10)
rr = collect(range(-7,7,length=1000));
plot!(rr,pdf(Normal(mean(residuos3),std(residuos3)),rr),label="Normal")

pruebaSW3=ShapiroWilkTest(residuos3)

# peso hijos = Y_i dependiente
# peso papás = x_i independiente

MLS_4 = lm(@formula(peso_hijos ~ peso_papas), df_1)

scatter(df_1.peso_papas, df_1.peso_hijos, xlabel="Peso papás", ylabel="Peso hijos", title="Peso hijos vs Peso papás", label="Datos")
plot!(df_1.peso_papas, predict(MLS_4), label="Recta ajustada")

residuos4=residuals(MLS_4)
histogram(residuals(MLS_4),normalize=true, label="residuos",nbins=10)
rr = collect(range(-8,8,length=1000));
plot!(rr,pdf(Normal(mean(residuos4),std(residuos4)),rr),label="Normal")

pruebaSW4=ShapiroWilkTest(residuos4)

# peso hijos = Y_i dependiente
