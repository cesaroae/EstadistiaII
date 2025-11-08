using Distributions, Plots, Random, Optim, QuadGK, LaTeXStrings

#=

    Sea X_1,…,X_n una muestra aleatoria proveniente de una distribución uniforme en el
    intervalo ]0,θ[ con 0<θ=?

=#

# tamaño de la muestra

n=100

# valor verdadero del parámetro seleccionado aleatoriamente

θ_v=rand(1:20);

# muestra aleatoria Uniforme(0,θ)

ma=rand(Uniform(0,θ_v),n) 

# máximo muestral

maxx_obs=maximum(ma) 

#=

    Sabemos que el modelo a priori que resulta ser familia conjugada es una Pareto(α,β)
    al proponer una priori no informativa tenemos que hacer que los hiperparámetros de la
    distribución tiendan a cero por lo que si tomamos valores muy pequeños para los
    hiperpárametros entonces estamos menos sesgadas

=#

θ=Pareto(0.01,0.01)

Ranθ=range(0.01,10.0,length=301)

plot(Ranθ,pdf.(θ,Ranθ),xlabel="θ",ylabel="ρ(θ)",label="Distribución a priori no informativa")

#=

    Utilizaremos una distribución a priori informativa

=#

β_prior=2

α_prior=7

θ=Pareto(α_prior,β_prior)

plot(Ranθ,pdf.(θ,Ranθ),xlabel="θ",ylabel="ρ(θ)",label="Distribución a priori no informativa")

#= 

    Esta distribución a priori me dice que es mas probable que el parámetro es cercano a dos
    y muy poco probable de que tenga valores muy altos

    Entonces ya que la familia Pareto es modelo conjugado para la Uniforme(0,θ), esto 
    significa que la distribución a posterior de θ se distribuye como una Pareto con distintos
    hiperparámetros

=#

β_post=max(β_prior,maxx_obs) 

α_post=n+α_prior

θ_post=Pareto(α_post,β_post)

Ranθ_xobs=range(β_post,β_post+10,length=301)

plot(Ranθ_xobs,pdf.(θ_post,Ranθ_xobs),xlabel="θ",ylabel=L"ρ(θ|\mathbf{x_{obs}})",label="Distribución a posterior")

θ_bayes1=mean(θ_post)

θ_bayes2=median(θ_post)

θ_bayes3=mode(θ_post)

#=

    Para programar la predictiva a posterior lo haremos utilizando la funcion 
    mixture de la paqueteria distributions

=#

X_1=Uniform(0,β_post)

X_2=Pareto(α_post,β_post)

p=α_post/(α_post+1)

#=

    Como la predictiva a posterior es una combinación lineal convexa de densidades entonces
    para programarla ocupamos MixtureModel el cual sirve para declarar combinaciones lineales
    convexas de distribuciones

=#

# F_X(x)=p(F_X_1(x))+(1-p)(F_X_2(x))

X=MixtureModel([X_1,X_2],[p,1-p]) 

RanX=range(0.0,20.0,length=301)

plot(RanX,pdf.(X,RanX),xlabel=L"x_{n+1}",ylabel=L"ρ(x_{n+1}|\mathbf{x}_{obs})",label="Distribución predictiva a posterior",lw=2)

vline!([maxx_obs],label=L"x_{(n)}^{obs}")


