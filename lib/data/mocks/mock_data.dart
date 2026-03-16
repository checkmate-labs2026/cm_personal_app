import 'package:cm_personal_app/data/models/shared_list_model.dart';
import '../models/app_enums.dart';
import '../models/user_model.dart';

class MockData {
  // Usuário principal logado (Instância mutável para permitir logout/login)
  static User currentUser = allUsers[0];

  static List<User> allUsers = [
    User(
      id: 1,
      name: "Thiago Coutinho",
      email: "thiago@email.com",
      role: UserRole.admin,
    ),
    User(
      id: 2,
      name: "Alicia Almeida",
      email: "alicia.almeida2011@hotmail.com",
      role: UserRole.admin,
    ),
    User(id: 3, name: "Luna", email: "luna@email.com", role: UserRole.checker),
    User(
      id: 4,
      name: "Leticia (VarejOnline)",
      email: "leticia@varejonline.com",
      role: UserRole.admin,
    ),
    User(
      id: 5,
      name: "Iris (Diretora)",
      email: "iris@escola.com",
      role: UserRole.admin,
    ),
    User(
      id: 6,
      name: "Professora",
      email: "professora@escola.com",
      role: UserRole.moderator,
    ),
  ];

  /// --- NOVO MÉTODO: RESET SESSION ---
  /// Resolve o erro 'resetSession is not defined' e limpa o estado do app no Logout
  static void resetSession() {
    currentUser = allUsers[0]; // Retorna para o Thiago Coutinho por padrão
  }

  static List<SharedList> getMockLists() {
    final now = DateTime.now();

    return [
      // --- ESPAÇO: CASA COUTINHO (Nutrição) ---
      SharedList(
        id: 1001,
        spaceName: "🏠 Casa Coutinho",
        title: "Despensa e Suplementos",
        type: ListType.inventory,
        ownerId: 1,
        requiresApproval: false,
        members: [allUsers[0], allUsers[1]],
        items: [
          ListItem(
            id: 1,
            title: "Peito de Frango",
            quantity: 2.5,
            unit: "kg",
            status: TaskStatus.completed,
          ),
          ListItem(
            id: 2,
            title: "Ovos Brancos",
            quantity: 30,
            unit: "un",
            status: TaskStatus.completed,
          ),
          ListItem(
            id: 3,
            title: "Arroz Integral",
            quantity: 5.0,
            unit: "kg",
            status: TaskStatus.completed,
          ),
          ListItem(
            id: 4,
            title: "Whey Protein",
            quantity: 0.9,
            unit: "kg",
            status: TaskStatus.completed,
          ),
          ListItem(
            id: 5,
            title: "Creatina",
            quantity: 1,
            unit: "pote",
            status: TaskStatus.completed,
          ),
        ],
      ),

      // --- ESPAÇO: CASA COUTINHO (Tarefas) ---
      SharedList(
        id: 1002,
        spaceName: "🏠 Casa Coutinho",
        title: "Tarefas Diárias",
        type: ListType.task,
        ownerId: 2,
        requiresApproval: true,
        members: [allUsers[0], allUsers[1], allUsers[2]],
        items: [
          ListItem(
            id: 10,
            title: "Preparar café da manhã",
            assignedToId: 1,
            status: TaskStatus.completed,
          ),
          ListItem(
            id: 11,
            title: "Organizar brinquedos",
            assignedToId: 3,
            status: TaskStatus.pending,
            dueDate: now,
          ),
          ListItem(
            id: 12,
            title: "Lavar louça do almoço",
            assignedToId: 2,
            status: TaskStatus.pending,
          ),
        ],
      ),

      // --- ESPAÇO: ESCOLA DA LUNA ---
      SharedList(
        id: 2001,
        spaceName: "🏫 Escola da Luna",
        title: "Atividades e Prazos",
        type: ListType.task,
        ownerId: 5,
        requiresApproval: true,
        members: [allUsers[4], allUsers[5], allUsers[2]],
        items: [
          ListItem(
            id: 20,
            title: "Trabalho de Artes: Colagem",
            assignedToId: 3,
            dueDate: now.add(const Duration(days: 2)),
            status: TaskStatus.pending,
          ),
        ],
      ),

      SharedList(
        id: 2002,
        spaceName: "🏫 Escola da Luna",
        title: "Lista de Materiais",
        type: ListType.shopping,
        ownerId: 6,
        requiresApproval: false,
        members: [allUsers[5], allUsers[0], allUsers[1]],
        items: [
          ListItem(
            id: 21,
            title: "Cartolina Branca",
            quantity: 5,
            unit: "un",
            assignedToId: 1,
            status: TaskStatus.pending,
          ),
          ListItem(
            id: 22,
            title: "Lanche Coletivo (Frutas)",
            quantity: 1,
            unit: "pote",
            assignedToId: 2,
            status: TaskStatus.pending,
            dueDate: now,
          ),
        ],
      ),

      // --- ESPAÇO: VAREJONLINE QA ---
      SharedList(
        id: 3001,
        spaceName: "🏢 VarejOnline QA",
        title: "Sprint: Integrações",
        type: ListType.task,
        ownerId: 4,
        requiresApproval: true,
        members: [allUsers[3], allUsers[0]],
        items: [
          ListItem(
            id: 30,
            title: "Testes de Integração TPF",
            assignedToId: 1,
            status: TaskStatus.pending,
            dueDate: now,
          ),
          ListItem(
            id: 31,
            title: "Sanity Check: Homologação",
            assignedToId: 1,
            status: TaskStatus.completed,
          ),
          ListItem(
            id: 32,
            title: "Documentação de APIs",
            assignedToId: 1,
            status: TaskStatus.pending,
          ),
        ],
      ),
    ];
  }
}
