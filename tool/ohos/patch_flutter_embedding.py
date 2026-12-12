#!/usr/bin/env python3
"""Patch Flutter OHOS embedding sources for HarmonyOS SDK API 24.

Flutter OHOS 3.50 ships an embedding HAR that references AutoFill types added in
API 26 and CompetitionStrategy added in API 24. The CI SDK is API 24, so the
ArkTS compiler cannot resolve those declarations even though the AutoFill code
is runtime-guarded by deviceInfo.sdkApiVersion.

This patch is intentionally small and idempotent:
- uses local structural types for unavailable AutoFill declarations;
- keeps real runtime calls through ESObject so API 26 devices keep AutoFill;
- passes the numeric DEFAULT CompetitionStrategy value used by API 24.
"""

from pathlib import Path
import sys

MARKER = 'EVERY_TODO_OHOS_COMPAT'
SHIMS = '''
// EVERY_TODO_OHOS_COMPAT: API 24 compiler shims for API 26 AutoFill types.
interface CompatFillFailureResult {
  errCode: number;
}

interface CompatFillRequest {
  type: number;
  viewData: AutoFillManagerViewData;
  customData: AutoFillCustomData;
  isPopup: boolean;
  triggerType: number;
}

interface CompatAutoFillCallback {
  onSuccess: (viewData: AutoFillManagerViewData) => void;
  onFailure: (result: CompatFillFailureResult) => void;
}

interface CompatSaveRequest {
  viewData: AutoFillManagerViewData;
}

interface CompatAutoSaveCallback {
  onFailure: () => void;
}
'''


def patch_autofill(path: Path) -> bool:
    text = path.read_text(encoding='utf-8')
    if MARKER in text:
        return False
    anchor = 'export class OhosAutoFillHelper {'
    if anchor not in text:
        raise SystemExit(f'missing anchor in {path}')
    replacements = {
        'autoFillManager.AutoFillType': 'number',
        'autoFillManager.AutoFillTriggerType': 'number',
        'autoFillManager.FillFailureResult': 'CompatFillFailureResult',
        'autoFillManager.FillRequest': 'CompatFillRequest',
        'autoFillManager.AutoFillCallback': 'CompatAutoFillCallback',
        'autoFillManager.SaveRequest': 'CompatSaveRequest',
        'autoFillManager.AutoSaveCallback': 'CompatAutoSaveCallback',
        'autoFillManager.ViewData': 'AutoFillManagerViewData',
        'autoFillManager.requestAutoFill(': '(autoFillManager as ESObject).requestAutoFill(',
        'autoFillManager.requestAutoSave(': '(autoFillManager as ESObject).requestAutoSave(',
    }
    for old, new in replacements.items():
        text = text.replace(old, new)
    text = text.replace(anchor, SHIMS + '\n' + anchor, 1)
    with path.open('w', encoding='utf-8', newline='\n') as file:
        file.write(text)
    return True


def patch_competition_strategy(path: Path) -> bool:
    text = path.read_text(encoding='utf-8')
    if MARKER in text:
        return False
    if 'CompetitionStrategy.DEFAULT' not in text:
        raise SystemExit(f'missing CompetitionStrategy use in {path}')
    text = text.replace('CompetitionStrategy.DEFAULT', '(0 as ESObject)')
    text = '// EVERY_TODO_OHOS_COMPAT: API 24 numeric default strategy.\n' + text
    with path.open('w', encoding='utf-8', newline='\n') as file:
        file.write(text)
    return True


def main() -> int:
    project = Path(sys.argv[1] if len(sys.argv) > 1 else '.').resolve()
    har = next(
        project.glob('ohos/oh_modules/.ohpm/*/oh_modules/@ohos/flutter_ohos'),
        None,
    )
    if har is None:
        har = next(project.glob('ohos/oh_modules/@ohos/flutter_ohos'), None)
    if har is None:
        raise SystemExit('flutter_ohos HAR not found; run flutter build hap once first')

    source = har / 'src/main/ets'
    changes = [
        patch_autofill(source / 'plugin/editing/OhosAutoFillHelper.ets'),
        patch_competition_strategy(
            source / 'embedding/ohos/EmbeddingNodeController.ets'
        ),
    ]
    print(f'Flutter OHOS HAR: {har}')
    print(f'Patched files: {sum(changes)}')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
