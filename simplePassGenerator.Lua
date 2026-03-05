os.execute("chcp 65001")

local letters = {"a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"}
local number = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}
local special = {"!", "@", "#", "$", "%", "^", "&", "*", "(", ")", "-", "_", "=", "+", "[", "]", "{", "}", "|", ";", ":", "'", "\"", ",", ".", "<", ">", "/", "?"}
local charactersList = {
    letters, 
    number, 
    special
}

print("Quantos caracteres deseja em sua senha?")
local length = io.read("*n")

local password = ""
for i = 1, length, 1 do
    -- Get List
    local listIndex = math.random(#charactersList)
    local list = charactersList[listIndex]

    --get characters

    local characterIndex = math.random(#list)
    local char = list[characterIndex]

    --append charcater
    password = password.. char
end

print("Sua senha é: "..password)
