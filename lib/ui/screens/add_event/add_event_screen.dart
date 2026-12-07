import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/category_model.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/common/widgets/custom_text_feild.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/category_item.dart';
import 'package:flutter/material.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/model/event.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddEventScreen extends StatefulWidget {
  static const String routeName = '/add-event';

  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final List<Category> categoriesList = Category.getCategories();
  int selectedIndex = 0;

  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  Event? eventToEdit;
  bool isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Event) {
        eventToEdit = args;
        titleController.text = eventToEdit!.title;
        descriptionController.text = eventToEdit!.desc;
        selectedDate = eventToEdit!.eventDate;

        int index = categoriesList.indexWhere(
              (cat) =>
          cat.nameEn.toLowerCase() == eventToEdit!.eventName.toLowerCase(),
        );
        if (index != -1) selectedIndex = index;
      }
      isInitialized = true;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    var height = context.height;
    var width = context.width;
    var currentCategory = categoriesList[selectedIndex];
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: width * 0.15,
        leading: Padding(
          padding: EdgeInsetsDirectional.only(start: width * 0.04),
          child: Center(
            child: InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).highlightColor,
                  border: Border.all(
                    color: Theme.of(context).dividerColor,
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  size: 16,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
          ),
        ),
        title: Text(
          eventToEdit != null ? l10n.editEvent : l10n.addEvent,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: height * 0.23,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Theme.of(context).dividerColor,
                    width: 1.5,
                  ),
                  image: DecorationImage(
                    image: AssetImage(
                      currentCategory.getCategoryImage(isDark),
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
              SizedBox(
                height: height * 0.055,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoriesList.length,
                  separatorBuilder: (_, __) => SizedBox(width: width * 0.02),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: CategoryItem(
                        category: categoriesList[index],
                        isSelected: selectedIndex == index,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: height * 0.02),
              Text(
                l10n.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: height * 0.01),
              CustomTextField(
                controller: titleController,
                hintText: l10n.eventTitle,
                hintStyle: Theme.of(context).textTheme.bodyLarge,
                style: Theme.of(context).textTheme.headlineMedium,
                filled: true,
                fillColor: Theme.of(context).highlightColor,
                validator: (text) {
                  if (text == null || text.trim().isEmpty) {
                    return l10n.pleaseEnterEventTitle;
                  }
                  return null;
                },
              ),
              SizedBox(height: height * 0.02),
              Text(
                l10n.description,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: height * 0.01),
              TextFormField(
                controller: descriptionController,
                maxLines: 4,
                style: Theme.of(context).textTheme.headlineMedium,
                validator: (text) {
                  if (text == null || text.trim().isEmpty) {
                    return l10n.pleaseEnterEventDescription;
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: l10n.eventDescription,
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  filled: true,
                  fillColor: Theme.of(context).highlightColor,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      width: 2,
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      width: 2,
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      width: 2,
                      color: AppColors.redColor,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      width: 2,
                      color: AppColors.redColor,
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
              Row(
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    color: Theme.of(context).primaryColor,
                  ),
                  SizedBox(width: width * 0.02),
                  Text(
                    l10n.eventDate,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _chooseDate,
                    child: Text(
                      selectedDate == null
                          ? l10n.chooseDate
                          : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.access_time_outlined,
                    color: Theme.of(context).primaryColor,
                  ),
                  SizedBox(width: width * 0.02),
                  Text(
                    l10n.eventTime,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _chooseTime,
                    child: Text(
                      selectedTime != null
                          ? selectedTime!.format(context)
                          : (eventToEdit != null
                          ? eventToEdit!.eventTime
                          : l10n.chooseTime),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.02),
              CustomElevatedButton(
                onPressed: _addEvent,
                verticalPadding: height * 0.015,
                child: Text(
                  eventToEdit != null ? l10n.updateEvent : l10n.addEvent,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _chooseDate() async {
    var pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );
    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  Future<void> _chooseTime() async {
    var pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
      });
    }
  }

  Future<void> _addEvent() async {
    final l10n = AppLocalizations.of(context)!;
    if (formKey.currentState?.validate() == true) {
      if (selectedDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.pleaseChooseEventDate)),
        );
        return;
      }
      if (selectedTime == null && eventToEdit == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.pleaseChooseEventTime)),
        );
        return;
      }

      bool isDark = Theme.of(context).brightness == Brightness.dark;
      var currentCategory = categoriesList[selectedIndex];
      String uId = FirebaseAuth.instance.currentUser?.uid ?? '';
      String finalTime = selectedTime != null
          ? selectedTime!.format(context)
          : eventToEdit!.eventTime;

      Event event = Event(
        id: eventToEdit?.id ?? '',
        title: titleController.text.trim(),
        desc: descriptionController.text.trim(),
        eventName: currentCategory.nameEn,
        image: currentCategory.getCategoryImage(isDark),
        eventDate: selectedDate!,
        eventTime: finalTime,
        isFavorite: eventToEdit?.isFavorite ?? false,
      );

      DialogUtils.showLoading(
        context: context,
        loadingMessage: l10n.loading,
      );

      try {
        if (eventToEdit != null) {
          await FirebaseUtils.updateEventInFireStore(event, uId);
        } else {
          await FirebaseUtils.addEventToFireStore(event, uId);
        }
        if (!mounted) return;
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(
          context: context,
          title: eventToEdit != null ? l10n.updateEvent : l10n.addEvent,
          message: eventToEdit != null
              ? l10n.eventUpdatedSuccessfully
              : l10n.eventAddedSuccessfully,
          posActionsName: l10n.ok,
          onPosAction: () {
            if (eventToEdit != null) {
              Navigator.popUntil(
                context,
                ModalRoute.withName(AppRoutes.homeRouteName),
              );
            } else {
              Navigator.pop(context);
            }
          },
        );
      } catch (e) {
        if (!mounted) return;
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(
          context: context,
          title: l10n.error,
          message: e.toString(),
          posActionsName: l10n.ok,
        );
      }
    }
  }
}