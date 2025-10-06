# Flutter Test Task — Prompt Generator

A small Flutter app built as a test assignment.  
It demonstrates basic state management with **flutter_bloc**, navigation using **go_router**, and a simple mock API simulation.

---

## 🧠 Features
- 2 screens: **Prompt → Result**
- State management via **flutter_bloc**
- Navigation via **go_router**
- Mock API simulates:
    - 2–3 sec delay
    - ~50% chance of error
- Buttons:
    - “Generate”
    - “Try another”
    - “Retry”
    - “New prompt”
- Clean Material 3 UI with animations

---

## 🏗️ Project Structure
lib/
├─ main.dart
| core/routes/
| |     └─ app_router.dart
├─ features/
│ └─ generation/
│ ├─ data/
│ │     └─ mock_api.dart
│ ├─ logic/
│ │     ├─ generation_bloc.dart
│ │     ├─ generation_event.dart
│ │     └─ generation_state.dart
│ ├─ presentation/
| | └─ pages/
│ |     ├─ prompt_screen.dart
│ |     └─ result_screen.dart
| ├─ widgets/

---

## 🎥 Demo Preview

<p align="center">
  <video src="https://github.com/user-attachments/assets/ebc86948-7b7d-4930-935c-552e9a847532" width="400" controls>
  </video>
</p>





