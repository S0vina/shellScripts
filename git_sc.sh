#!/bin/sh

# Função de ajuda (ativada pela flag -h)
show_help() {
	echo "Uso: git_sc.sh [OPÇÕES] [URL_DO_REPOSITORIO]"
	echo ""
	echo "Opções disponíveis"
	echo "	-h 	Exibe esta tela de ajuda com dicas para comandos"
	echo "	-n 	Cria um arquivo README.md e faz o primeiro commit automaticamente"
	echo ""
	echo "Exemplos:"
	echo "	git_sc.sh https://github.com/usuario/repo.git"
	echo "	git_sc.sh -n https://github.com/usuario/repo.git"
	echo " "
	echo "Comandos pertinentes:"
	echo "	git init - Cria uma pasta .git no diretório atual"
	echo "	git status - Apresenta a situação atual da branch (arquivos a serem commitados, estado da branch, etc)"
	echo "	git add - Prepara arquivos modificados, deletados ou movidos para serem commitados"
	echo "	git commit - Realiza um commit dos arquivos previamentes adicionados"
	echo " 	git push origin [branch] - Envia as alterações commitadas para o repositorio remoto"
	exit 0
}

# Inicializa as variáveis das flags como falsas
CREATE_NEW=0
URL_REPO=""

# Processa os argumentos passados para o script
while [ $# -gt 0 ]; do
	case "$1" in 
		-h)
			show_help
			;;
		-n)
			CREATE_NEW=1
			shift #Remove o argumento para buscar o próximo
			;;
		*)
			# Se não for uma flag, tem que ser o a URL_REPO
			URL_REPO="$1"
			shift
			;;
	esac
done 

# Validação: Se não passou repo e nem url, para o comando
if [-z "$URL_REPO" ]; then 
	echo "Erro: Você precia fornecer a URL do repositório remoto."
	echo "Digite 'git_sc.sh -h' para ajuda"
	exit 1
fi 

# Execução dos comandos git 
# echo "Iniciando o repositório Git local..."
git init

echo "Adicionando o repositório remoto (origin)..."
git remote add origin "$URL_REPO"

# Verifica se flag -n 
if [ "$CREATE_NEW" -eq 1 ]; then
	echo "Configurando novo repositório com primeiro commit..."

	# "Cria um README báscio com o nome da pasta atual"
	echo "# $(basename "$PWD")" > README.md 
	
	git add README.md 
	git commit -m "first commit"

	# Define a branch principal como main
	git branch -M main

	echo "Novo repositório local configurado com sucesso"
	echo "Para enviar ao remoto, use: git push -u origin main"
else 
	echo "Repositório configurado com a origin com sucesso!"
fi 




			
