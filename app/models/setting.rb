class Setting
  include Nerdify::Model
  orm :mongoid
  
  # Acts As User
  # Você pode definr que esse modelo deve agir como um usuário
  # Para isso utilize o metodo acts_as_user que pode receber um array de opções:
  # - database_authenticatable*
  # - registerable*
  # - recoverable*
  # - rememberable*
  # - trackable*
  # - invitable*
  # - token_authenticable
  # - confirmable
  # - lockable
  # - timeoutable
  # - omniauthable
  # ------------------------------------------------------------------------------
  # acts_as_user
  # acts_as_user :database_authenticatable, :invitable
  
  # Associations
  # Cada modelo pode se relacionar com os demais de várias formas
  # Esses relacionamentos são definidos dentro do bloco associations
  # ----------------------------------------------------------------
  # associations do
  #   
  #   Tipos de associações possíveis
  #     - has_many: relacionamento 1 para N
  #     - has_one: relacionamento de 1 para 1
  #     - belongs_to: relacionamento de 1 para 1
  #     - has_and_belongs_to_many: relacionamento de N para N
  #   O nome da associação pode ser utilizado para reconhecer automaticamente o modelo
  #   Porém algumas opções de personalização podem ser passadas, como:
  #     - optional: usada no tipo belongs_to para que não seja obrigatório o relacionamento
  #     - class_name: para determinar uma classe diferente do nome da associação
  #     - inverse_of: para reconhecer o relacionamento inverso da outra classe
  #     - dependent: usado para criar uma relação de dependencia na exclusão
  #   -------------------------------------------------------------------------------------
  #   has_many :children
  #   belongs_to :parent, class_name: "ParentTest", inverse_of: :other_models
  #
  # end
  
  # Actions
  # Ações que podem ser relacionadas a um objeto ou uma coleção desta classe
  # São adicionadas ao modelo através do método action passando o nome da ação e opções de personalização
  # Essas ações são usadas para criar botões e rotas
  # Cada ação pode receber as seguintes opções:
  #   - only: usado para determinar onde haverá um botão para esta ação, (exemplo: only: %w(index show edit))
  #   - on: determinar se a ação é vinculada a uma coleção ou a um objeto através das opções :collection ou :member
  #   - class: classe usada para estilizar o botão
  #   - confirm: se setado para true, gera um alert de confirmação antes de executar ação após clique do usuário
  #   - method: determina o metodo que será usado pela rota, pode ser: get, post, put, patch ou delete
  #   - if: condicional para exibir ou não, além dela, você poderá condicionar a permissão do usuário na ability
  #   - render: opção de renderização que pode ser "page" ou "modal" ou "popover"
  # ---------------------------------------------------------------------------------------------------------------
  # action :show, only: %w(index), on: :member
  # action :new, only: %w(index), on: :collection
  # action :edit, only: %w(index show), on: :member, class: "btn btn-primary btn-labeled"
  # action :destroy, only: %w(index show), on: :member, confirm: true, method: :delete, class: "btn btn-danger btn-labeled"
  
  # Fieldset
  # Utilize fieldsets para agrupar campos relacionados
  # Além do nome do grupo de campos, você pode incluir opções como:
  #   - title: para exibir ou não o nome do grupo de campos (default: true)
  #   - size: para determinar o tamanho do grupo (default: :full)
  #   - panel: para organizar o grupo em um panel (default: true)
  # --------------------------------------------------------------------
  # fieldset :name do
  #
  #   Fields
  #   Dentro de um grupo de campos, você pode adicionar infinitos campos
  #   Se nenhuma opção for passada além do nome, o nome será usado para identificar o tipo automaticamente
  #   Existem vários tipos de campos, como:
  #     - text: campo de texto normal com apenas uma linha
  #     - textarea: campo de texto com multiplas linhas
  #     - checkbox: campo de marcação do tipo check pode ser usado como booleano ou uma determinada string
  #     - cnpj: campo de texto padrão com validação de formato e mascara de CNPJ
  #     - color: seletor de cores no estilo colorpicker tradicional
  #     - cpf: campo de texto padrão com validação de formato e mascara de CPF
  #     - cpf_or_cnpj: campo de texto padrão com validação de formato e mascara para CPF e CNPJ
  #     - credit_card: campo de texto para número de cartão de crédito com validações
  #     - date: seletor de data no estilo datepicker tradicional
  #     - decimal: campo de número
  #     - document: campo para upload de documentos (pdf, doc, etc...)
  #     - image: campo para upload de imagens (jpg, png, gif, etc...)
  #     - video: campo para upload de videos (avi, mpg, mov...)
  #     - spreadsheet: campo para upload de planilhas (xls...)
  #     - file: campo para upload de qualquer tipo de arquivo
  #     - email: campo de texto com validação de formato para e-mail
  #     - hidden: campo escondido no formulário, não aparece para usuário
  #     - html: editor wysiwyg estilo formulário de e-mail ou blog com opções de layout, anexo etc
  #     - money: campo para representar dinheiro com validação de formato
  #     - month: seletor de mês/ano
  #     - number: campo de número padrão
  #     - password: campo de senha padrão
  #     - phone: campo de telefone com validação de formato
  #     - radio: campo de marcação do tipo radiobutton para selecionar uma entre várias opções
  #     - select: campo de select para selecionar uma ou multiplas opções
  #     - search: campo de busca mais usado para filtros do que fieldsets
  #     - time: campo para informar horario
  #     - url: campo para inserir url com validação de formato incluindo http:// ou https:// 
  #     - week: campo para selecionar semanas
  #     - zip_code: campo de texto com validação de formato de CEP
  #   Além de todos esses tipos predeterminados de campos você pode personaliza-los passando opções:
  #     - presence: para tornar campo obrigatório
  #     - uniqueness: para tornar campo único
  #     - format: para passar uma validação de formato personalizada usando expressões regulares
  #     - mask: aplica a mascara de formato no campo
  #     - inclusion: para determinar as unicas opções válidas que devem ser exibidas em selects, checkbox e radio
  #     - collection: para passar objetos de uma classe como opções válidas de um select, checkbox ou radio
  #     - populate_route: rota para popular um select com collections usando ajax
  #     - populate_by: determina um outro campo que será passado como parametro no populate_route
  #     - multiple: para permitir multiplas seleções em select
  #     - label: para determinar se deve ou não exibir o label além do campo (default: true)
  #     - value: em select de collections determina qual valor será armazenado como id ou name
  #     - show: em select de collections determina qual valor será usado na tela de show como id ou name
  #     - tags: select com opções que podem ser cadastradas para serem utilizadas posteriormanete
  #     - scope: usado para filtrar os objetos de uma determinada collection em um select
  #     - style: pode ser usado para estilizar o select como um select padrão sem buscas
  #     - default: valor padrão do campo caso não seja preenchido pelo usuário
  #     - size: determina o tamanho do campo que pode ser:
  #       - min: 1 coluna
  #       - tiny: 2 colunas
  #       - xsmall: 3 colunas
  #       - small: 4 colunas
  #       - xmedium: 5 colunas
  #       - medium: 6 colunas
  #       - large: 8 colunas
  #       - xlarge: 9 colunas
  #       - huge: 10 colunas
  #       - full: 12 colunas
  #     - media: para destacar o campo dos demais dentro de um mesmo fieldset, pode ser left ou right
  #     - media_size: para o tamanho do espaço reservado em destaque para o campo
  #     - rows: para determinar o número de linhas de um textarea
  #     - depends_on: através de uma expressão relacionada a outros campos, o campo é ou não exibido
  #     - if: condicional para campo ser incluido no formulário
  #     - validate: determina se o campo deve passar por uma validação ou não antes de salvar (default: true)
  #     - allow_blank: determina se o campo pode ser salvo em branco
  #     - min: determina um valor mínimo para o campo
  #     - max: determinar um valor máximo para o campo
  #   -----------------------------------------------------------------------------------------------------
  #   field :name, presence: true
  #   field :expired?
  #   field :category, inclusion: %w(option1 option2 option3)
  #
  #   Nested Fields
  #   Você pode incorporar campos de outro modelo para cadastros e edições de campos aninhados
  #   Para isso você deve utilizar a opção "embed" que recebe o nome da associação e opções como:
  #     - add: para permitir adicionar mais objetos
  #     - add_class: class do link adicionar ao formulário
  #     - add_size: tamanho do link adicionar
  #     - remove: para permitir remover objetos do formulário
  #     - remove_class: class do link remover
  #     - remove_size: tamanho do link remover
  #     - show: determinar deve exibir os fieldsets do modelo ou a lista (default: fieldsets)
  #   ------------------------------------------------------------------------------------------
  #   embed :parent
  #   embed :children, add: true, remove: true, add_size: :large, remove_class: "danger"
  #
  # end
  
  # Fieldsets aninhados
  # Você também pode colocar fieldsets dentro de outros fieldsets
  # fieldset :parent do
  #   fieldset :children do
  #   end
  # end
  
  # Multiplos fieldsets semelhantes
  # Você pode gerar vários fieldsets que possuem os mesmos campos de uma vez usando array no lugar do nome
  # Dessa forma os campos do fieldset passam a ter um prefixo no nome que é exatamente o nome do fieldset
  # Por exemplo, fieldsetname_fieldname. Veja como fazer isso no exemplo abaixo
  # fieldset %w(fieldset1 fieldset2 fieldset3) do
  #   field :name
  # end
  
  # Filters
  # Você pode definir opções de campos de busca e filtros para objetos deste modelo
  # Algumas opções podem ser passadas nos filros:
  #   - submit_on_change: se setado para true, irá filtar os objetos a cada vez que um campo for mudado
  # -----------------------------------------------------------------------------------------------------
  # filters submit_on_change: true do
  #   Os campos inseridos no formulário de filtro são os mesmos do fieldset, com as mesmas opções
  #   Porém, no lugar de usar o método "field" para usar, no filtro você deve usar "add"
  #   ___________________________________________________________________________________________
  #   add :search, type: :search, keywords: %w(name corporate_name), size: :xsmall
  #   add :categories, type: :select, collection: "RestaurantCategory", multiple: true, value: :name, size: :xsmall
  #   add :average_price, type: :select, inclusion: %w(to30 31to40 41to60 61to80 80to), size: :tiny
  #   add :scope, type: :checkbox, inclusion: %w(enabled disabled opened), inline: true, size: :small
  # end
  
  # Lists
  # Você pode adicionar configuração de visualização em lista para o modelo nas telas de index
  # Uma lista pode receber algumas opções de personalização e tipos demonstrados abaixo.
  # Tipos:
  #   - table: Tabela padrão
  #   - gallery: Galeria de fotos
  #   - tree: Árvore de hierarquia
  #   - cards: Cartões de informação
  #   - comments: Comentários
  #   - timeline: Linha de tempo
  #   - postits: Post-Its
  #   - tasks: Lista de Tasks
  #   - wall: Mural
  #   - canvas: Canvas
  #   - calendar: Calendário
  # Opções de personalização possível:
  #   - type: que determina o tipo da lista
  #   - actions: pode ser "inline" ou "dropdown"
  #   - grid_size: usado em galerias e outras opções para determinar o número de colunas de cada elemento
  #   - paginate: determinar se deve ter paginação
  #   - paginate_per: define o numero de objetos por página
  #   - group_by: agrupar itens da lista por um determinando campo ou associação
  #   - group_sortable: ordenação do grupo por drag-and-drop
  #   - sortable: ordenação drag and drop dos itens
  #   - class: class da lista para estilização
  #   - item_class: class de cada item para estilização
  #   - panel: define se lista deve ser exibida dentro de um painel (semelhante a fieldsets)
  #   - thead: no caso de tabela define se deve ou não exibir o cabeçalho de cada coluna
  # -----------------------------------------------------------------------------------------------------
  # list type: :gallery, grid_size: :small, sortable: true do
  #
  #   Componentes da lista
  #   Adiciona dentro da lista campos ou metodos que serão renderizados.
  #   Algumas opções podem ser passadas dependendo do tipo de lista, como:
  #     - size: para determinar o tamanho do component
  #     - in: para inserir o component dentro de um elemento html
  #     - content_for: para inserir um elemento dentro de uma parte especifica do layout da lista
  #     - class: adiciona uma class para estilização do componente
  #   --------------------------------------------------------------------------------------------
  #   add :brand, content_for: :thumbnail
  #   add :name, content_for: :title
  #   add :categories, content_for: :description
  # end
  
  
  # Chart ou Table
  # Caso o modelo seja um relatório, você tem as duas opções: graficos e tabelas
  # Adiciona um gráfico ou tabela de dados computados ao modelo, recebe um nome e opções em report
  # A única diferença é o metodo que para grafico é chart e para tabela é table
  # As opções disponíveis são:
  #   - type: Tipo do grafico, que pode ser bar, line, pie, etc
  #   - colleciton: Class que será usada para gerar os dados do relatório
  #   - project: Usado pra agrupar calculos em um campo unico
  #   - value: Calculo final para gerar resultado
  #   - group_by: Forma de agrupamento onde "key" é o campo onde pega o tipo de agrupamento e "value" é o que será usado.
  # ---------------------------------------------------------------------------------------------------------------------
  # chart :average, report: {
  #   type: "bar",
  #   collection: "Order",
  #   project: {total: {"$multiply" => ["$total_value.cents", 0.01]}},
  #   value: {"$avg" => "$total"},
  #   group_by: {key: "group_by", value: "$created_at"}
  # }

  
  # Opções do Active Model
  # Em alguns casos você necessitará utilizar recuros do Active Model, além dos recursos do Nerdify
  # Alguns desses recursos estão listados abaixo:
  # - Scopes: para definir filtros padrão para o objeto
  # - Validações: para validar campos além do que o nerdify consegue
  # - Callbacks: para executar ações antes ou depois de validações, de salvar etc
  # - Fields: para inserir campos importantes para a logica do modelo fora da visão do usuário e de fieldsets
end