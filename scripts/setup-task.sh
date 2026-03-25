#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSTATION_DIR="$(dirname "$SCRIPT_DIR")"

# config/profile.yaml에서 설정 읽기 (yq 또는 grep 기반)
PROFILE="$WORKSTATION_DIR/config/profile.yaml"

if [ ! -f "$PROFILE" ]; then
    echo "Error: config/profile.yaml이 없습니다."
    echo "먼저 /project:init 으로 온보딩을 진행하세요."
    exit 1
fi

# 간단한 yaml 파싱 (yq가 있으면 사용, 없으면 grep)
if command -v yq &> /dev/null; then
    WORKSPACE_ROOT=$(yq '.workspace.workspace_root' "$PROFILE" | envsubst)
    GIT_ORG=$(yq '.company.git_org' "$PROFILE")
else
    WORKSPACE_ROOT=$(grep 'workspace_root:' "$PROFILE" | awk '{print $2}' | tr -d '"' | envsubst)
    GIT_ORG=$(grep 'git_org:' "$PROFILE" | awk '{print $2}' | tr -d '"')
fi

# ~ 확장
WORKSPACE_ROOT="${WORKSPACE_ROOT/#\~/$HOME}"

usage() {
    echo "Usage: $0 <task-id> <repo1> [repo2] [repo3] ..."
    echo ""
    echo "업무별 격리 환경을 생성하고 관련 repo를 클론합니다."
    echo ""
    echo "설정 (config/profile.yaml):"
    echo "  workspace_root: $WORKSPACE_ROOT"
    echo "  git_org: $GIT_ORG"
    echo ""
    echo "Example:"
    echo "  $0 TASK-001 my-service my-frontend"
    exit 1
}

if [ -z "$1" ] || [ -z "$2" ]; then
    usage
fi

TASK_ID="$1"
shift
REPOS=("$@")
TASK_DIR="$WORKSPACE_ROOT/$TASK_ID"

if [ -d "$TASK_DIR" ]; then
    echo "[$TASK_ID] 이미 존재합니다: $TASK_DIR"
    echo "기존 디렉토리에 추가 repo를 클론합니다."
else
    echo "[$TASK_ID] workspace 생성: $TASK_DIR"
    mkdir -p "$TASK_DIR"
fi

echo ""

for REPO_NAME in "${REPOS[@]}"; do
    REPO_PATH="$TASK_DIR/$REPO_NAME"

    if [ -d "$REPO_PATH" ]; then
        echo "[$REPO_NAME] 이미 클론됨. fetch 중..."
        cd "$REPO_PATH" || continue
        git fetch origin --quiet
        echo "  현재 브랜치: $(git branch --show-current)"
    else
        echo "[$REPO_NAME] 클론 중..."
        git clone "git@$GIT_ORG/$REPO_NAME.git" "$REPO_PATH" 2>/dev/null || \
        git clone "https://$GIT_ORG/$REPO_NAME.git" "$REPO_PATH"

        if [ $? -ne 0 ]; then
            echo "  클론 실패. repo 이름과 권한을 확인하세요."
            continue
        fi
        echo "  클론 완료: $REPO_PATH"
    fi
    echo ""
done

# workspace/{task-id}/repos/ 심볼릭 링크
DOCS_DIR="$WORKSTATION_DIR/workspace/$TASK_ID"
REPOS_LINK_DIR="$DOCS_DIR/repos"

if [ -d "$DOCS_DIR" ]; then
    mkdir -p "$REPOS_LINK_DIR"
    for REPO_NAME in "${REPOS[@]}"; do
        LINK_PATH="$REPOS_LINK_DIR/$REPO_NAME"
        TARGET_PATH="$TASK_DIR/$REPO_NAME"
        if [ -d "$TARGET_PATH" ] && [ ! -e "$LINK_PATH" ]; then
            ln -s "$TARGET_PATH" "$LINK_PATH"
            echo "심링크: $REPO_NAME → $TARGET_PATH"
        fi
    done
    echo ""
fi

echo "================================"
echo "Task workspace 준비 완료: $TASK_DIR"
echo "다음 단계: 각 repo에서 작업 브랜치를 생성하세요."
