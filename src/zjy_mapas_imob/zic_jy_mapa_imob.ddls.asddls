@AbapCatalog.sqlViewName: 'ZVC_JY_MAPA_IMOB'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'chama CDS ZI_JY_MAPA_IMOB sem fitros'
@Metadata.ignorePropagatedAnnotations: true

define root view ZIC_JY_MAPA_IMOB
  as select from ZI_JY_MAPA_IMOB

{

       @UI.lineItem: [
         { type: #FOR_ACTION,
           dataAction: 'gerarPDF',
           label: 'Gerar PDF',
           invocationGrouping: #CHANGE_SET },

       { position: 10, label: 'Empresa' } ]
       @UI.selectionField: [ { position: 10 } ]
  key  rbukrs,

       @UI.lineItem: [ { position: 20, label: 'Imobilizado' } ]
       @UI.selectionField: [ { position: 20 } ]
  key  anln1,

       @UI.lineItem: [ { position: 30, label: 'Classe' } ]
       @UI.selectionField: [ { position: 30 } ]
  key  anlkl,

       @UI.lineItem: [ { position: 40, label: 'Exercício' } ]
       @UI.selectionField: [ { position: 40 } ]
  key  gjahr,

       @UI.lineItem: [ { position: 50, label: 'Período' } ]
       @UI.selectionField: [ { position: 50 } ]
  key  poper,

       @UI.lineItem: [ { position: 60, label: 'Data Ref.' } ]
       @UI.selectionField: [ { position: 60 } ]
  key  bldat,

       @UI.lineItem: [ { position: 70, label: 'Conta' } ]
       @UI.selectionField: [ { position: 70 } ]
  key  racct,

  key  anln2,
  key  docln,
  key  rldnr,
       afabe,
       spras,
       txt50,
       aktiv,
       adatu,
       bdatu,
       ndjar,
       kansw,
       aufwv,
       ndabj,
       knafa,
       kaufn,
       aufnm,
       nafap,
       nafav,
       nafal,
       aufnv
       
       /* Associations 
       _la,
       _lb,
       _lc */
}
