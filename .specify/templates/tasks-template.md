---

description: "Task list template for feature implementation"
---

# Tasks: [FEATURE NAME]

**Input**: Design documents from `/specs/[###-feature-name]/`
**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/

**Tests**: 示例任务包含测试项，是否纳入由规范决定；若宪章或规范要求，必须创建并先行执行 `flutter test`。

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Path Conventions

- Flutter 主工程代码位于 `lib/`，按“核心能力 → 业务领域 → UI”划分：`core/`、`data/`、`features/`、`pages/` 等。
- 通用资源位于 `assets/images/`、`assets/fonts/`，更新后需同步 `pubspec.yaml` 并生成 `lib/gen/assets.gen.dart`。
- 测试结构镜像 `lib/`：如 `test/data/...`、`test/pages/...`。
- 所有示例路径请替换为真实 Flutter 文件路径（`.dart`），并在任务中给出完整相对路径。

<!-- 
  ============================================================================
  IMPORTANT: The tasks below are SAMPLE TASKS for illustration purposes only.
  
  The /speckit.tasks command MUST replace these with actual tasks based on:
  - User stories from spec.md (with their priorities P1, P2, P3...)
  - Feature requirements from plan.md
  - Entities from data-model.md
  - Endpoints from contracts/
  
  Tasks MUST be organized by user story so each story can be:
  - Implemented independently
  - Tested independently
  - Delivered as an MVP increment
  
  DO NOT keep these sample tasks in the generated tasks.md file.
  ============================================================================
-->

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [ ] T001 按计划创建 `lib/` 子目录与占位文件
- [ ] T002 更新 `pubspec.yaml` 并运行 `flutter pub get`
- [ ] T003 [P] 配置 `analysis_options.yaml`、`dart format`、`flutter analyze`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

Examples of foundational tasks (adjust based on your project):

- [ ] T004 定义 `lib/data/models/` 所需模型并补充 `translation_keys.dart` 占位键
- [ ] T005 [P] 在 `lib/core/http/request/` 中追加接口定义并复用 `HttpClient`
- [ ] T006 [P] 更新 `lib/data/repository/` 聚合逻辑，复用本地缓存或 Drift DAO
- [ ] T007 在 `bindings/initial_binding.dart` 注册或调整全局服务初始化
- [ ] T008 规划 UI 结构与 `AppRoute` 路由映射，确保导航参数类型安全
- [ ] T009 配置 `appLogger` 使用场景与必要的调试开关

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - [Title] (Priority: P1) 🎯 MVP

**Goal**: [Brief description of what this story delivers]

**Independent Test**: [How to verify this story works on its own]

### Tests for User Story 1 (若规范要求) ⚠️

> **NOTE: 先编写 `flutter test` 用例并观察失败，再进入实现**

- [ ] T010 [P] [US1] 在 `test/data/...` 编写仓储单测覆盖接口成功/失败分支
- [ ] T011 [P] [US1] 在 `test/pages/...` 编写页面交互测试验证状态流

### Implementation for User Story 1

- [ ] T012 [P] [US1] 在 `lib/data/models/[entity1]_model.dart` 定义模型并编写 `fromJson`
- [ ] T013 [P] [US1] 在 `lib/data/repository/[feature]_repository.dart` 聚合远端与本地数据
- [ ] T014 [US1] 在 `lib/pages/[feature]/[feature]_logic.dart` 编写业务逻辑与细粒度 `Rx`
- [ ] T015 [US1] 在 `lib/pages/[feature]/[feature]_view.dart` 构建 UI 并使用 ScreenUtil 与翻译键
- [ ] T016 [US1] 在 `lib/pages/[feature]/widgets/` 拆分复用组件并复用 `AppColor`
- [ ] T017 [US1] 使用 `appLogger` 记录关键流程与错误

**Checkpoint**: At this point, User Story 1 should be fully functional and testable independently

---

## Phase 4: User Story 2 - [Title] (Priority: P2)

**Goal**: [Brief description of what this story delivers]

**Independent Test**: [How to verify this story works on its own]

### Tests for User Story 2 (若规范要求) ⚠️

- [ ] T018 [P] [US2] 在 `test/core/http/...` 编写接口错误处理测试
- [ ] T019 [P] [US2] 在 `test/features/...` 编写跨模块协调测试

### Implementation for User Story 2

