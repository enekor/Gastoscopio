import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('es'),
    Locale('en'),
  ];

  /// El título de la aplicación
  ///
  /// In es, this message translates to:
  /// **'Gastoscopio'**
  String get appTitle;

  /// Pestaña de inicio
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get home;

  /// Pestaña de movimientos
  ///
  /// In es, this message translates to:
  /// **'Movimientos'**
  String get movements;

  /// Pestaña de resumen
  ///
  /// In es, this message translates to:
  /// **'Resumen'**
  String get summary;

  /// Título del resumen mensual
  ///
  /// In es, this message translates to:
  /// **'Resumen del Mes'**
  String get monthlySummary;

  /// Etiqueta para balance
  ///
  /// In es, this message translates to:
  /// **'Balance'**
  String get balance;

  /// Mensaje de porcentaje de gastos
  ///
  /// In es, this message translates to:
  /// **'Has gastado el {percent}% de tus ingresos'**
  String youSpentPercent(int percent);

  /// Título de distribución de gastos por categoría
  ///
  /// In es, this message translates to:
  /// **'Distribución de Gastos por Categoría'**
  String get categoryDistribution;

  /// Título de gastos diarios
  ///
  /// In es, this message translates to:
  /// **'Gastos Diarios'**
  String get dailyExpenses;

  /// Botón para generar análisis
  ///
  /// In es, this message translates to:
  /// **'Generar'**
  String get generate;

  /// Mensaje cuando no hay datos para un mes específico
  ///
  /// In es, this message translates to:
  /// **'No hay datos para {month} - {year}'**
  String noDataForMonth(String month, int year);

  /// Mensaje cuando no hay datos
  ///
  /// In es, this message translates to:
  /// **'Los datos aparecerán aquí cuando agregues mínimo 5 movimientos.'**
  String get dataWillAppear;

  /// Pantalla de ajustes
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get settings;

  /// Título para nuevo gasto
  ///
  /// In es, this message translates to:
  /// **'Nuevo Gasto'**
  String get newExpense;

  /// Título para nuevo ingreso
  ///
  /// In es, this message translates to:
  /// **'Nuevo Ingreso'**
  String get newIncome;

  /// Etiqueta para gasto
  ///
  /// In es, this message translates to:
  /// **'Gasto'**
  String get expense;

  /// Etiqueta para ingreso
  ///
  /// In es, this message translates to:
  /// **'Ingreso'**
  String get income;

  /// Campo de descripción
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get description;

  /// Campo de monto
  ///
  /// In es, this message translates to:
  /// **'Monto'**
  String get amount;

  /// Campo de fecha
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get date;

  /// Botón guardar
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// Botón cancelar
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// Botón aceptar
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get accept;

  /// Botón editar
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// Botón eliminar
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// Botón añadir
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get add;

  /// Título del selector de fecha
  ///
  /// In es, this message translates to:
  /// **'Seleccionar fecha'**
  String get selectDate;

  /// Configuración de idioma
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// Opción para usar idioma del sistema
  ///
  /// In es, this message translates to:
  /// **'Idioma del sistema'**
  String get systemLanguage;

  /// Idioma español
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get spanish;

  /// Idioma inglés
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get english;

  /// Configuración de moneda
  ///
  /// In es, this message translates to:
  /// **'Moneda Preferida'**
  String get currency;

  /// Configuración del estilo de navegación
  ///
  /// In es, this message translates to:
  /// **'Estilo de Navegación'**
  String get navigationStyle;

  /// Opción de navegación transparente
  ///
  /// In es, this message translates to:
  /// **'Transparente'**
  String get transparentNavigation;

  /// Opción de navegación opaca
  ///
  /// In es, this message translates to:
  /// **'Opaca'**
  String get opaqueNavigation;

  /// Mensaje de validación para descripción
  ///
  /// In es, this message translates to:
  /// **'Por favor ingrese una descripción'**
  String get pleaseEnterDescription;

  /// Mensaje de validación para monto
  ///
  /// In es, this message translates to:
  /// **'Por favor ingrese un monto'**
  String get pleaseEnterAmount;

  /// Mensaje de validación para monto válido
  ///
  /// In es, this message translates to:
  /// **'Por favor ingrese un monto válido'**
  String get pleaseEnterValidAmount;

  /// Mensaje de confirmación de actualización de fecha
  ///
  /// In es, this message translates to:
  /// **'Fecha actualizada al día {day}'**
  String dateUpdatedToDay(int day);

  /// Mensaje de error al actualizar fecha
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar la fecha: {error}'**
  String errorUpdatingDate(String error);

  /// Mensaje de éxito al guardar movimiento
  ///
  /// In es, this message translates to:
  /// **'✅ Movimiento guardado'**
  String get movementSaved;

  /// Mensaje de éxito al actualizar movimiento
  ///
  /// In es, this message translates to:
  /// **'✅ Movimiento actualizado'**
  String get movementUpdated;

  /// Texto mostrado mientras se guarda
  ///
  /// In es, this message translates to:
  /// **'Guardando...'**
  String get saving;

  /// Opción de ordenar por fecha
  ///
  /// In es, this message translates to:
  /// **'Por fecha'**
  String get sortByDate;

  /// Opción de ordenar por monto
  ///
  /// In es, this message translates to:
  /// **'Por monto'**
  String get sortByAmount;

  /// Opción de ordenar por categoría
  ///
  /// In es, this message translates to:
  /// **'Por categoría'**
  String get sortByCategory;

  /// Sección de personalización
  ///
  /// In es, this message translates to:
  /// **'Personalización'**
  String get personalization;

  /// Subtítulo de personalización
  ///
  /// In es, this message translates to:
  /// **'Configura tu experiencia en la aplicación.'**
  String get personalizationSubtitle;

  /// Descripción de configuración de idioma
  ///
  /// In es, this message translates to:
  /// **'Selecciona el idioma de la aplicación. Al elegir \"Idioma del sistema\", la app usará el idioma configurado en Android.'**
  String get languageDescription;

  /// Descripción de configuración de moneda
  ///
  /// In es, this message translates to:
  /// **'Selecciona la moneda que se mostrará en toda la aplicación.'**
  String get currencyDescription;

  /// Título de personalización de logo
  ///
  /// In es, this message translates to:
  /// **'Personalización del Logo.'**
  String get logoPersonalization;

  /// Descripción de configuración de logo
  ///
  /// In es, this message translates to:
  /// **'Elige entre PNG estático o SVG personalizable con color.'**
  String get logoDescription;

  /// Descripción de estilo de navegación
  ///
  /// In es, this message translates to:
  /// **'Personaliza la apariencia de la barra de navegación inferior.'**
  String get navigationStyleDescription;

  /// No description provided for @backgroundImage.
  ///
  /// In es, this message translates to:
  /// **'Imagen de fondo'**
  String get backgroundImage;

  /// No description provided for @backgroundImageDescription.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una imagen para usar como fondo en las pantallas de inicio de sesión e inicio.'**
  String get backgroundImageDescription;

  /// No description provided for @selectImage.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar imagen'**
  String get selectImage;

  /// No description provided for @removeImage.
  ///
  /// In es, this message translates to:
  /// **'Eliminar imagen'**
  String get removeImage;

  /// No description provided for @imageChangedSuccessfully.
  ///
  /// In es, this message translates to:
  /// **'Imagen de fondo actualizada correctamente'**
  String get imageChangedSuccessfully;

  /// Sección de IA
  ///
  /// In es, this message translates to:
  /// **'Inteligencia Artificial'**
  String get artificialIntelligence;

  /// Sección de backup
  ///
  /// In es, this message translates to:
  /// **'Gestión de copia de seguridad'**
  String get backupManagement;

  /// Descripción de backup
  ///
  /// In es, this message translates to:
  /// **'Importa y exporta tus datos.'**
  String get backupDescription;

  /// Mensaje de éxito al cambiar idioma
  ///
  /// In es, this message translates to:
  /// **'Idioma actualizado correctamente'**
  String get languageUpdated;

  /// Mensaje de error al cambiar idioma
  ///
  /// In es, this message translates to:
  /// **'Error al cambiar idioma: {error}'**
  String errorChangingLanguage(String error);

  /// Mensaje de éxito al cambiar moneda
  ///
  /// In es, this message translates to:
  /// **'Moneda actualizada correctamente'**
  String get currencyUpdated;

  /// Mensaje de éxito al cambiar logo
  ///
  /// In es, this message translates to:
  /// **'Logo actualizado correctamente'**
  String get logoUpdated;

  /// Mensaje de éxito al cambiar color
  ///
  /// In es, this message translates to:
  /// **'Color de avatar actualizado correctamente'**
  String get avatarColorUpdated;

  /// Mensaje de navegación transparente
  ///
  /// In es, this message translates to:
  /// **'Navegación inferior transparente aplicada'**
  String get transparentBottomNav;

  /// Mensaje de navegación opaca
  ///
  /// In es, this message translates to:
  /// **'Navegación inferior opaca aplicada'**
  String get opaqueBottomNav;

  /// Etiqueta para PNG estático
  ///
  /// In es, this message translates to:
  /// **'Estático'**
  String get staticLabel;

  /// Etiqueta para SVG personalizable
  ///
  /// In es, this message translates to:
  /// **'Personalizable'**
  String get customizableLabel;

  /// Etiqueta para color de SVG
  ///
  /// In es, this message translates to:
  /// **'Color del Logo SVG.'**
  String get svgColorLabel;

  /// Título del selector de color
  ///
  /// In es, this message translates to:
  /// **'Selecciona un Color'**
  String get selectColor;

  /// Botón aplicar
  ///
  /// In es, this message translates to:
  /// **'Aplicar'**
  String get apply;

  /// Descripción de fondo sólido
  ///
  /// In es, this message translates to:
  /// **'Fondo sólido'**
  String get solidBackground;

  /// Descripción de efecto cristal
  ///
  /// In es, this message translates to:
  /// **'Efecto cristal'**
  String get glassEffect;

  /// Texto de carga
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get loading;

  /// Título para gestionar movimientos recurrentes
  ///
  /// In es, this message translates to:
  /// **'Recurrentes'**
  String get manageRecurringMovements;

  /// Mensaje cuando no hay movimientos
  ///
  /// In es, this message translates to:
  /// **'No hay movimientos para mostrar.'**
  String get noMovementsToShow;

  /// Etiqueta para total
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get total;

  /// Etiqueta para ingresos
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get incomes;

  /// Etiqueta para gastos
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get expenses;

  /// Título del balance del mes
  ///
  /// In es, this message translates to:
  /// **'Balance del mes'**
  String get monthBalance;

  /// Título de gastos por categoría
  ///
  /// In es, this message translates to:
  /// **'Gastos por Categoría'**
  String get expensesByCategory;

  /// Error al generar etiquetas automáticamente
  ///
  /// In es, this message translates to:
  /// **'No se pudieron generar etiquetas para los movimientos. Intente de nuevo más tarde o revise la API key proporcionada en ajustes.'**
  String get noTagsGenerated;

  /// Tooltip para ordenar
  ///
  /// In es, this message translates to:
  /// **'Ordenar por'**
  String get sortBy;

  /// Ordenar por fecha
  ///
  /// In es, this message translates to:
  /// **'Por fecha'**
  String get byDate;

  /// Ordenar alfabéticamente
  ///
  /// In es, this message translates to:
  /// **'Alfabético'**
  String get alphabetical;

  /// Ordenar por valor
  ///
  /// In es, this message translates to:
  /// **'Por valor'**
  String get byValue;

  /// Limpiar ordenamiento
  ///
  /// In es, this message translates to:
  /// **'Limpiar orden'**
  String get clearSort;

  /// Tooltip para generar etiquetas
  ///
  /// In es, this message translates to:
  /// **'Generar etiquetas automáticamente'**
  String get generateTagsAutomatically;

  /// Texto para movimientos filtrados
  ///
  /// In es, this message translates to:
  /// **'Mis movimientos'**
  String get filteredMovements;

  /// Texto para total de movimientos
  ///
  /// In es, this message translates to:
  /// **'Total de movimientos:'**
  String get totalMovements;

  /// Mensaje cuando no hay gastos
  ///
  /// In es, this message translates to:
  /// **'No hay gastos.'**
  String get noExpenses;

  /// Mensaje cuando no hay ingresos
  ///
  /// In es, this message translates to:
  /// **'No hay ingresos.'**
  String get noIncomes;

  /// Validación de monto mayor que cero
  ///
  /// In es, this message translates to:
  /// **'Por favor, introduce un monto válido mayor que 0'**
  String get pleaseEnterValidAmountGreaterThanZero;

  /// Error al generar categoría
  ///
  /// In es, this message translates to:
  /// **'No se pudo generar la categoría, se guardará con categoría vacía. Puedes asignarla manualmente más tarde.'**
  String get categoryNotGenerated;

  /// Error general al generar categoría
  ///
  /// In es, this message translates to:
  /// **'Error al generar categoría. Se guardará sin categoría.'**
  String get errorGeneratingCategory;

  /// Movimiento actualizado exitosamente
  ///
  /// In es, this message translates to:
  /// **'Movimiento actualizado con éxito'**
  String get movementUpdatedSuccessfully;

  /// Movimiento guardado exitosamente
  ///
  /// In es, this message translates to:
  /// **'Movimiento guardado con éxito'**
  String get movementSavedSuccessfully;

  /// Error desconocido
  ///
  /// In es, this message translates to:
  /// **'Error desconocido'**
  String get unknownError;

  /// Error general
  ///
  /// In es, this message translates to:
  /// **'Error general'**
  String get generalError;

  /// Error de base de datos
  ///
  /// In es, this message translates to:
  /// **'Error de base de datos'**
  String get databaseError;

  /// Mensaje de error de base de datos
  ///
  /// In es, this message translates to:
  /// **'No se pudo acceder a la base de datos. Verifica que tengas espacio suficiente en el dispositivo.'**
  String get databaseErrorMessage;

  /// Error de formato
  ///
  /// In es, this message translates to:
  /// **'Error de formato'**
  String get formatError;

  /// Mensaje de error de formato
  ///
  /// In es, this message translates to:
  /// **'El formato del monto no es válido. Usa números con punto o coma como decimal.'**
  String get formatErrorMessage;

  /// Error de conexión
  ///
  /// In es, this message translates to:
  /// **'Error de conexión'**
  String get connectionError;

  /// Mensaje de error de conexión
  ///
  /// In es, this message translates to:
  /// **'Sin conexión a internet. El movimiento se guardará sin categoría automática.'**
  String get connectionErrorMessage;

  /// Error de permisos
  ///
  /// In es, this message translates to:
  /// **'Error de permisos'**
  String get permissionError;

  /// Mensaje de error de permisos
  ///
  /// In es, this message translates to:
  /// **'La aplicación no tiene permisos para guardar datos. Verifica los permisos de la app.'**
  String get permissionErrorMessage;

  /// Título de error
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get error;

  /// Error cuando no hay datos para importar
  ///
  /// In es, this message translates to:
  /// **'No hay datos para importar'**
  String get noDataToImport;

  /// Título de diálogo de importación
  ///
  /// In es, this message translates to:
  /// **'Importando datos...'**
  String get importingData;

  /// Texto de guardando movimientos
  ///
  /// In es, this message translates to:
  /// **'Guardando {count} movimientos'**
  String savingMovements(int count);

  /// Botón Ok
  ///
  /// In es, this message translates to:
  /// **'Ok'**
  String get ok;

  /// Mensaje de éxito al importar
  ///
  /// In es, this message translates to:
  /// **'Los datos se han importado correctamente'**
  String get dataImportedSuccessfully;

  /// Error al guardar datos
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error al guardar los datos'**
  String get errorSavingData;

  /// Error de inicialización de base de datos
  ///
  /// In es, this message translates to:
  /// **'Error al inicializar la base de datos. Por favor, intenta de nuevo.'**
  String get databaseInitializationError;

  /// Error de formato de datos
  ///
  /// In es, this message translates to:
  /// **'Error al guardar los datos. Verifica que el formato del archivo sea correcto.'**
  String get dataFormatError;

  /// Título de error de importación
  ///
  /// In es, this message translates to:
  /// **'Error al importar'**
  String get importError;

  /// Opción de continuar sin importar
  ///
  /// In es, this message translates to:
  /// **'Continuar sin importar'**
  String get continueWithoutImporting;

  /// Opción de intentar de nuevo
  ///
  /// In es, this message translates to:
  /// **'Intentar de nuevo'**
  String get tryAgain;

  /// Moneda Euro
  ///
  /// In es, this message translates to:
  /// **'Euro (€)'**
  String get euroSymbol;

  /// Moneda Dólar
  ///
  /// In es, this message translates to:
  /// **'Dólar Estadounidense (\$)'**
  String get dollarSymbol;

  /// Moneda Libra
  ///
  /// In es, this message translates to:
  /// **'Libra Esterlina (£)'**
  String get poundSymbol;

  /// Moneda Yen
  ///
  /// In es, this message translates to:
  /// **'Yen Japonés (¥)'**
  String get yenSymbol;

  /// Moneda Franco Suizo
  ///
  /// In es, this message translates to:
  /// **'Franco Suizo (CHF)'**
  String get swissFrancSymbol;

  /// Moneda Peso Colombiano
  ///
  /// In es, this message translates to:
  /// **'Peso Colombiano (COP)'**
  String get colombianPesoSymbol;

  /// Tipo de imagen PNG
  ///
  /// In es, this message translates to:
  /// **'PNG'**
  String get png;

  /// Tipo de imagen SVG
  ///
  /// In es, this message translates to:
  /// **'SVG'**
  String get svg;

  /// Título de movimientos fijos
  ///
  /// In es, this message translates to:
  /// **'Movimientos Fijos'**
  String get fixedMovements;

  /// Título de movimientos automáticos
  ///
  /// In es, this message translates to:
  /// **'Movimientos Automáticos'**
  String get automaticMovements;

  /// Descripción de movimientos automáticos
  ///
  /// In es, this message translates to:
  /// **'Se añaden automáticamente cada mes nuevo.'**
  String get addedAutomaticallyEachMonth;

  /// Título cuando no hay movimientos fijos
  ///
  /// In es, this message translates to:
  /// **'Sin movimientos fijos'**
  String get noFixedMovements;

  /// Descripción para crear movimientos recurrentes
  ///
  /// In es, this message translates to:
  /// **'Crea movimientos que se repitan automáticamente cada mes, como salarios, alquileres o suscripciones.'**
  String get createRecurringMovements;

  /// Botón para crear primer movimiento
  ///
  /// In es, this message translates to:
  /// **'Crear primer movimiento.'**
  String get createFirstMovement;

  /// Texto del día de cada mes
  ///
  /// In es, this message translates to:
  /// **'Día {day} de cada mes'**
  String dayOfEachMonth(int day);

  /// Mensaje de movimiento eliminado
  ///
  /// In es, this message translates to:
  /// **'Movimiento \"{description}\" eliminado.'**
  String movementDeleted(String description);

  /// Error al cargar movimientos
  ///
  /// In es, this message translates to:
  /// **'Error al cargar movimientos: {error}'**
  String errorLoadingMovements(String error);

  /// Error al crear movimiento
  ///
  /// In es, this message translates to:
  /// **'Error al crear movimiento: {error}'**
  String errorCreatingMovement(String error);

  /// Error al eliminar movimiento
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar movimiento: {error}'**
  String errorDeletingMovement(String error);

  /// Error al actualizar movimiento
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar movimiento: {error}'**
  String errorUpdatingMovement(String error);

  /// Título de nuevo movimiento fijo
  ///
  /// In es, this message translates to:
  /// **'Nuevo Movimiento Fijo'**
  String get newFixedMovement;

  /// Título de editar movimiento
  ///
  /// In es, this message translates to:
  /// **'Editar Movimiento'**
  String get editMovement;

  /// Validación de descripción requerida
  ///
  /// In es, this message translates to:
  /// **'La descripción es obligatoria'**
  String get descriptionRequired;

  /// Validación de cantidad requerida
  ///
  /// In es, this message translates to:
  /// **'La cantidad es obligatoria.'**
  String get amountRequired;

  /// Validación de número válido
  ///
  /// In es, this message translates to:
  /// **'Introduce un número válido.'**
  String get enterValidNumber;

  /// Validación de cantidad mayor que cero
  ///
  /// In es, this message translates to:
  /// **'La cantidad debe ser mayor que 0.'**
  String get amountMustBeGreaterThanZero;

  /// Etiqueta de cantidad
  ///
  /// In es, this message translates to:
  /// **'Cantidad'**
  String get quantity;

  /// Etiqueta del día del mes
  ///
  /// In es, this message translates to:
  /// **'Día del mes'**
  String get dayOfMonth;

  /// Placeholder para días del mes
  ///
  /// In es, this message translates to:
  /// **'Del 1 al 31'**
  String get from1To31;

  /// Validación de día requerido
  ///
  /// In es, this message translates to:
  /// **'El día es obligatorio'**
  String get dayRequired;

  /// Validación de día válido
  ///
  /// In es, this message translates to:
  /// **'El día debe estar entre 1 y 31.'**
  String get dayMustBeBetween1And31;

  /// Etiqueta de tipo de movimiento
  ///
  /// In es, this message translates to:
  /// **'Tipo de Movimiento'**
  String get movementType;

  /// Etiqueta para guardar en mes actual
  ///
  /// In es, this message translates to:
  /// **'Guardar gasto en mes actual: '**
  String get saveInCurrentMonth;

  /// Botón crear
  ///
  /// In es, this message translates to:
  /// **'Crear'**
  String get create;

  /// Error en los datos
  ///
  /// In es, this message translates to:
  /// **'Error en los datos: {error}'**
  String errorInData(String error);

  /// Placeholder para descripción de movimientos fijos
  ///
  /// In es, this message translates to:
  /// **'Ej: Salario, Alquiler, Netflix...'**
  String get exampleSalaryRentNetflix;

  /// Saludo de buenos días
  ///
  /// In es, this message translates to:
  /// **'Buenos días'**
  String get goodMorning;

  /// Saludo de buenas tardes
  ///
  /// In es, this message translates to:
  /// **'Buenas tardes'**
  String get goodAfternoon;

  /// Saludo de buenas noches
  ///
  /// In es, this message translates to:
  /// **'Buenas noches'**
  String get goodEvening;

  /// Mensaje de buenos días
  ///
  /// In es, this message translates to:
  /// **'Comienza el día con energía renovada.'**
  String get startDayWithEnergy;

  /// Mensaje de buenas tardes
  ///
  /// In es, this message translates to:
  /// **'Sigue construyendo tu futuro financiero.'**
  String get keepBuildingFinancialFuture;

  /// Mensaje de buenas noches
  ///
  /// In es, this message translates to:
  /// **'Momento perfecto para revisar tus finanzas.'**
  String get perfectTimeToReviewFinances;

  /// Título de filtros
  ///
  /// In es, this message translates to:
  /// **'Filtros'**
  String get filters;

  /// Título de últimos movimientos
  ///
  /// In es, this message translates to:
  /// **'Últimos movimientos'**
  String get lastMovements;

  /// Texto para mostrar todos los elementos
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get all;

  /// Texto del campo de búsqueda
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get search;

  /// Texto para todas las categorías
  ///
  /// In es, this message translates to:
  /// **'Todas las categorías'**
  String get allCategories;

  /// Validación de número válido
  ///
  /// In es, this message translates to:
  /// **'Por favor, ingresa un número válido.'**
  String get pleaseEnterValidNumber;

  /// Etiqueta de fecha en el botón
  ///
  /// In es, this message translates to:
  /// **'Fecha:'**
  String get dateLabel;

  /// Título del diálogo de confirmación de eliminación
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar movimiento?'**
  String get deleteMovement;

  /// Mensaje de confirmación de eliminación
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres eliminar \"{description}\"?'**
  String confirmDeleteMovement(String description);

  /// Título del diálogo de cambio de categoría
  ///
  /// In es, this message translates to:
  /// **'Cambiar categoría'**
  String get changeCategory;

  /// Título del selector de categorías
  ///
  /// In es, this message translates to:
  /// **'Seleccionar Categoría'**
  String get selectCategory;

  /// Mensaje de éxito al actualizar categoría
  ///
  /// In es, this message translates to:
  /// **'Categoría actualizada: {category}.'**
  String categoryUpdated(String category);

  /// Mensaje de éxito al eliminar
  ///
  /// In es, this message translates to:
  /// **'eliminado con éxito'**
  String get eliminatedSuccessfully;

  /// Mensaje de error al eliminar
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar '**
  String get elimError;

  /// Mensaje de éxito al cambiar la moneda
  ///
  /// In es, this message translates to:
  /// **'Moneda actualizada correctamente'**
  String get currencyChangedSuccessfully;

  /// Mensaje de éxito al cambiar el logo
  ///
  /// In es, this message translates to:
  /// **'Logo actualizado correctamente'**
  String get logoChangedSuccessfully;

  /// Mensaje de éxito al cambiar el color del avatar
  ///
  /// In es, this message translates to:
  /// **'Color de avatar actualizado correctamente'**
  String get avatarColorChangedSuccessfully;

  /// Mensaje de navegación inferior transparente aplicada
  ///
  /// In es, this message translates to:
  /// **'Navegación inferior transparente aplicada'**
  String get transparentBottomNavApplied;

  /// Mensaje de navegación inferior opaca aplicada
  ///
  /// In es, this message translates to:
  /// **'Navegación inferior opaca aplicada'**
  String get opaqueBottomNavApplied;

  /// Mensaje de éxito al cambiar el idioma
  ///
  /// In es, this message translates to:
  /// **'Idioma actualizado correctamente'**
  String get languageChangedSuccessfully;

  /// Mensaje de error al intentar abrir un enlace
  ///
  /// In es, this message translates to:
  /// **'No se puede abrir el enlace'**
  String get cantOpenUrl;

  /// Mensaje de error cuando el API Key está vacío
  ///
  /// In es, this message translates to:
  /// **'❌ El API Key no puede estar vacío'**
  String get apiKeyCantBeEmpty;

  /// Mensaje de éxito al guardar el API Key
  ///
  /// In es, this message translates to:
  /// **'✅ API Key guardada correctamente'**
  String get apiKeySavedSuccessfully;

  /// Mensaje de éxito al guardar el API Key
  ///
  /// In es, this message translates to:
  /// **'API Key guardada'**
  String get apiKeySaved;

  /// Mensaje importante sobre reinicio de la aplicación
  ///
  /// In es, this message translates to:
  /// **'IMPORTANTE: Para que la IA funcione correctamente, debes reiniciar completamente la aplicación.'**
  String get importantRestart;

  /// Consejo sobre reinicio de la aplicación
  ///
  /// In es, this message translates to:
  /// **'💡 Cierra la app completamente y vuelve a abrirla.'**
  String get appRestartAdvice;

  /// Etiqueta para borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'Borrar base de datos'**
  String get deleteDatabase;

  /// Advertencia al borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'ATENCIÓN: Esta acción eliminará TODOS los datos de la aplicación:'**
  String get dbDeleteWarning;

  /// Lista de datos que se eliminarán al borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'• Todos los movimientos registrados'**
  String get dbDeleteList1;

  /// Lista de datos que se eliminarán al borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'• Todas las categorías personalizadas'**
  String get dbDeleteList2;

  /// Lista de datos que se eliminarán al borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'• Todos los movimientos fijos'**
  String get dbDeleteList3;

  /// Lista de datos que se eliminarán al borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'• Configuración de colores y preferencias'**
  String get dbDeleteList4;

  /// Mensaje de que la acción de borrar la base de datos no se puede deshacer
  ///
  /// In es, this message translates to:
  /// **'Esta acción NO se puede deshacer.'**
  String get dbDeleteUnrecoverable;

  /// Recomendación de hacer un backup antes de borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'💡 Recomendación: Haz un backup antes de continuar.'**
  String get dbDeleteRecomendation;

  /// Botón para eliminar todos los datos
  ///
  /// In es, this message translates to:
  /// **'Eliminar Todo'**
  String get deleteAll;

  /// Mensaje de éxito al limpiar la base de datos
  ///
  /// In es, this message translates to:
  /// **'✅ Base de datos limpiada correctamente'**
  String get dbDeletedSuccesfully;

  /// Mensaje de éxito al limpiar la base de datos
  ///
  /// In es, this message translates to:
  /// **'Base de datos limpiada'**
  String get dbDeleted;

  /// Subtítulo de éxito al limpiar la base de datos
  ///
  /// In es, this message translates to:
  /// **'Todos los datos se han eliminado correctamente.'**
  String get deDeletedSubtitle;

  /// Mensaje importante sobre reinicio de la aplicación tras borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'IMPORTANTE: Para que los cambios se apliquen completamente, es recomendable reiniciar la aplicación.'**
  String get dbDeleteAppRestart;

  /// Consejo sobre el reinicio de la aplicación tras borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'💡 Cierra la app completamente y vuelve a abrirla.'**
  String get dbDeleteAppRestartAdvice;

  /// Mensaje de error al limpiar la base de datos
  ///
  /// In es, this message translates to:
  /// **'❌ Error al limpiar la base de datos'**
  String get errorCleaningDatabase;

  /// Título de opciones de desarrollador
  ///
  /// In es, this message translates to:
  /// **'Opciones de Desarrollador'**
  String get developerOptions;

  /// Subtítulo de opciones de desarrollador
  ///
  /// In es, this message translates to:
  /// **'Acceso a funciones avanzadas y de desarrollo.'**
  String get developerOptionsSubtitle;

  /// Título para importar desde JSON
  ///
  /// In es, this message translates to:
  /// **'Importar desde JSON'**
  String get importFromJson;

  /// Subtítulo para importar desde JSON
  ///
  /// In es, this message translates to:
  /// **'Importa datos desde un archivo JSON de Gastoscopio.'**
  String get importFromJsonSubtitle;

  /// Subtítulo para borrar la base de datos
  ///
  /// In es, this message translates to:
  /// **'⚠️ PELIGRO: Borra TODOS los datos de la aplicación de forma permanente. Esta acción no se puede deshacer.'**
  String get deleteDatabaseSubtitle;

  /// Texto mostrado mientras se limpia la base de datos
  ///
  /// In es, this message translates to:
  /// **'Limpiando...'**
  String get cleaning;

  /// Botón para limpiar todos los datos
  ///
  /// In es, this message translates to:
  /// **'Limpiar Todos los Datos'**
  String get cleanAllData;

  /// Mensaje de error al guardar la API Key
  ///
  /// In es, this message translates to:
  /// **'No se ha podido guardar la API Key'**
  String get errorSavingApiKey;

  /// Botón para posponer una acción
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get later;

  /// Botón para proceder con una acción
  ///
  /// In es, this message translates to:
  /// **'Vamos allá'**
  String get letsGo;

  /// Mensaje cuando la IA no puede generar una respuesta
  ///
  /// In es, this message translates to:
  /// **'No se pudo generar una respuesta'**
  String get noResponseGenerated;

  /// Mensaje de error cuando la API Key no está configurada
  ///
  /// In es, this message translates to:
  /// **'API Key no configurada'**
  String get apiKeyNotConfigured;

  /// Mensaje de error cuando no se ha seleccionado un mes
  ///
  /// In es, this message translates to:
  /// **'Mes no seleccionado'**
  String get noMonthSelected;

  /// Título del diálogo para crear un nuevo mes
  ///
  /// In es, this message translates to:
  /// **'Crear nuevo mes'**
  String get createNewMonth;

  /// No description provided for @monthDoesNotExist.
  ///
  /// In es, this message translates to:
  /// **'El mes {month} de {year} no existe. ¿Deseas crearlo?'**
  String monthDoesNotExist(String month, String year);

  /// Botón Sí
  ///
  /// In es, this message translates to:
  /// **'Sí'**
  String get yes;

  /// Botón No
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get no;

  /// Mes de enero
  ///
  /// In es, this message translates to:
  /// **'Enero'**
  String get january;

  /// Mes de febrero
  ///
  /// In es, this message translates to:
  /// **'Febrero'**
  String get february;

  /// Mes de marzo
  ///
  /// In es, this message translates to:
  /// **'Marzo'**
  String get march;

  /// Mes de abril
  ///
  /// In es, this message translates to:
  /// **'Abril'**
  String get april;

  /// Mes de mayo
  ///
  /// In es, this message translates to:
  /// **'Mayo'**
  String get may;

  /// Mes de junio
  ///
  /// In es, this message translates to:
  /// **'Junio'**
  String get june;

  /// Mes de julio
  ///
  /// In es, this message translates to:
  /// **'Julio'**
  String get july;

  /// Mes de agosto
  ///
  /// In es, this message translates to:
  /// **'Agosto'**
  String get august;

  /// Mes de septiembre
  ///
  /// In es, this message translates to:
  /// **'Septiembre'**
  String get september;

  /// Mes de octubre
  ///
  /// In es, this message translates to:
  /// **'Octubre'**
  String get october;

  /// Mes de noviembre
  ///
  /// In es, this message translates to:
  /// **'Noviembre'**
  String get november;

  /// Mes de diciembre
  ///
  /// In es, this message translates to:
  /// **'Diciembre'**
  String get december;

  /// Etiqueta para nombre
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get name;

  /// Mensaje de error cuando el nombre es requerido
  ///
  /// In es, this message translates to:
  /// **'El nombre es requerido'**
  String get nameRequired;

  /// Mensaje de error cuando el monto es inválido
  ///
  /// In es, this message translates to:
  /// **'Monto inválido'**
  String get invalidAmount;

  /// Mensaje cuando se requiere iniciar sesión
  ///
  /// In es, this message translates to:
  /// **'Inicio de sesión requerido'**
  String get loginRequired;

  /// Mensaje explicativo de por qué se necesita iniciar sesión
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión para acceder a esta función'**
  String get loginToAccess;

  /// Botón de inicio de sesión
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get login;

  /// Botón de cerrar sesión
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get logout;

  /// Mensaje de éxito al cerrar sesión
  ///
  /// In es, this message translates to:
  /// **'Sesión cerrada correctamente'**
  String get loggedOutSuccessfully;

  /// Mensaje de éxito al iniciar sesión
  ///
  /// In es, this message translates to:
  /// **'Sesión iniciada correctamente'**
  String get loggedInSuccessfully;

  /// Mensaje de error al iniciar sesión
  ///
  /// In es, this message translates to:
  /// **'Error al iniciar sesión'**
  String get loginError;

  /// Título de la sección de cuenta en ajustes
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get accountSection;

  /// Descripción de la sección de cuenta
  ///
  /// In es, this message translates to:
  /// **'Gestiona tu cuenta y las opciones de inicio de sesión'**
  String get accountDescription;

  /// Título de movimientos futuros
  ///
  /// In es, this message translates to:
  /// **'Movimientos futuros'**
  String get futureMovements;

  /// Título para la pantalla de inicio cuando las funciones de IA no están activadas
  ///
  /// In es, this message translates to:
  /// **'¡Estás perdiendo acceso a las funciones inteligentes de la app!\n\nActiva la IA para obtener análisis automáticos, sugerencias personalizadas y mucho más. Es gratuito y muy facil de configurar.'**
  String get noIaFeaturesHomeTitle;

  /// Subtítulo para la pantalla de inicio cuando las funciones de IA no están activadas
  ///
  /// In es, this message translates to:
  /// **'Para activar las funciones IA, ve a Ajustes > Sección IA y sigue los pasos para introducir tu API Key.'**
  String get noIaFeaturesHomeSubtitle;

  /// Botón para activar las funciones de IA
  ///
  /// In es, this message translates to:
  /// **'¡Activa las funciones IA!'**
  String get activateIaFeatures;

  /// Texto para las funciones de IA
  ///
  /// In es, this message translates to:
  /// **'Funciones de IA'**
  String get iaFeaturesText;

  /// Sección de seguridad de la aplicación
  ///
  /// In es, this message translates to:
  /// **'Seguridad'**
  String get security;

  /// Descripción de la sección de seguridad
  ///
  /// In es, this message translates to:
  /// **'Configura las funciones de seguridad de acceso a la app.'**
  String get securityDescription;

  /// Opción para activar el bloqueo de la aplicación
  ///
  /// In es, this message translates to:
  /// **'Activar bloqueo de la app'**
  String get useAppLock;

  /// Descripción de la opción de bloqueo de la app
  ///
  /// In es, this message translates to:
  /// **'Requiere autenticación para acceder a la app.'**
  String get useAppLockDescription;

  /// Opción para usar huella o reconocimiento facial
  ///
  /// In es, this message translates to:
  /// **'Usar biometría'**
  String get useBiometrics;

  /// Descripción de la opción de biometría
  ///
  /// In es, this message translates to:
  /// **'Utiliza huella digital o reconocimiento facial para desbloquear.'**
  String get useBiometricsDescription;

  /// Etiqueta para PIN
  ///
  /// In es, this message translates to:
  /// **'PIN'**
  String get pin;

  /// Mensaje para introducir el PIN
  ///
  /// In es, this message translates to:
  /// **'Introduce el PIN'**
  String get enterPin;

  /// Mensaje para introducir el PIN al acceder
  ///
  /// In es, this message translates to:
  /// **'Introduce el PIN para acceder a la app'**
  String get enterPinToAccess;

  /// Mensaje para configurar el PIN
  ///
  /// In es, this message translates to:
  /// **'Introduce un PIN de 4 dígitos para proteger tu app'**
  String get enterPinSetup;

  /// Botón para configurar el PIN
  ///
  /// In es, this message translates to:
  /// **'Configurar PIN'**
  String get setupPin;

  /// Botón para cambiar el PIN
  ///
  /// In es, this message translates to:
  /// **'Cambiar PIN'**
  String get changePin;

  /// Descripción para cambiar el PIN
  ///
  /// In es, this message translates to:
  /// **'Cambia tu código PIN de seguridad'**
  String get changePinDescription;

  /// Mensaje de error para PIN inválido
  ///
  /// In es, this message translates to:
  /// **'Código PIN inválido'**
  String get invalidPin;

  /// Mensaje de éxito al configurar el PIN
  ///
  /// In es, this message translates to:
  /// **'PIN configurado correctamente'**
  String get pinSetupSuccess;

  /// Botón para verificar
  ///
  /// In es, this message translates to:
  /// **'Verificar'**
  String get verify;

  /// No description provided for @welcome.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a Cashly'**
  String get welcome;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu compañero de finanzas personales'**
  String get welcomeSubtitle;

  /// No description provided for @getStarted.
  ///
  /// In es, this message translates to:
  /// **'Comenzar'**
  String get getStarted;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get skip;

  /// No description provided for @finish.
  ///
  /// In es, this message translates to:
  /// **'Finalizar'**
  String get finish;

  /// No description provided for @onboardingStep1Title.
  ///
  /// In es, this message translates to:
  /// **'Controla tus Finanzas'**
  String get onboardingStep1Title;

  /// No description provided for @onboardingStep1Desc.
  ///
  /// In es, this message translates to:
  /// **'Mantén un registro de tus ingresos y gastos fácilmente'**
  String get onboardingStep1Desc;

  /// No description provided for @onboardingStep2Title.
  ///
  /// In es, this message translates to:
  /// **'Análisis Inteligente'**
  String get onboardingStep2Title;

  /// No description provided for @onboardingStep2Desc.
  ///
  /// In es, this message translates to:
  /// **'Obtén información sobre tus hábitos de gasto con ayuda de IA'**
  String get onboardingStep2Desc;

  /// No description provided for @onboardingStep3Title.
  ///
  /// In es, this message translates to:
  /// **'Seguro y Privado'**
  String get onboardingStep3Title;

  /// No description provided for @onboardingStep3Desc.
  ///
  /// In es, this message translates to:
  /// **'Tus datos permanecen en tu dispositivo, protegidos y privados'**
  String get onboardingStep3Desc;

  /// No description provided for @termsAndConditions.
  ///
  /// In es, this message translates to:
  /// **'Términos y Condiciones'**
  String get termsAndConditions;

  /// No description provided for @agreeToTerms.
  ///
  /// In es, this message translates to:
  /// **'Acepto los Términos y Condiciones'**
  String get agreeToTerms;

  /// No description provided for @pleaseAgreeToTerms.
  ///
  /// In es, this message translates to:
  /// **'Por favor acepta los Términos y Condiciones para continuar'**
  String get pleaseAgreeToTerms;

  /// No description provided for @continueAction.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueAction;

  /// No description provided for @welcomeToApp.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a Gastoscopio'**
  String get welcomeToApp;

  /// No description provided for @termsTitle.
  ///
  /// In es, this message translates to:
  /// **'Términos y Condiciones'**
  String get termsTitle;

  /// No description provided for @termsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Por favor, revisa y acepta nuestras condiciones de uso y política de privacidad antes de continuar.'**
  String get termsSubtitle;

  /// No description provided for @termsLastUpdate.
  ///
  /// In es, this message translates to:
  /// **'Última actualización: Septiembre 2026'**
  String get termsLastUpdate;

  /// No description provided for @termsSection1Title.
  ///
  /// In es, this message translates to:
  /// **'1. ALMACENAMIENTO Y BACKUP'**
  String get termsSection1Title;

  /// No description provided for @termsSection1Body.
  ///
  /// In es, this message translates to:
  /// **'Tus datos se guardan localmente en tu dispositivo. Opcionalmente, puedes usar tu cuenta de Google para copias de seguridad en tu Google Drive personal.'**
  String get termsSection1Body;

  /// No description provided for @termsSection2Title.
  ///
  /// In es, this message translates to:
  /// **'2. PRIVACIDAD Y SEGURIDAD'**
  String get termsSection2Title;

  /// No description provided for @termsSection2Body.
  ///
  /// In es, this message translates to:
  /// **'No recopilamos datos personales ni financieros. No comercializamos tu información. Tus datos solo se transmiten a tu propio Google Drive si activas el backup.'**
  String get termsSection2Body;

  /// No description provided for @termsAcceptTitle.
  ///
  /// In es, this message translates to:
  /// **'He leído y acepto los Términos del Servicio'**
  String get termsAcceptTitle;

  /// No description provided for @termsAcceptSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Establece los lineamientos operacionales y derechos de propiedad.'**
  String get termsAcceptSubtitle;

  /// No description provided for @termsReadFull.
  ///
  /// In es, this message translates to:
  /// **'Leer términos completos'**
  String get termsReadFull;

  /// No description provided for @termsRejectExit.
  ///
  /// In es, this message translates to:
  /// **'Rechazar y salir'**
  String get termsRejectExit;

  /// No description provided for @termsAcceptContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar y Aceptar'**
  String get termsAcceptContinue;

  /// No description provided for @connectGoogleAccount.
  ///
  /// In es, this message translates to:
  /// **'Conecta tu cuenta de Google para sincronizar y respaldar tus datos financieros'**
  String get connectGoogleAccount;

  /// No description provided for @noAccountConnected.
  ///
  /// In es, this message translates to:
  /// **'Sin cuenta conectada'**
  String get noAccountConnected;

  /// No description provided for @loginForBackupSync.
  ///
  /// In es, this message translates to:
  /// **'Inicia sesión con Google para acceder a funciones de respaldo y sincronización'**
  String get loginForBackupSync;

  /// No description provided for @correctlyConnected.
  ///
  /// In es, this message translates to:
  /// **'Conectado correctamente'**
  String get correctlyConnected;

  /// No description provided for @user.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get user;

  /// No description provided for @signInWithGoogle.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión con Google'**
  String get signInWithGoogle;

  /// No description provided for @optionalLogin.
  ///
  /// In es, this message translates to:
  /// **'Opcional: Puedes continuar sin cuenta, pero no tendrás acceso a funciones de respaldo.'**
  String get optionalLogin;

  /// No description provided for @continueWithoutLogin.
  ///
  /// In es, this message translates to:
  /// **'Continuar sin iniciar sesión'**
  String get continueWithoutLogin;

  /// No description provided for @continueToNextStep.
  ///
  /// In es, this message translates to:
  /// **'Continuar al siguiente paso'**
  String get continueToNextStep;

  /// No description provided for @signOut.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get signOut;

  /// No description provided for @signingIn.
  ///
  /// In es, this message translates to:
  /// **'Iniciando sesión...'**
  String get signingIn;

  /// No description provided for @signingOut.
  ///
  /// In es, this message translates to:
  /// **'Cerrando sesión...'**
  String get signingOut;

  /// No description provided for @authenticateToAccess.
  ///
  /// In es, this message translates to:
  /// **'Por favor, autentícate para acceder a la aplicación'**
  String get authenticateToAccess;

  /// No description provided for @biometricAuthFailed.
  ///
  /// In es, this message translates to:
  /// **'Autenticación biométrica fallida'**
  String get biometricAuthFailed;

  /// No description provided for @showSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen mensual'**
  String get showSummary;

  /// No description provided for @confrmTagDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar categorias'**
  String get confrmTagDelete;

  /// No description provided for @confirmDeleteAllTags.
  ///
  /// In es, this message translates to:
  /// **'¿Quieres borrar las categorias de los movimientos de este mes?'**
  String get confirmDeleteAllTags;

  /// No description provided for @migrateMonth.
  ///
  /// In es, this message translates to:
  /// **'Migrar a otro mes'**
  String get migrateMonth;

  /// No description provided for @selectMonthToMigrate.
  ///
  /// In es, this message translates to:
  /// **'Solo se cogerá el mes, no el dia seleccinado'**
  String get selectMonthToMigrate;

  /// No description provided for @savings.
  ///
  /// In es, this message translates to:
  /// **'Ahorros'**
  String get savings;

  /// No description provided for @savingsManagement.
  ///
  /// In es, this message translates to:
  /// **'Gestión de ahorros'**
  String get savingsManagement;

  /// No description provided for @exportComingSoon.
  ///
  /// In es, this message translates to:
  /// **'Función de exportar próximamente'**
  String get exportComingSoon;

  /// No description provided for @setSavingsGoal.
  ///
  /// In es, this message translates to:
  /// **'Establecer objetivo de ahorro'**
  String get setSavingsGoal;

  /// No description provided for @enterTargetSavings.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu objetivo de ahorro para seguir tu progreso.'**
  String get enterTargetSavings;

  /// No description provided for @goalAmount.
  ///
  /// In es, this message translates to:
  /// **'Cantidad objetivo'**
  String get goalAmount;

  /// No description provided for @enterAmountHint.
  ///
  /// In es, this message translates to:
  /// **'Introduce la cantidad...'**
  String get enterAmountHint;

  /// No description provided for @saveGoal.
  ///
  /// In es, this message translates to:
  /// **'Guardar objetivo'**
  String get saveGoal;

  /// No description provided for @savingsGoal.
  ///
  /// In es, this message translates to:
  /// **'Objetivo de ahorro'**
  String get savingsGoal;

  /// No description provided for @editGoal.
  ///
  /// In es, this message translates to:
  /// **'Editar objetivo'**
  String get editGoal;

  /// No description provided for @percentComplete.
  ///
  /// In es, this message translates to:
  /// **'{percent}% completado'**
  String percentComplete(Object percent);

  /// No description provided for @toGo.
  ///
  /// In es, this message translates to:
  /// **'restantes'**
  String get toGo;

  /// No description provided for @goalAchieved.
  ///
  /// In es, this message translates to:
  /// **'¡Objetivo alcanzado! 🎉'**
  String get goalAchieved;

  /// No description provided for @keyMetrics.
  ///
  /// In es, this message translates to:
  /// **'Métricas clave'**
  String get keyMetrics;

  /// No description provided for @monthlyAverage.
  ///
  /// In es, this message translates to:
  /// **'Promedio mensual'**
  String get monthlyAverage;

  /// No description provided for @bestMonth.
  ///
  /// In es, this message translates to:
  /// **'Mejor mes'**
  String get bestMonth;

  /// No description provided for @worstMonth.
  ///
  /// In es, this message translates to:
  /// **'Peor mes'**
  String get worstMonth;

  /// No description provided for @yearlyView.
  ///
  /// In es, this message translates to:
  /// **'Vista anual'**
  String get yearlyView;

  /// No description provided for @monthlyView.
  ///
  /// In es, this message translates to:
  /// **'Vista mensual'**
  String get monthlyView;

  /// No description provided for @noDataAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay datos disponibles'**
  String get noDataAvailable;

  /// No description provided for @savingsOverview.
  ///
  /// In es, this message translates to:
  /// **'Resumen de ahorros'**
  String get savingsOverview;

  /// No description provided for @deleteInitialSave.
  ///
  /// In es, this message translates to:
  /// **'Eliminar ahorro inicial'**
  String get deleteInitialSave;

  /// No description provided for @addInitialSave.
  ///
  /// In es, this message translates to:
  /// **'Añadir ahorro inicial'**
  String get addInitialSave;

  /// No description provided for @addInitialSaveTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir ahorro inicial'**
  String get addInitialSaveTitle;

  /// No description provided for @addInitialSaveDescription.
  ///
  /// In es, this message translates to:
  /// **'Introduce tu ahorro inicial para empezar a seguir tu progreso financiero.'**
  String get addInitialSaveDescription;

  /// No description provided for @addSave.
  ///
  /// In es, this message translates to:
  /// **'Añadir ahorro'**
  String get addSave;

  /// No description provided for @initialLabel.
  ///
  /// In es, this message translates to:
  /// **'Inicial'**
  String get initialLabel;

  /// No description provided for @createNextMonth.
  ///
  /// In es, this message translates to:
  /// **'Siguiente mes'**
  String get createNextMonth;

  /// No description provided for @quickActions.
  ///
  /// In es, this message translates to:
  /// **'Acciones rápidas'**
  String get quickActions;

  /// No description provided for @logs.
  ///
  /// In es, this message translates to:
  /// **'Logs'**
  String get logs;

  /// No description provided for @selectDateRange.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un rango de fechas para ver los movimientos.'**
  String get selectDateRange;

  /// No description provided for @viewBreakdown.
  ///
  /// In es, this message translates to:
  /// **'Ver desglose'**
  String get viewBreakdown;

  /// No description provided for @pendingNotifications.
  ///
  /// In es, this message translates to:
  /// **'Transacciones pendientes'**
  String get pendingNotifications;

  /// No description provided for @pendingNotificationsDescription.
  ///
  /// In es, this message translates to:
  /// **'Se han detectado transacciones desde tus notificaciones. Revisa y guarda las que quieras.'**
  String get pendingNotificationsDescription;

  /// No description provided for @pendingNotificationsSaved.
  ///
  /// In es, this message translates to:
  /// **'Transacciones guardadas correctamente'**
  String get pendingNotificationsSaved;

  /// No description provided for @saveAll.
  ///
  /// In es, this message translates to:
  /// **'Terminado'**
  String get saveAll;

  /// No description provided for @dismissAll.
  ///
  /// In es, this message translates to:
  /// **'Descartar todo'**
  String get dismissAll;

  /// No description provided for @savingProgress.
  ///
  /// In es, this message translates to:
  /// **'Guardando {current} de {total}...'**
  String savingProgress(int current, int total);

  /// No description provided for @notificationListenerTitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get notificationListenerTitle;

  /// No description provided for @notificationListenerDescription.
  ///
  /// In es, this message translates to:
  /// **'Detectar transacciones automáticamente desde tus notificaciones.'**
  String get notificationListenerDescription;

  /// No description provided for @notificationListenerPermission.
  ///
  /// In es, this message translates to:
  /// **'Escucha de notificaciones'**
  String get notificationListenerPermission;

  /// No description provided for @notificationListenerActive.
  ///
  /// In es, this message translates to:
  /// **'Escuchando transacciones en tus notificaciones.'**
  String get notificationListenerActive;

  /// No description provided for @notificationListenerInactive.
  ///
  /// In es, this message translates to:
  /// **'No está activo. Actívalo para detectar transacciones automáticamente.'**
  String get notificationListenerInactive;

  /// No description provided for @notificationListenerGrantPermission.
  ///
  /// In es, this message translates to:
  /// **'Conceder permiso'**
  String get notificationListenerGrantPermission;

  /// No description provided for @notificationListenerPermissionExplanation.
  ///
  /// In es, this message translates to:
  /// **'Para detectar transacciones automáticamente, la app necesita acceso a tus notificaciones. Se te redirigirá a los Ajustes de Android donde debes activar el acceso a notificaciones para Gastoscopio. Solo se procesarán notificaciones que contengan símbolos de moneda (€, \$).'**
  String get notificationListenerPermissionExplanation;

  /// No description provided for @notificationListenerPermissionDenied.
  ///
  /// In es, this message translates to:
  /// **'No se ha concedido acceso a las notificaciones. No se puede activar el escuchador.'**
  String get notificationListenerPermissionDenied;

  /// No description provided for @notificationBannerTitle.
  ///
  /// In es, this message translates to:
  /// **'Detecta gastos automáticamente'**
  String get notificationBannerTitle;

  /// No description provided for @notificationBannerSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Activa la escucha de notificaciones para capturar tus gastos bancarios sin esfuerzo.'**
  String get notificationBannerSubtitle;

  /// No description provided for @allowedApps.
  ///
  /// In es, this message translates to:
  /// **'Apps permitidas'**
  String get allowedApps;

  /// No description provided for @allowedAppsDescription.
  ///
  /// In es, this message translates to:
  /// **'Selecciona de qué apps quieres leer notificaciones.'**
  String get allowedAppsDescription;

  /// No description provided for @allowedAppsCredit.
  ///
  /// In es, this message translates to:
  /// **'Apps de crédito'**
  String get allowedAppsCredit;

  /// No description provided for @allowedAppsCreditDescription.
  ///
  /// In es, this message translates to:
  /// **'Selecciona qué apps registrarán gastos de tarjeta de crédito.'**
  String get allowedAppsCreditDescription;

  /// No description provided for @noAllowedApps.
  ///
  /// In es, this message translates to:
  /// **'No hay apps añadidas. Añade una app para empezar a leer sus notificaciones.'**
  String get noAllowedApps;

  /// No description provided for @addAllowedApp.
  ///
  /// In es, this message translates to:
  /// **'Añadir app'**
  String get addAllowedApp;

  /// No description provided for @remove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get remove;

  /// No description provided for @searchApps.
  ///
  /// In es, this message translates to:
  /// **'Buscar aplicación...'**
  String get searchApps;

  /// No description provided for @disallowApp.
  ///
  /// In es, this message translates to:
  /// **'Dejar de leer'**
  String get disallowApp;

  /// No description provided for @disallowAppConfirmation.
  ///
  /// In es, this message translates to:
  /// **'¿Dejar de leer notificaciones de {appName}? Puedes volver a activarlo en Ajustes.'**
  String disallowAppConfirmation(String appName);

  /// No description provided for @fromApp.
  ///
  /// In es, this message translates to:
  /// **'Desde {appName}'**
  String fromApp(String appName);

  /// No description provided for @scanFromImage.
  ///
  /// In es, this message translates to:
  /// **'Escanear imagen'**
  String get scanFromImage;

  /// No description provided for @analyzingImage.
  ///
  /// In es, this message translates to:
  /// **'Analizando imagen...'**
  String get analyzingImage;

  /// No description provided for @noMovementsFoundInImage.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron movimientos en la imagen.'**
  String get noMovementsFoundInImage;

  /// No description provided for @movementsExtracted.
  ///
  /// In es, this message translates to:
  /// **'Movimientos extraídos de la imagen. Revísalos y guarda los que quieras.'**
  String get movementsExtracted;

  /// No description provided for @scanError.
  ///
  /// In es, this message translates to:
  /// **'Error al analizar la imagen. Inténtalo de nuevo.'**
  String get scanError;

  /// No description provided for @imageTooLarge.
  ///
  /// In es, this message translates to:
  /// **'La imagen es demasiado grande. Intenta con una imagen más pequeña (máx. 4MB).'**
  String get imageTooLarge;

  /// Etiqueta para deudas mensuales
  ///
  /// In es, this message translates to:
  /// **'Deuda mensual'**
  String get monthlyDebt;

  /// Descripción breve de deuda mensual
  ///
  /// In es, this message translates to:
  /// **'Se repetirá cada mes hasta eliminarla'**
  String get monthlyDebtDescription;

  /// Estado vacío para deudas mensuales
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes deudas mensuales.'**
  String get noMonthlyDebtsYet;

  /// Título de listado de deudas pendientes
  ///
  /// In es, this message translates to:
  /// **'Pendientes (incluye propagadas)'**
  String get pendingDebtItems;

  /// Mensaje al completar deuda
  ///
  /// In es, this message translates to:
  /// **'Deuda completada: se creó el movimiento real.'**
  String get debtCompletedMovementCreated;

  /// Switch para crear deuda puntual desde nuevo movimiento
  ///
  /// In es, this message translates to:
  /// **'Crear como deuda puntual'**
  String get createAsOneTimeDebt;

  /// Descripción de deuda puntual pendiente
  ///
  /// In es, this message translates to:
  /// **'No afecta totales hasta pulsar Completado'**
  String get oneTimeDebtNoTotalsUntilComplete;

  /// Toast de deuda puntual creada
  ///
  /// In es, this message translates to:
  /// **'Deuda puntual creada'**
  String get oneTimeDebtCreated;

  /// Mensaje largo de deuda puntual
  ///
  /// In es, this message translates to:
  /// **'Deuda puntual guardada (se contabilizará al completar)'**
  String get oneTimeDebtCreatedMessage;

  /// Título para pantalla de deudas activas
  ///
  /// In es, this message translates to:
  /// **'Deudas activas'**
  String get activeDebts;

  /// Acción para crear deuda puntual
  ///
  /// In es, this message translates to:
  /// **'Crear deuda'**
  String get createDebt;

  /// Acción para crear deuda mensual
  ///
  /// In es, this message translates to:
  /// **'Crear deuda mensual'**
  String get createMonthlyDebt;

  /// Acción para editar deuda mensual
  ///
  /// In es, this message translates to:
  /// **'Editar deuda mensual'**
  String get editMonthlyDebt;

  /// Estado vacío de deudas activas
  ///
  /// In es, this message translates to:
  /// **'No hay deudas pendientes para este mes.'**
  String get noPendingDebtsThisMonth;

  /// Error cargando deudas activas
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las deudas: {error}'**
  String debtLoadError(String error);

  /// Error al completar deuda
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la deuda: {error}'**
  String debtCompleteError(String error);

  /// Etiqueta de deuda propagada
  ///
  /// In es, this message translates to:
  /// **'Propagada'**
  String get propagatedDebt;

  /// Botón de completado
  ///
  /// In es, this message translates to:
  /// **'Completado'**
  String get completed;

  /// Acción de convertir movimiento en deuda mensual
  ///
  /// In es, this message translates to:
  /// **'Pasar a deuda mensual'**
  String get convertToMonthlyDebt;

  /// Subtítulo de convertir movimiento a deuda
  ///
  /// In es, this message translates to:
  /// **'Se elimina este movimiento y se crea una deuda equivalente'**
  String get convertToMonthlyDebtSubtitle;

  /// Confirmación para convertir movimiento en deuda mensual
  ///
  /// In es, this message translates to:
  /// **'¿Quieres convertir \"{description}\" en deuda mensual?\nSe mantendrán nombre, importe y tipo (gasto/ingreso).'**
  String convertToMonthlyDebtConfirm(String description);

  /// Toast de conversión de movimiento a deuda
  ///
  /// In es, this message translates to:
  /// **'Movimiento convertido a deuda mensual'**
  String get movementConvertedToMonthlyDebt;

  /// Error convirtiendo movimiento/deuda
  ///
  /// In es, this message translates to:
  /// **'No se pudo convertir: {error}'**
  String convertToDebtError(String error);

  /// Acción de convertir deuda mensual a movimiento mensual
  ///
  /// In es, this message translates to:
  /// **'Pasar a movimiento mensual'**
  String get convertToMonthlyMovement;

  /// Subtítulo de convertir deuda mensual
  ///
  /// In es, this message translates to:
  /// **'Se elimina la deuda mensual y se crea movimiento fijo'**
  String get convertToMonthlyMovementSubtitle;

  /// Título del diálogo de confirmación de conversión
  ///
  /// In es, this message translates to:
  /// **'Confirmar conversión'**
  String get confirmConversion;

  /// Confirmación de convertir deuda mensual a movimiento mensual
  ///
  /// In es, this message translates to:
  /// **'¿Convertir \"{description}\" a movimiento mensual en el día {day}?\nSe eliminará la deuda mensual.'**
  String convertDebtToMovementConfirm(String description, int day);

  /// Toast conversión deuda a movimiento
  ///
  /// In es, this message translates to:
  /// **'Deuda mensual convertida a movimiento mensual'**
  String get monthlyDebtConvertedToMovement;

  /// Validación de rango de día mensual
  ///
  /// In es, this message translates to:
  /// **'Introduce un día válido (1-31)'**
  String get invalidDayRange;

  /// Etiqueta para deuda de gasto
  ///
  /// In es, this message translates to:
  /// **'Debo'**
  String get iOwe;

  /// Etiqueta para deuda de ingreso
  ///
  /// In es, this message translates to:
  /// **'Me deben'**
  String get owedToMe;

  /// Etiqueta de origen de deuda
  ///
  /// In es, this message translates to:
  /// **'Creada en {month}/{year}'**
  String createdInMonth(String month, String year);

  /// No description provided for @creditCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta de crédito'**
  String get creditCard;

  /// No description provided for @credit.
  ///
  /// In es, this message translates to:
  /// **'Crédito'**
  String get credit;

  /// No description provided for @selectDateToView.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un día para revisar'**
  String get selectDateToView;

  /// No description provided for @noPendingForDate.
  ///
  /// In es, this message translates to:
  /// **'No hay transacciones pendientes para este día.'**
  String get noPendingForDate;

  /// No description provided for @navDebts.
  ///
  /// In es, this message translates to:
  /// **'Deudas'**
  String get navDebts;

  /// No description provided for @navHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get navHistory;

  /// No description provided for @navStatistics.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas'**
  String get navStatistics;

  /// No description provided for @totalBalance.
  ///
  /// In es, this message translates to:
  /// **'Balance total'**
  String get totalBalance;

  /// No description provided for @quickAccess.
  ///
  /// In es, this message translates to:
  /// **'Accesos rápidos'**
  String get quickAccess;

  /// No description provided for @recentExpenses.
  ///
  /// In es, this message translates to:
  /// **'Últimos movimientos'**
  String get recentExpenses;

  /// No description provided for @seeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todos'**
  String get seeAll;

  /// No description provided for @cardLabel.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta'**
  String get cardLabel;

  /// No description provided for @pendingTransactions.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 transacción pendiente} other{{count} transacciones pendientes}}'**
  String pendingTransactions(int count);

  /// No description provided for @totalPending.
  ///
  /// In es, this message translates to:
  /// **'Total pendiente'**
  String get totalPending;

  /// No description provided for @previousMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes Anterior'**
  String get previousMonth;

  /// No description provided for @recurrents.
  ///
  /// In es, this message translates to:
  /// **'Recurrentes'**
  String get recurrents;

  /// No description provided for @oneTimeDebts.
  ///
  /// In es, this message translates to:
  /// **'Puntuales'**
  String get oneTimeDebts;

  /// No description provided for @urgent.
  ///
  /// In es, this message translates to:
  /// **'URGENTE'**
  String get urgent;

  /// No description provided for @resolve.
  ///
  /// In es, this message translates to:
  /// **'Resolver'**
  String get resolve;

  /// No description provided for @pay.
  ///
  /// In es, this message translates to:
  /// **'Pagar'**
  String get pay;

  /// No description provided for @newMovementTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo'**
  String get newMovementTitle;

  /// No description provided for @expenseNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: Cena con amigos...'**
  String get expenseNameHint;

  /// No description provided for @categoryAiTag.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get categoryAiTag;

  /// No description provided for @valueLabel.
  ///
  /// In es, this message translates to:
  /// **'Valor'**
  String get valueLabel;

  /// No description provided for @directExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto Directo'**
  String get directExpense;

  /// No description provided for @oneTimeDebtLabel.
  ///
  /// In es, this message translates to:
  /// **'Deuda Puntual'**
  String get oneTimeDebtLabel;

  /// No description provided for @saveExpense.
  ///
  /// In es, this message translates to:
  /// **'Guardar Gasto'**
  String get saveExpense;

  /// No description provided for @saveIncome.
  ///
  /// In es, this message translates to:
  /// **'Guardar Ingreso'**
  String get saveIncome;

  /// No description provided for @searchByName.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre...'**
  String get searchByName;

  /// No description provided for @searchByNameCategory.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre, categoría...'**
  String get searchByNameCategory;

  /// No description provided for @dateRange.
  ///
  /// In es, this message translates to:
  /// **'Rango de fechas'**
  String get dateRange;

  /// No description provided for @matches.
  ///
  /// In es, this message translates to:
  /// **'Coincidencias'**
  String get matches;

  /// No description provided for @customRange.
  ///
  /// In es, this message translates to:
  /// **'Rango personalizado'**
  String get customRange;

  /// No description provided for @financialSummary.
  ///
  /// In es, this message translates to:
  /// **'Resumen Financiero'**
  String get financialSummary;

  /// No description provided for @netSavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorro Neto'**
  String get netSavings;

  /// No description provided for @evolution.
  ///
  /// In es, this message translates to:
  /// **'Evolución'**
  String get evolution;

  /// No description provided for @distribution.
  ///
  /// In es, this message translates to:
  /// **'Distribución'**
  String get distribution;

  /// No description provided for @noData.
  ///
  /// In es, this message translates to:
  /// **'Sin datos'**
  String get noData;

  /// No description provided for @usedBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo Utilizado'**
  String get usedBalance;

  /// No description provided for @creditLimit.
  ///
  /// In es, this message translates to:
  /// **'Límite de Crédito'**
  String get creditLimit;

  /// No description provided for @nextPayment.
  ///
  /// In es, this message translates to:
  /// **'Próximo Pago'**
  String get nextPayment;

  /// No description provided for @billingClose.
  ///
  /// In es, this message translates to:
  /// **'Cierre Facturación'**
  String get billingClose;

  /// No description provided for @premiumCard.
  ///
  /// In es, this message translates to:
  /// **'PREMIUM CARD'**
  String get premiumCard;

  /// No description provided for @minimumLabel.
  ///
  /// In es, this message translates to:
  /// **'Mínimo'**
  String get minimumLabel;

  /// No description provided for @estimatedMonthlyTotal.
  ///
  /// In es, this message translates to:
  /// **'Total mensual estimado'**
  String get estimatedMonthlyTotal;

  /// No description provided for @upcomingCharges.
  ///
  /// In es, this message translates to:
  /// **'Próximos Cobros'**
  String get upcomingCharges;

  /// No description provided for @recurringExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto Recurrente'**
  String get recurringExpense;

  /// No description provided for @recurringDebt.
  ///
  /// In es, this message translates to:
  /// **'Deuda Recurrente'**
  String get recurringDebt;

  /// No description provided for @scheduleLabel.
  ///
  /// In es, this message translates to:
  /// **'Programación'**
  String get scheduleLabel;

  /// No description provided for @frequency.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia'**
  String get frequency;

  /// No description provided for @monthly.
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get monthly;

  /// No description provided for @chargeDay.
  ///
  /// In es, this message translates to:
  /// **'Día de Cobro'**
  String get chargeDay;

  /// No description provided for @saveRecurring.
  ///
  /// In es, this message translates to:
  /// **'Guardar Recurrente'**
  String get saveRecurring;

  /// No description provided for @detailsLabel.
  ///
  /// In es, this message translates to:
  /// **'Detalles'**
  String get detailsLabel;

  /// No description provided for @activeStatus.
  ///
  /// In es, this message translates to:
  /// **'ACTIVO'**
  String get activeStatus;

  /// No description provided for @pendingStatus.
  ///
  /// In es, this message translates to:
  /// **'PENDIENTE'**
  String get pendingStatus;

  /// No description provided for @processSelected.
  ///
  /// In es, this message translates to:
  /// **'Procesar Seleccionados'**
  String get processSelected;

  /// No description provided for @cardChip.
  ///
  /// In es, this message translates to:
  /// **'TARJETA'**
  String get cardChip;

  /// No description provided for @categoryLabel.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get categoryLabel;

  /// No description provided for @yearLabel.
  ///
  /// In es, this message translates to:
  /// **'AÑO'**
  String get yearLabel;

  /// No description provided for @themeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get themeLabel;

  /// No description provided for @visualAspect.
  ///
  /// In es, this message translates to:
  /// **'Aspecto Visual'**
  String get visualAspect;

  /// No description provided for @linkedDevices.
  ///
  /// In es, this message translates to:
  /// **'Dispositivos Vinculados'**
  String get linkedDevices;

  /// No description provided for @today.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get yesterday;

  /// No description provided for @noName.
  ///
  /// In es, this message translates to:
  /// **'Sin nombre'**
  String get noName;

  /// No description provided for @advancedSearch.
  ///
  /// In es, this message translates to:
  /// **'Búsqueda avanzada'**
  String get advancedSearch;

  /// No description provided for @cardHolder.
  ///
  /// In es, this message translates to:
  /// **'Titular'**
  String get cardHolder;

  /// No description provided for @days.
  ///
  /// In es, this message translates to:
  /// **'días'**
  String get days;

  /// No description provided for @available.
  ///
  /// In es, this message translates to:
  /// **'Disponible'**
  String get available;

  /// No description provided for @navManagement.
  ///
  /// In es, this message translates to:
  /// **'Gestión'**
  String get navManagement;

  /// No description provided for @autoClassificationSection.
  ///
  /// In es, this message translates to:
  /// **'Clasificación automática'**
  String get autoClassificationSection;

  /// No description provided for @autoClassificationDescription.
  ///
  /// In es, this message translates to:
  /// **'Cuando corriges manualmente una categoría o un nombre sugerido, la app lo recuerda para la próxima vez.'**
  String get autoClassificationDescription;

  /// No description provided for @learnedCorrectionsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} correcciones aprendidas'**
  String learnedCorrectionsCount(int count);

  /// No description provided for @clearLearnedData.
  ///
  /// In es, this message translates to:
  /// **'Borrar aprendizaje'**
  String get clearLearnedData;

  /// No description provided for @clearLearnedDataConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar todo lo aprendido?'**
  String get clearLearnedDataConfirmTitle;

  /// No description provided for @clearLearnedDataConfirmContent.
  ///
  /// In es, this message translates to:
  /// **'Se perderán todas las correcciones de categorías y nombres que la app ha aprendido. Esta acción no se puede deshacer.'**
  String get clearLearnedDataConfirmContent;

  /// No description provided for @learnedDataCleared.
  ///
  /// In es, this message translates to:
  /// **'Aprendizaje borrado correctamente'**
  String get learnedDataCleared;

  /// No description provided for @viewLearnedRules.
  ///
  /// In es, this message translates to:
  /// **'Ver lo aprendido'**
  String get viewLearnedRules;

  /// No description provided for @learnedRulesTitle.
  ///
  /// In es, this message translates to:
  /// **'Lo aprendido'**
  String get learnedRulesTitle;

  /// No description provided for @learnedTagsSection.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get learnedTagsSection;

  /// No description provided for @learnedNamesSection.
  ///
  /// In es, this message translates to:
  /// **'Nombres'**
  String get learnedNamesSection;

  /// No description provided for @learnedRulesEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay correcciones aprendidas. Corrige el nombre o la categoría de un movimiento y aparecerá aquí.'**
  String get learnedRulesEmpty;

  /// No description provided for @learnedRuleDeleted.
  ///
  /// In es, this message translates to:
  /// **'Regla eliminada'**
  String get learnedRuleDeleted;

  /// No description provided for @learnedRuleAlternatives.
  ///
  /// In es, this message translates to:
  /// **'También elegido: {options}'**
  String learnedRuleAlternatives(String options);

  /// No description provided for @noMovementsThisMonth.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay movimientos este mes.'**
  String get noMovementsThisMonth;

  /// No description provided for @addFirstMovement.
  ///
  /// In es, this message translates to:
  /// **'Añadir movimiento'**
  String get addFirstMovement;

  /// No description provided for @dailyAllowance.
  ///
  /// In es, this message translates to:
  /// **'{amount}/día {days, plural, =1{para el último día del mes} other{para los próximos {days} días}}'**
  String dailyAllowance(String amount, int days);

  /// No description provided for @overspentThisMonth.
  ///
  /// In es, this message translates to:
  /// **'Este mes has gastado más de lo que has ingresado'**
  String get overspentThisMonth;

  /// No description provided for @setUpCard.
  ///
  /// In es, this message translates to:
  /// **'Configurar tarjeta'**
  String get setUpCard;

  /// No description provided for @payDebtConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Marcar como pagada?'**
  String get payDebtConfirmTitle;

  /// No description provided for @payDebtConfirmBody.
  ///
  /// In es, this message translates to:
  /// **'Se creará un gasto de {amount} por «{description}».'**
  String payDebtConfirmBody(String amount, String description);

  /// No description provided for @creditCardStopSearching.
  ///
  /// In es, this message translates to:
  /// **'Dejar de buscar'**
  String get creditCardStopSearching;

  /// No description provided for @creditCardStopSearchingDescription.
  ///
  /// In es, this message translates to:
  /// **'Pausa la lectura de notificaciones de la tarjeta de crédito. Las apps configuradas se conservan.'**
  String get creditCardStopSearchingDescription;

  /// No description provided for @creditCardPauseWeeklySummary.
  ///
  /// In es, this message translates to:
  /// **'Pausar resumen semanal'**
  String get creditCardPauseWeeklySummary;

  /// No description provided for @creditCardPauseWeeklySummaryDescription.
  ///
  /// In es, this message translates to:
  /// **'No envía la notificación de los domingos con el límite restante de la tarjeta.'**
  String get creditCardPauseWeeklySummaryDescription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
