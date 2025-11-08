using Distributions, QuadGK, Optim, LaTeXStrings, Plots

g(x)=(cdf(Gamma(900 * x[1],x[1]),2160) - 0.95)^2

begin
    include("06EDA.jl") # en misma carpeta
end

res2=EDA(g,[0.002],[0.0025],tamgen=1000,propselec=0.3)

β_prior=res2.x[1]

α_prior=900*β_prior

# distribución a priori de λ

λ=Gamma(α_prior,1/β_prior)

# a)

θ_bayes1=mean(λ)

# b)

γ_1=ccdf(λ,1440)

Θ=range(0.0,2000.0,length=301)

plot(Θ,pdf.(λ,Θ),label="Distribución a prior de θ",xlabel=L"λ",ylabel="π(λ|α_0,β_0)")

# muestra aleatoria observada

x_obs=(679,703,748,739,693)

n=length(x_obs)

∑x_i=sum(x_obs)

α_posterior=α_prior+∑x_i

β_posterior=β_prior+n

# distribución a posterior de λ

λ_post=Gamma(α_posterior,1/β_posterior)

ccdf(λ_post,1440)

plot(Θ,pdf.(λ_post,Θ),label="Distribución a posterior de λ",xlabel=L"λ",ylabel=L"ρ(λ|x_{obs},π)")

θ_bayes2=mean(λ_post)

plot(Θ, pdf.(λ, Θ), label="Distribución a priori",xlabel=L"λ",ylabel=L"π(λ \mid α_0,β_0)",lw=2)

# --- Actualización secuencial ---
α = α_prior
β = β_prior

for i in 1:n
    α += x_obs[i]
    β += 1
    λ_post = Gamma(α, 1/β)
    plot!(Θ, pdf.(λ_post, Θ),label="Posterior con " * " $i " * "observaciones",lw=1,color=i+3)
end

title!("Actualización secuencial")
