#!/bin/sh 



echo "AVISO! 

não sou responsavel por qual quer dano ao dispositivo, como perda de dados etc.

"

sleep 0.5

echo "carregando script.."
sleep 1
echo " "

echo "carregando modos.."

twk1() {

}

dbt() {

}

amb1() {

}

amb2() {

}

amb3() {


}

echo "carregando infos.."

echo " iniciando menu.. " 
infos () {
echo "Modelo: $(getprop ro.product.model)"
    sleep 0.5
echo "Marca: $(getprop ro.product.brand)"
    sleep 0.5
echo "Fabricante: $(getprop ro.product.manufacturer)"
    sleep 0.5
echo "Codinome: $(getprop ro.product.device)"
    sleep 0.5
echo "Nome interno: $(getprop ro.product.name)"
    sleep 0.5
echo "Android: $(getprop ro.build.version.release)"
    sleep 0.5
echo "API: $(getprop ro.build.version.sdk)"
    sleep 0.5
echo "Build: $(getprop ro.build.display.id)"
    sleep 0.5
echo 
}

sleep 0.5

menu () {
    echo " 1 -- aplicar somente os tweaks " 
        sleep 0.5
    echo " 2 -- aplicar somente debloat "
        sleep 0.5
    echo " 3 -- aplicar ambos (modo basico) "
        sleep 0.5
    echo " 4 -- aplicar ambs (modo mediano) "
        sleep 0.5
    echo " 5 -- aplicar ambos (modo performance) "
        sleep 0.5
    echo " 6 -- aplicar ambos (modo jogos/extremo) "
}


echo " script carregado.. "
echo " "
sleep 0.7
echo " "

infos
sleep 0.5
echo " "
menu
sleep 0.5

while true; do

echo " 1 -- executar com root "
sleep 0.45
echo " 2 -- executar sem root "
sleep 0.45
echo " 0 -- sair "
sleep 0.5
read modo

    case $modo in

    1)
     modo_root
;;
    2)
     modo_adb
;;
    0)
    echo "saindo.."
   break
;;
   *)
   echo "opção ivalida, retonando ao menu.."
   ;;
  esac
done

while true; do
  menu
read opcao_desejada
  
  case $opcao_desejada in

  1)
    twk1
   break
;;
  2)
    dbt
  break
;;