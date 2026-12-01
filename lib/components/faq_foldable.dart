
import 'package:flutter/material.dart';
import 'package:hms_portfolio/components/constants.dart';
import 'package:hms_portfolio/components/text.dart';
import 'package:hms_portfolio/models/models.dart';



class FaqFoldTile extends StatefulWidget {
  final Faq faq;
  final bool isOpen;                    // controlled from outside (optional)
  final ValueChanged<bool>? onChanged;  // called when the user taps

  const FaqFoldTile({
    super.key,
    required this.faq,
    this.isOpen = false,
    this.onChanged,
  });

  @override
  State<FaqFoldTile> createState() => _FaqFoldTileState();
}

class _FaqFoldTileState extends State<FaqFoldTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _expand;
  late bool _isOpen;

  @override
  void initState() {
    super.initState();
    _isOpen = widget.isOpen;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      value: _isOpen ? 1 : 0,
    );
    _expand = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  // Lets a parent (e.g. FaqAccordion) open/close this tile.
  @override
  void didUpdateWidget(FaqFoldTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOpen != oldWidget.isOpen) _setOpen(widget.isOpen);
  }

  void _setOpen(bool open) {
    setState(() => _isOpen = open);
    open ? _controller.forward() : _controller.reverse();
  }

  void _toggle() {
    if (widget.onChanged != null) {
      widget.onChanged!(!_isOpen); // parent decides
    } else {
      _setOpen(!_isOpen);          // standalone mode
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {


    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Constants.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 0, color: Colors.transparent),
        boxShadow: [
          if (_isOpen)
            BoxShadow(
              color: Colors.blue.shade900.withOpacity(0.12),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: _toggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---- Question (always visible)
                Row(
                  children: [

                    Expanded(
                      child: CustomText(
                        widget.faq.question,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(width: 12),

                    RotationTransition(
                      turns: Tween(begin: 0.0, end: 0.5).animate(_expand),
                      child: Icon(Icons.keyboard_arrow_down,
                          color: _isOpen ? Colors.amber : Colors.blue.shade900),
                    ),
                  ],
                ),

                // ---- Answer (revealed when unfolded)
                SizeTransition(
                  sizeFactor: _expand,
                  axisAlignment: -1, // grow downwards from the top
                  child: FadeTransition(
                    opacity: _expand,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: CustomText(
                        widget.faq.answer,
                        height: 1.5, 
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class FaqAccordion extends StatefulWidget {
  
  final List<Faq> faqs;
  final bool allowMultiple;

  const FaqAccordion({
    super.key,
    required this.faqs,
    this.allowMultiple = false,
  });

  @override
  State<FaqAccordion> createState() => _FaqAccordionState();
}

class _FaqAccordionState extends State<FaqAccordion> {
  final Set<int> _open = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < widget.faqs.length; i++)
          FaqFoldTile(
            faq: widget.faqs[i],
            isOpen: _open.contains(i),
            onChanged: (open) => setState(() {
              if (!widget.allowMultiple) _open.clear();
              if (open) _open.add(i); else _open.remove(i);
            }),
          ),
      ],
    );
  }
}