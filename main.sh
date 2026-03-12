#!/system/bin/sh


end() {
  echo "obridado por testar."
}

tweaks() {
  echo "em dev ainda.."
}

menu(){
echo "Ola, esse script de otimização esta em beta, pode contem bugs e erros"
sleep 0.5
echo " "
sleep 0.5
echo "menu inicial"
echo " "
sleep 0.75
echo "1 -- aplicar tweaks"
sleep 0.5
echo "2 -- aplicar debloat basico"
sleep 0.5
echo "3 -- mudar a resolução"
sleep 0.5
echo "4 -- melhorar touch"
sleep 0.5
echo "0 -- resetar tudo."
echo " "
sleep 0.75
echo "digite a opçao desejada:"
}

while true; do
  menu
read opcao_desejada
  
  case $opcao_desejada in
  
  1)
   echo "n esta pronto."
  sleep 0.5
  echo "obrigado por testar." 
  sleep 1
  break
  ;;
  2)
   echo "n esta pronto"
      sleep 0.5
      echo "obrigado por testar." 
  sleep 1
  break
  ;;
  3)
    break
  ;;
  *)
  esac
 sleep 1
 
done