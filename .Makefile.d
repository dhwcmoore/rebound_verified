src/Core.vo src/Core.glob src/Core.v.beautified src/Core.required_vo: src/Core.v 
src/Core.vio: src/Core.v 
src/Core.vos src/Core.vok src/Core.required_vos: src/Core.v 
src/Markets.vo src/Markets.glob src/Markets.v.beautified src/Markets.required_vo: src/Markets.v src/Core.vo
src/Markets.vio: src/Markets.v src/Core.vio
src/Markets.vos src/Markets.vok src/Markets.required_vos: src/Markets.v src/Core.vos
src/Capital.vo src/Capital.glob src/Capital.v.beautified src/Capital.required_vo: src/Capital.v src/Core.vo
src/Capital.vio: src/Capital.v src/Core.vio
src/Capital.vos src/Capital.vok src/Capital.required_vos: src/Capital.v src/Core.vos
src/AppendixCoqSnippets.vo src/AppendixCoqSnippets.glob src/AppendixCoqSnippets.v.beautified src/AppendixCoqSnippets.required_vo: src/AppendixCoqSnippets.v src/Core.vo src/Markets.vo src/Capital.vo
src/AppendixCoqSnippets.vio: src/AppendixCoqSnippets.v src/Core.vio src/Markets.vio src/Capital.vio
src/AppendixCoqSnippets.vos src/AppendixCoqSnippets.vok src/AppendixCoqSnippets.required_vos: src/AppendixCoqSnippets.v src/Core.vos src/Markets.vos src/Capital.vos
