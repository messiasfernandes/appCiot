object FormPrincipal: TFormPrincipal
  Left = 0
  Top = 0
  Caption = 'CiotApp'
  ClientHeight = 483
  ClientWidth = 707
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Memo1: TMemo
    Left = 40
    Top = 168
    Width = 305
    Height = 193
    Lines.Strings = (
      'Memo1')
    TabOrder = 0
  end
  object Button2: TButton
    Left = 40
    Top = 56
    Width = 241
    Height = 81
    Caption = '2-Enviar Ciote'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = Button2Click
  end
  object Memo2: TMemo
    Left = 351
    Top = 168
    Width = 305
    Height = 193
    Lines.Strings = (
      'Memo1')
    TabOrder = 2
  end
end
