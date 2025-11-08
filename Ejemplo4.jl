using Distributions, Plots, LaTeXStrings, Random, QuadGK

# m.a Bernoulli(θ) 0<θ<1

θ=Beta(2,3)
Ξ=range(0.0,1.0;length=500)
plot(Ξ,pdf.(θ,Ξ),xlabel=L"θ",ylabel="ρ(θ)",label="Distribución a priori")
plot(Ξ,cdf.(θ,Ξ),xlabel=L"θ",ylabel="F_Θ(θ)")

n=25

#x_obs=(0,0,0)

x_obs=rand(Bernoulli(0.2),n)# Muestra aleatoria Bernoulli(0.2) de tamaño 25

println(x_obs)

∑x_i=sum(x_obs)
β_prima=n-∑x_i
θ_x_obs=Beta(∑x_i+1,n-∑x_i+1)
plot(Ξ,pdf.(θ_x_obs,Ξ),xlabel=L"θ",ylabel=L"ρ(θ|\mathbb{x}^{obs})",label="Distribución a posteriori")
vline!([mean(θ_x_obs)],color=3,label=L"E(θ)")
vline!([median(θ_x_obs)],color=5,label="Mediana(θ)")
vline!([mode(θ_x_obs)],color=6,label="Moda(θ)")
vline!([γ_b],color=7,label="Moda(θ)")


#=

    Como estimación bayesiana de θ podemos utilizar la moda, mediana o esperanza

=#

θ_bayes_priori1=mean(θ)
θ_bayes_priori2=mode(θ)
θ_bayes_priori3=median(θ)

θ_bayes_posteriori1=mean(θ_x_obs)
θ_bayes_posteriori2=mode(θ_x_obs)
θ_bayes_posteriori3=median(θ_x_obs)

# Estimación por intervalo de mínima longitud

γ_b=quantile(θ_x_obs,0.95)

println("Mi estimación por intervalo de mínima longitud γ=0.95 es (0,$γ_b)")

#=

    Contrastaremos las siguientes hipótesis  

    H_1:0<θ<1/3         H_2:1/3≤θ≤2/3          H_3:2/3<θ<1

=#

g(x) = pdf(θ,x);
quadgk(g, 0.0, 1/3)
quadgk(g, 1/3, 2/3)
quadgk(g, 2/3, 1)

#Es equiprobable para todas las hipótesis

h(x)=pdf(θ_x_obs,x)
quadgk(h, 0.0, 1/3)
quadgk(h, 1/3, 2/3)
quadgk(h, 2/3, 1)

#Es más probable la primer hipótesis

# Por lo tanto tomaremos la hipótesis verdadera a H_1
