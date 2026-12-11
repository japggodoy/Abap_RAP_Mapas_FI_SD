@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AbapCatalog.sqlViewName: 'ZV_JY_MAPA_IMOB'

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'CDS Interface - Imobilizado -ACDOCA ANLA ANLB ANLC'

@Metadata.ignorePropagatedAnnotations: true

define root view ZI_JY_MAPA_IMOB
  as select from acdoca as ac

  association [1] to anla as _la on  ac.rbukrs = _la.bukrs
                                 and ac.anln1  = _la.anln1
                                 and ac.anln2  = _la.anln2

  association [1..*] to anlb as _lb on  ac.rbukrs = _lb.bukrs
                                 and ac.anln1  = _lb.anln1
                                 and ac.anln2  = _lb.anln2
                                 and ac.afabe  = _lb.afabe
                                 and ac.gjahr  = _lb.vyear

  association [1..*] to anlc as _lc on  ac.rbukrs = _lc.bukrs
                                 and ac.anln1  = _lc.anln1
                                 and ac.anln2  = _lc.anln2
                                 and ac.gjahr  = _lc.gjahr
                                 and ac.afabe  = _lc.afabe

{

      @UI.lineItem: [ { position: 10, label: 'Empresa' } ]
      @UI.selectionField: [ { position: 10 } ]
  key ac.rbukrs,

      @UI.lineItem: [ { position: 20, label: 'Imobilizado' } ]
      @UI.selectionField: [ { position: 20 } ]
  key ac.anln1,

      @UI.lineItem: [ { position: 30, label: 'Classe' } ]
      @UI.selectionField: [ { position: 30 } ]
  key ac.anlkl,

      @UI.lineItem: [ { position: 40, label: 'Exercício' } ]
      @UI.selectionField: [ { position: 40 } ]
  key ac.gjahr,

      @UI.lineItem: [ { position: 50, label: 'Período' } ]
      @UI.selectionField: [ { position: 50 } ]
  key ac.poper,

      @UI.lineItem: [ { position: 60, label: 'Dt Referência' } ]
      @UI.selectionField: [ { position: 60 } ]
  key ac.bldat,

      @UI.lineItem: [ { position: 70, label: 'Conta' } ]
      @UI.selectionField: [ { position: 70 } ]
  key ac.racct,

      @UI.lineItem: [ { position: 80, label: 'Área Deprec' } ]
  key ac.afabe,

      @UI.lineItem: [ { position: 90, label: 'Ledger' } ]
  key ac.rldnr,

      @UI.lineItem: [ { position: 100, label: 'Idioma' } ]
  key _la.spras,

      ac.anln2,
      ac.docln,
      _la.txt50,
      _la.aktiv,
      _lb.adatu,
      _lb.bdatu,
      _lb.ndjar,
      //                    @Semantics.amount.currencyCode : 'ac.rtcur'
      _lc.kansw,
      ac.rtcur,
      _lc.aufwv,
      _lc.ndabj,
      _lc.knafa,
      _lc.kaufn,
      _lc.aufnm,
      _lc.nafap,
      _lc.nafav,
      _lc.nafal,
      _lc.aufnv,

      /* Associations */
      _la,
      _lb,
      _lc
}


// where ac.rldnr  = '0L'
// and _la.spras = $session.system_language
// and ac.afabe  = '01'

/*temporário para teste
and ac.gjahr  = '2025'
and ac.anln1  = '000010000002'
/*temporário para teste */
