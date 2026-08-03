
import std.process;
import std.file;
import std.path;
import std.stdio;
void main()
{
	string caminhoarquivo=buildPath("..","t.sh");

	 string script="echo '' >teste.sh";
	 std.file.write(caminhoarquivo,script);


	
}