- [ ] T020 [P] [US2] 在 `lib/features/[module]/state.dart` 定义可复用状态
- [ ] T021 [US2] 在 `lib/features/[module]/coordinator.dart` 编排跨页面逻辑
- [ ] T022 [US2] 在 `lib/pages/...` 集成 User Story 1 产出并新增路由参数校验
- [ ] T023 [US2] 更新 `test/pages/...` 确保并行故事互不干扰

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently

---

## Phase 5: User Story 3 - [Title] (Priority: P3)

**Goal**: [Brief description of what this story delivers]

**Independent Test**: [How to verify this story works on its own]

### Tests for User Story 3 (若规范要求) ⚠️

- [ ] T024 [P] [US3] 在 `test/data/...` 验证本地缓存迁移逻辑
- [ ] T025 [P] [US3] 在 `test/pages/...` 覆盖极端交互路径

### Implementation for User Story 3

- [ ] T026 [P] [US3] 在 `lib/services/[service].dart` 扩展全局服务能力
- [ ] T027 [US3] 在 `lib/socket_connection/...` 新增监听并通过 `EventBusService` 分发
- [ ] T028 [US3] 在 `lib/pages/...` 更新 UI 并确保多语言覆盖

**Checkpoint**: All user stories should now be independently functional

---

[Add more user story phases as needed, following the same pattern]

---

## Phase N: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories

- [ ] TXXX [P] 更新文档（如 `speck-kit.md`、README 或 feature 快速上手）
- [ ] TXXX 清理/重构，确保目录与命名符合宪章
- [ ] TXXX 性能优化与资源释放检查（含 `dispose`/`onClose`）
- [ ] TXXX [P] 在 `test/` 下补齐额外用例或覆盖率需求
- [ ] TXXX 安全加固与权限配置复核
- [ ] TXXX 按 `quickstart.md` 验证启动流程

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3+)**: All depend on Foundational phase completion
  - User stories can then proceed in parallel (if staffed)
  - Or sequentially in priority order (P1 → P2 → P3)
- **Polish (Final Phase)**: Depends on all desired user stories being complete

### User Story Dependencies

- **User Story 1 (P1)**: Can start after Foundational (Phase 2) - No dependencies on other stories
- **User Story 2 (P2)**: Can start after Foundational (Phase 2) - May integrate with US1 but should be independently testable
- **User Story 3 (P3)**: Can start after Foundational (Phase 2) - May integrate with US1/US2 but should be independently testable

### Within Each User Story

- Tests (if included) MUST be written and FAIL before implementation
- Models before services
- Services before endpoints
- Core implementation before integration
- Story complete before moving to next priority

### Parallel Opportunities

- All Setup tasks marked [P] can run in parallel
- All Foundational tasks marked [P] can run in parallel (within Phase 2)
- Once Foundational phase completes, all user stories can start in parallel (if team capacity allows)
- All tests for a user story marked [P] can run in parallel
- Models within a story marked [P] can run in parallel
- Different user stories can be worked on in parallel by different team members

---

## Parallel Example: User Story 1

```bash
# Launch all tests for User Story 1 together (if tests requested):
Task: "Contract test for [endpoint] in tests/contract/test_[name].py"
Task: "Integration test for [user journey] in tests/integration/test_[name].py"

# Launch all models for User Story 1 together:
Task: "Create [Entity1] model in src/models/[entity1].py"
Task: "Create [Entity2] model in src/models/[entity2].py"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup
2. Complete Phase 2: Foundational (CRITICAL - blocks all stories)
3. Complete Phase 3: User Story 1
4. **STOP and VALIDATE**: Test User Story 1 independently
5. Deploy/demo if ready

### Incremental Delivery

1. Complete Setup + Foundational → Foundation ready
2. Add User Story 1 → Test independently → Deploy/Demo (MVP!)
3. Add User Story 2 → Test independently → Deploy/Demo
4. Add User Story 3 → Test independently → Deploy/Demo
5. Each story adds value without breaking previous stories

### Parallel Team Strategy

With multiple developers:

1. Team completes Setup + Foundational together
2. Once Foundational is done:
   - Developer A: User Story 1
   - Developer B: User Story 2
   - Developer C: User Story 3
3. Stories complete and integrate independently

---

## Notes

- [P] tasks = different files, no dependencies
- [Story] label maps task to specific user story for traceability
- Each user story should be independently completable and testable
- Verify tests fail before implementing
- Commit after each task or logical group
- Stop at any checkpoint to validate story independently
- Avoid: vague tasks, same file conflicts, cross-story dependencies that break independence
