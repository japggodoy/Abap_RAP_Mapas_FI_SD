@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projectio View – Mapa Depreciação'
@Metadata.ignorePropagatedAnnotations: true

@UI.headerInfo: {
    typeName: 'MAPA Amortizações',
    typeNamePlural: 'MAPA Amortização',
    title: { type: #STANDARD, value: 'anln1'  } }

@Metadata.allowExtensions: true
@ObjectModel.query.implementedBy: 'ABAP:ZCL_RAP_QUERY_SELECT'
define root view entity ZI_JY_C_MAPA_IMOB
  provider contract transactional_query
  as projection on ZI_JY_MAPA_IMOB

{
      @UI.lineItem: [ { position: 1, type: #FOR_ACTION, dataAction: 'gerarPDF', label: 'Gerar PDF' },
      
                      { position: 10, label: 'Empresa' } ]
      @UI.selectionField: [ { position: 10 } ]
  key rbukrs,

      @UI.lineItem: [ { position: 20, label: 'Imobilizado' } ]
      @UI.selectionField: [ { position: 20 } ]
  key anln1,

      @UI.lineItem: [ { position: 30, label: 'Classe' } ]
      @UI.selectionField: [ { position: 30 } ]
  key anlkl,

      @UI.lineItem: [ { position: 40, label: 'Exercício' } ]
      @UI.selectionField: [ { position: 40 } ]
  key gjahr,
      @UI.lineItem: [ { position: 50, label: 'Período' } ]
      @UI.selectionField: [ { position: 50 } ]
  key poper,

      @UI.lineItem: [ { position: 60, label: 'Dt Referência' } ]
      @UI.selectionField: [ { position: 60 } ]
  key bldat,

      @UI.lineItem: [ { position: 70, label: 'Conta' } ]
      @UI.selectionField: [ { position: 70 } ]
  key racct,

      @UI.lineItem: [ { position: 80, label: 'Área Deprec' } ]
  key afabe,

      @UI.lineItem: [ { position: 90, label: 'Ledger' } ]
  key rldnr,

      @UI.lineItem: [ { position: 100, label: 'Idioma' } ]
  key spras,

      @UI.lineItem: [ { position: 110, label: 'Texto' } ]
      txt50,

      anln2,
      docln,
      aktiv,
      adatu,
      bdatu,
      ndjar,
      @Semantics.amount.currencyCode : 'rtcur'
      kansw,
      rtcur,
      @Semantics.amount.currencyCode : 'rtcur'
      aufwv,
      ndabj,
      @Semantics.amount.currencyCode : 'rtcur'
      knafa,
      @Semantics.amount.currencyCode : 'rtcur'
      kaufn,
      @Semantics.amount.currencyCode : 'rtcur'
      aufnm,
      @Semantics.amount.currencyCode : 'rtcur'
      nafap,
      @Semantics.amount.currencyCode : 'rtcur'
      nafav,
      @Semantics.amount.currencyCode : 'rtcur'
      nafal,
      @Semantics.amount.currencyCode : 'rtcur'
      aufnv,
      /* Associations */
      _la,
      _lb,
      _lc
}
