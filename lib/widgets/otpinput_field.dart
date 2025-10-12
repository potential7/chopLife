import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:chop_life/core/colors.dart';
import '../presentation/providers/opt_provider.dart';


class PasteIntent extends Intent {
  const PasteIntent();
}
class OtpInputField extends StatelessWidget {
  final void Function(String)? onCompleted;
  const OtpInputField({super.key, this.onCompleted});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OtpProvider>();

    return AutofillGroup(
      child: Shortcuts(
        shortcuts:  {
          // Detect Ctrl+V or Cmd+V paste
          LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.keyV): PasteIntent(),
          LogicalKeySet(LogicalKeyboardKey.meta, LogicalKeyboardKey.keyV): PasteIntent(),
        },
        child: Actions(
          actions: {
            PasteIntent: CallbackAction<PasteIntent>(
              onInvoke: (intent) async {
                final data = await Clipboard.getData('text/plain');
                if (data?.text != null) {
                  provider.onPaste(data!.text!.trim());
                  if (provider.isComplete) {
                    onCompleted?.call(provider.code.join());
                  }
                }
                return null;
              },
            ),
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(provider.length, (index) {
              return SizedBox(
                width: 49,
                height: 50,
                child: TextField(
                  controller: provider.controllers[index],
                  focusNode: provider.focusNodes[index],
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 1,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  autofillHints: const [AutofillHints.oneTimeCode],
                  decoration: InputDecoration(
                    counterText: "",
                    filled: true,
                    fillColor: const Color(0xFFF4F4F4),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: AppColor.hintText),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: AppColor.lightGreen),
                    ),
                  ),
                  onChanged: (value) {
                    provider.onChanged(value, index);
                    if (provider.isComplete) {
                      onCompleted?.call(provider.code.join());
                    }
                  },
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  onTapOutside: (_) => FocusScope.of(context).unfocus(),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
