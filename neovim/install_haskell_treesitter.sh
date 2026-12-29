sudo pacman -S --needed libatomic tree-sitter tree-sitter-cli
github_target="https://github.com/tree-sitter/tree-sitter-haskell/releases/download/v0.24.1/tree-sitter-haskell.tar.gz"

hash="6de8df35aa0429c10f172b9f81e11d7013c610e34aba38ad66ea383a3599c0bd"

temp_dir="$(mktemp -d)"
pushd "$temp_dir"

wget "$github_target"
if [ ! -f "./tree-sitter-haskell.tar.gz" ]; then
	echo "Fetched tarball did not exist";
	exit 1
fi

calc_sum=$(sha256sum "./tree-sitter-haskell.tar.gz" | awk '{ print $1; }')

if [ $calc_sum != $hash ]; then
	echo "hash $hash != $calc_sum"
	exit 1
fi

mkdir ./build_dir
tar -xzf "./tree-sitter-haskell.tar.gz" -C build_dir
pushd ./build_dir

echo "Generating and building parser"
tree-sitter generate && tree-sitter build

nvim_runtime_dir="$HOME/.local/share/nvim/share/nvim/runtime"
haskell_queries_dir="${nvim_runtime_dir}/queries/haskell"
echo "copying query files to $haskell_queries_dir"
if [ ! -d haskell_queries_dir ]; then
	echo "making '${haskell_queries_dir}' dir in runtime dir"
	mkdir -p "$haskell_queries_dir"
fi

cp ./queries/* "$haskell_queries_dir"

nvim_parser_dir="${nvim_runtime_dir}/parser"
if [ ! -d $nvim_parser_dir]; then
	echo "making ${nvim_parser_dir}"
	mkdir -p "$nvim_parser_dir"
fi

haskell_so_file="${nvim_parser_dir}/haskell.so"
if [ ! -f $haskell_so_file ]; then
	echo "copying parser to $haskell_so_file"
	cp ./parser.so $haskell_so_file
fi

popd
popd
