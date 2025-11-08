using Distributions, LaTeXStrings, Plots, Random

m=100 #tamaño de la muestra

# elegimos aleatoriamente el valor del parámetro

θ_p=rand(1:3);

θ=DiscreteUniform(1,3)#Priori no informativa

Θ=1:3

scatter(Θ,pdf.(θ,Θ),label="Distribución a priori de θ",xlabel=L"θ",ylabel=L"ρ(Θ)")

# 

m=100
maximumsim=zeros(Float64,m)
ma_sim=rand(Uniform(0,θ_p),m)

#muestra aleatoria al tamaño de muestra i

ma_simi=[ma_sim[1:i] for i in 1:m] 

maxxobs_sim=[maximum(ma_simi[i]) for i in 1:m]
print(maxxobs_sim[6])

function ρ_xobs(θ::Int,n::Int,m::Float64) #distribución a posterior
    Θ=[1,2,3]
    L= (m<=θ) ? float(θ)^(-n) : 0.0
    ∑L=sum( (m<=t) ? float(t)^(-n) : 0.0 for t in 1:3)
    return L/∑L
end

ρ_xobs(1,3,1.65)
ρ_xobs(2,3,1.65)
ρ_xobs(3,3,1.65)

posteriorsim=zeros(Float64,m+1,3) #Matriz de (m+1)x3 aquí guardaremos las probabilidades a posterior 

posteriorsim[1,:]=[1/3,1/3,1/3]

function posteriorvector(n::Int64,x::Float64)
    Θ=1:3
    return[ρ_xobs(θ,n,x) for θ ∈ Θ]
end

for i in 1:m
    posteriorsim[i+1,:]=posteriorvector(i,maxxobs_sim[i])
end

print(posteriorsim)

numsim=1:20

p=plot(numsim, posteriorsim[1:20,1], label="θ=1", xlabel="Número de simulación", ylabel="P(θ | X)", lw=2,color=1)
plot!(numsim, posteriorsim[1:20,2], label="θ=2", lw=2,color=2)
plot!(numsim, posteriorsim[1:20,3], label="θ=3", lw=2, color=3,title="Probabilidades a posteriori (n=$m, θᵥ=$θ_p)")

#plot!(numsim, posteriorsim[:,3], label="θ=3", lw=2, color=3,title="Probabilidades a posteriori (n=$m, θᵥ=$θ_p)")

display(p)





##Cuentitas del 4 monografía

nesimo(n)=(exp(-(3.5))*((3.5)^n))/(n*factorial(big(n)))

p=sum(nesimo(n) for n in 3:566)

p2=(1/3.5)*(1-(1/exp(3.5))*(4.5))

ρy3_y2=p/p2

print(ρy3_y2)