--[[

Nome da criatura
Descrição
Som que faz
Atributos
    Ataque
    Defesa
    Vitalidade
    Velocidade
    Inteligência
Habilidades
    Furtividade
    Explosão

=======================================================
|
| CREEPER
| Um monstro muito sagaz que explode na sua cara.
|
| Som: Tsssss
|
| Atributos:
|   Ataque: ########00
|   Defesa: ###0000000
|   ...
|
|
=======================================================

--]]

-- UTF-8
-- Executa algo no terminal antes de iniciar o programa
os.execute("chcp 65001")

--  criatura
local monsterName = "Enderman"
local description = "Um monstro alto que odeia água e não gosta de ser observado"
local emoji = "😈"
local sound = "Vwoop"
local favoriteTime = "Noturno"
local item = "Ender Pearl"
-- Atributos
local attackAtribute = 6
local defenseAtribute = 4
local lifeAtribute = 8
local speedAtribute = 2
local inteligenceAtribute = 10

-- função  que recebe um atributo e nos retorna uma barra de progresso em string / texto
local function getProgressBar(attribute, fullchart, emptychart)
    local barraprogresso = ""
    if fullchart == nil then fullchart = "▰" end
    if emptychart == nil then emptychart = "▱" end
    for c =1, 10, 1 do
        if c <= attribute then
            barraprogresso = barraprogresso..fullchart
        else
            barraprogresso = barraprogresso..emptychart
        end
    end
    return(barraprogresso)
end

print(getProgressBar(speedAtribute))
-- Cartão
print("=======================================================")
print("|")
print("| "..monsterName)
print("| "..description)
print("|")
print("| Item dropado: "..item)
print("| Som produzido: "..sound)
print("| Emoji favorito: "..emoji)
print("| Horário favorito: "..favoriteTime)
print("|")
print("| Atributos")
print("|     Ataque:       "..getProgressBar(attackAtribute))
print("|     Defesa:       "..getProgressBar(defenseAtribute))
print("|     Vida:         "..getProgressBar(lifeAtribute))
print("|     Velocidade:   "..getProgressBar(speedAtribute))
print("|     Inteligência: "..getProgressBar(inteligenceAtribute))
print("|")
print("|")
print("=======================================================")
