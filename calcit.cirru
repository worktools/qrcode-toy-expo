
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ []
      :type-slots $ {}
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'BarcodeEvent $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait BarcodeEvent (:data 'String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'BarcodeResults $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait BarcodeResults (:length 'Number) (:first 'app.comp.container/BarcodeEvent)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
            :names $ {} $ :first |0
          :schema $ quote Trait
        'DraftPluginImpl $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl DraftPluginState DraftPluginOps
            .render $ fn (self)
              match self $
                :draft-plugin node draft visibility
                , node
            .show $ fn (self)
              match self $
                :draft-plugin node draft visibility
                .set! visibility true
            .hide $ fn (self)
              match self $
                :draft-plugin node draft visibility
                .set! visibility false
            .get $ fn (self)
              match self $
                :draft-plugin node draft visibility
                .deref draft
          :examples $ []
          :schema $ quote Impl
        'DraftPluginOps $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait DraftPluginOps
            .render $ Fn app.comp.container/DraftPluginState $ -> JsObject
            .show $ Fn app.comp.container/DraftPluginState $ -> Unit
            .hide $ Fn app.comp.container/DraftPluginState $ -> Unit
            .get $ Fn app.comp.container/DraftPluginState $ -> String
          :examples $ []
          :schema $ quote Trait
        'DraftPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum DraftPluginState (:impls DraftPluginOps)
            :draft-plugin JsObject (app.core/AtomState String) (app.core/AtomState Bool)
          :examples $ []
          :schema $ quote EnumDef
        'ImageAsset $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait ImageAsset (:uri 'String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'ImagePickerHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait ImagePickerHost
            .launch! $ Fn ImagePickerHost JsObject $ -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :launch! |launchImageLibraryAsync
          :schema $ quote Trait
        'ImagePickerResult $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait ImagePickerResult (:canceled 'Bool)
            :assets $ JsNullish JsArray
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'PermissionStatus $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait PermissionStatus (:status 'String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'PlatformHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait PlatformHost (:OS 'String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'ToastHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait ToastHost (:SHORT 'Number)
            .show $ Fn app.comp.container/ToastHost String Number $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-container (props e)
            let
                *permission $ use-atom false
                *show-scan $ use-atom false
                *result $ use-atom $ assert-type None (Option String)
                draft-plugin $ use-draft-plugin $ fn (content)
                  .set! *result $ Some content
              React/useEffect
                fn () $ let
                    get-permissions $ fn ()
                      fn-type $ Fn (-> Unit) (:features :js-ffi) (:async)
                      let
                          status $ js-cast
                            calcit.js/js-await $ .!requestPermissionsAsync BarCodeScanner
                            , 'app.comp.container/PermissionStatus
                        .set! *permission $ = (.-status status) |granted
                  get-permissions
                  , &unit
                calcit.js/js-array
              <><>
                <> StatusBar $ js{} $ :style |light
                comp-scan *show-scan $ fn (content)
                  fn-type $ Fn String (-> Unit) (:features :js-ffi)
                  let
                      c $ .trim content
                    .set! *result $ Some c
                if
                  not $ .deref *show-scan
                  <> View
                    js{} $ :style $ js{} (:paddingTop 40) (:paddingLeft 20) (:backgroundColor |#eee) (:height |100%)
                    <> View (js{})
                      text-element Text
                        js{} $ :style $ js{} (:fontFamily |monospace) (:marginBottom 12)
                        str "|Scan result: " $ match (.deref *result)
                          (:some text)
                            decode-map-as (js/JSON.stringify text) String
                          (:none) |null
                    <> View
                      js{} $ :style $ js{} (:flexDirection |row) (:gap 8)
                      if (.deref *permission)
                        <> Button $ js{} (:title |Scan)
                          :onPress $ fn (e)
                            fn-type $ Fn (JsNullish JsObject) (-> Unit) (:features :js-ffi)
                            .swap! *show-scan not
                        text-element Text (js{})
                          str-spaced "|No permission" $ .deref *permission
                      <> Button $ js{} (:title |File)
                        :onPress $ fn (e)
                          fn-type $ Fn (JsNullish JsObject) (-> Unit) (:features :js-ffi) (:async)
                          let
                              result $ js-cast
                                calcit.js/js-await $ .launch! (js-cast native-host app.comp.container/ImagePickerHost)
                                  js{} (:allowsEditing true) (:quality 1)
                                , 'app.comp.container/ImagePickerResult
                            if (.-canceled result)
                              when
                                =
                                  .-OS $ js-cast Platform 'app.comp.container/PlatformHost
                                  , |android
                                let
                                    toast $ js-cast ToastAndroid 'app.comp.container/ToastHost
                                  .!show toast "|cancelled by user" $ .-SHORT toast
                                , &unit
                              let
                                  assets $ .-assets result
                                if (js-present? assets)
                                  let
                                      asset $ js-cast (.-0 assets) 'app.comp.container/ImageAsset
                                      results $ js-cast
                                        calcit.js/js-await $ .!scanFromURLAsync BarCodeScanner $ .-uri asset
                                        , 'app.comp.container/BarcodeResults
                                    if
                                      > (.-length results) 0
                                      .set! *result $ Some $ read-barcode-data (.-first results)
                            , &unit
                      <> Button $ js{} (:title |Text)
                        :onPress $ fn (e)
                          fn-type $ Fn (JsNullish JsObject) (-> Unit) (:features :js-ffi)
                          .show draft-plugin
                    let
                        content $ .unwrap-or (.deref *result) |
                      if
                        not $ blank? content
                        <> View
                          js{} $ :style $ js{} (:marginTop 16)
                          <> QRCode $ js{} (:value content) (:size 320)
                        , js/null
                    .render draft-plugin
                  , js/null
          :examples $ []
          :schema $ quote $ Fn JsObject (JsNullish JsObject) (-> JsObject) (:features :js-ffi)
        'comp-scan $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-scan (*show-scan on-scan)
            <> Modal
              js{} (:animationType |fade) (:transparent true)
                :visible $ .deref *show-scan
                :onRequestClose $ fn () $ .set! *show-scan false
              <> BarCodeScanner $ js{}
                :onBarCodeScanned $ fn (info)
                  fn-type $ Fn BarcodeEvent (-> Unit) (:features :js-ffi)
                  js/console.log |Scaned info
                  .set! *show-scan false
                  on-scan $ read-barcode-data info
                :style $ js{} (:width |100%) (:height |100%) (:backgroundColor "|hsla(0,0%,0%,0.7)")
              <> Pressable
                js{}
                  :style $ js{} (:backgroundColor |#555) (:color |#fff) (:justifyContent |center) (:alignItems |center) (:width 80) (:height 40) (:position |absolute) (:top 40) (:right 20)
                  :onPress $ fn (e)
                    fn-type $ Fn (JsNullish JsObject) (-> Unit) (:features :js-ffi)
                    .set! *show-scan false
                text-element Text
                  js{} $ :style $ js{} (:color |#fff)
                  , |Close
          :examples $ []
          :schema $ quote $ Fn (app.core/AtomState Bool)
            Fn String $ -> Unit
            -> JsObject
            :features :js-ffi
        'read-barcode-data $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-barcode-data (event)
            .-data $ js-cast event 'app.comp.container/BarcodeEvent
          :examples $ []
          :schema $ quote $ Fn BarcodeEvent (-> String) (:features :js-ffi)
        'use-draft-plugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn use-draft-plugin (on-submit)
            let
                *draft $ use-atom |
                *show? $ use-atom false
                node $ <> Modal
                  js{}
                    :visible $ .deref *show?
                    :onRequestClose $ fn () $ .set! *show? false
                    :animationType |fade
                    :transparent true
                  <> View
                    js{} $ :style $ js{} (:justifyContent |center) (:alignItems |center) (:flex 1) (:backgroundColor "|hsla(0,0%,0%,0.6)")
                    <> View
                      js{} $ :style $ js{} (:marginTop 8) (:flexDirection |column) (:gap 8) (:backgroundColor |#fff) (:borderWidth 1) (:padding 8) (:borderRadius 8)
                      <> TextInput $ js{}
                        :value $ .deref *draft
                        :style $ js{} (:borderWidth 1) (:width 260) (:paddingHorizontal 8)
                        :placeholder "|raw text"
                        :onChangeText $ fn (raw)
                          fn-type $ Fn String (-> Unit) (:features :js-ffi)
                          let
                              t $ decode-map-as raw 'String
                            ; js/console.log |Change t
                            .set! *draft t
                      <> View
                        js{} $ :style $ js{}
                          :style $ js{} (:flexDirection :row) (:justifyContent |space-between) (:gap 8)
                        <> View $ js{}
                        <> View
                          js{} $ :style $ js{}
                          <> Button $ js{} (:title |Submit)
                            :onPress $ fn (e)
                              fn-type $ Fn (JsNullish JsObject) (-> Unit) (:features :js-ffi)
                              on-submit $ .deref *draft
                              .set! *show? false
              DraftPluginState :draft-plugin node *draft *show?
          :examples $ []
          :schema $ quote $ Fn
            Fn String $ -> Unit
            -> DraftPluginState
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require (|react :as React)
            |react-native :refer $ View Modal Button ToastAndroid Text StyleSheet ScrollView SafeAreaView Pressable TextInput Platform
            |expo-barcode-scanner :refer $ BarCodeScanner
            app.core :refer $ <> <><> text-element use-atom js{} js[]
            |react-native-qrcode-svg :default QRCode
            |expo-status-bar :refer $ StatusBar
            |../native-adapter.mjs :default native-host
    'app.core $ %{} 'FileEntry
      :defs $ {}
        '<> $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro <> (component props & children)
            if (empty? children)
              quasiquote $ app.core/create-element ~component ~props $ assert-type ([]) (List JsObject)
              quasiquote $ app.core/create-element ~component ~props $ [] ~@children
          :examples $ []
          :schema $ quote $ Macro Syntax Syntax (& Syntax)
            -> $ Expr Dynamic
        '<><> $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro <><> (& args)
            if (empty? args)
              quasiquote $ app.core/create-fragment $ assert-type ([])
                List $ JsNullish JsObject
              quasiquote $ app.core/create-fragment $ [] ~@args
          :examples $ []
          :schema $ quote $ Macro (& Syntax)
            -> $ Expr Dynamic
        'AtomState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum AtomState (:generics T) (:impls HookAtomOps)
            :atom (Ref T)
              Fn T $ -> Unit
          :examples $ []
          :schema $ quote EnumDef
        'HookAtomImpl $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl AtomState HookAtomOps
            .deref $ fn (self)
              fn-type $ Fn (AtomState T) (-> T) (:generics T)
              match self $
                :atom cell setter
                , @cell
            .set! $ fn (self value)
              fn-type $ Fn (AtomState T) T (-> Unit) (:generics T)
              match self $
                :atom cell setter
                do (reset! cell value) (setter value)
            .swap! $ fn (self transform)
              fn-type $ Fn (AtomState T)
                Fn T $ -> T
                -> Unit
                :generics T
              match self $
                :atom cell setter
                let
                    value $ transform @cell
                  reset! cell value
                  setter value
          :examples $ []
          :schema $ quote Impl
        'HookAtomOps $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait HookAtomOps
            .deref $ Fn (app.core/AtomState T) (-> T) (:generics T)
            .set! $ Fn (app.core/AtomState T) T (-> Unit) (:generics T)
            .swap! $ Fn (app.core/AtomState T)
              Fn T $ -> T
              -> Unit
              :generics T
          :examples $ []
          :schema $ quote Trait
        'ReactHooksHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait ReactHooksHost
            .use-cell $ Fn app.core/ReactHooksHost (Ref T)
              -> $ Ref T
              :generics T
            .use-setter $ Fn app.core/ReactHooksHost T
              -> $ Fn T $ -> Unit
              :generics T
            .element $ Fn app.core/ReactHooksHost C P (List Child) (-> JsObject) (:generics C P Child)
            .fragment $ Fn app.core/ReactHooksHost
              List $ JsNullish JsObject
              -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'create-element $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn create-element (component props children)
            fn-type $ Fn C P (List Child) (-> JsObject) (:generics C P Child) (:features :js-ffi)
            let
                host $ js-cast hooks $ quote app.core/ReactHooksHost
              .element host component props children
          :examples $ []
        'create-fragment $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn create-fragment (children)
            fn-type $ Fn
              List $ JsNullish JsObject
              -> JsObject
              :features :js-ffi
            let
                host $ js-cast hooks $ quote app.core/ReactHooksHost
              .fragment host children
          :examples $ []
        'js{} $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro js{} (& args)
            quasiquote $ js-object $ ~@ args
          :examples $ []
          :schema $ quote $ Macro (& Syntax)
            -> $ Expr JsObject
        'text-element $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn text-element (component props text)
            let
                host $ js-cast hooks 'app.core/ReactHooksHost
              .element host component props $ [] text
          :examples $ []
          :schema $ quote $ Fn C P String (-> JsObject) (:generics C P) (:features :js-ffi)
        'use-atom $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn use-atom (value)
            let
                host $ js-cast hooks 'app.core/ReactHooksHost
                cell $ .use-cell host $ ref value
                setter $ .use-setter host value
              AtomState :atom cell setter
          :examples $ []
          :schema $ quote $ Fn T
            -> $ AtomState T
            :generics T
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.core
          :require $ |../hooks.mjs :default hooks
    'app.main $ %{} 'FileEntry
      :defs $ {}
        'NativeHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait NativeHost
            .register! $ Fn NativeHost
              Fn JsObject (JsNullish JsObject) (-> JsObject) (:features :js-ffi)
              -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :register! |registerRootComponent
          :schema $ quote Trait
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            let
                host $ js-cast native-host app.main/NativeHost
              host .register! comp-container
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! () &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            app.comp.container :refer $ comp-container
            |../native-adapter.mjs :default native-host
