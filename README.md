# Dashboard Responsivo em Flutter 📊

**Faculdade Senac Joinville** **Curso:** Análise e Desenvolvimento de Sistemas - 5ª Fase (2026/1)  
**Disciplina:** Desenvolvimento para Dispositivos Móveis  
**Aluno:** Lincoln Novais Mezzalira

## 📋 Sobre o Projeto
Atividade Prática da Aula 6 focada em construir um layout que se adapta automaticamente a diferentes tamanhos de tela (Mobile, Tablet e Desktop). O aplicativo simula um dashboard financeiro (FinSecure) exibindo 4 cards de métricas.

## ✨ Conceitos Aplicados
* **MediaQuery:** Captura das dimensões da tela em tempo de execução para aplicar lógica de breakpoints.
* **Layouts Flexíveis:** Utilização de `Expanded`, `Row`, `Wrap` e `Column` dependendo da largura disponível.
* **Stack & Positioned (BÔNUS):** Sobreposição de camadas dentro do componente `DashboardCard` para aplicar um ícone de fundo com opacidade simulando uma marca d'água.

## 🖼️ Screenshots

| Mobile (< 600px) |
![Mobile](./assets/mobile.png)
![Mobile](./assets/mobile2.png)

| Tablet (600px - 900px) |
![Tablet](./assets/tablet.png)
![Tablet](./assets/tablet2.png)

| Desktop (> 900px) |
![Desktop](./assets/desktop.png)
![Desktop](./assets/desktop2.png)

## 🚀 Como Executar o Projeto
1. Clone este repositório:
```bash
git clone https://github.com/function404/dashboardresponsivodart.git
```
2. Abra a pasta do projeto no VS Code ou Android Studio.
3. Instale as dependências:
```bash
flutter pub get
```
4. Execute o aplicativo:
```bash
flutter run
```