//
//  ViewController.swift
//  8_UITextField
//
//  Created by Ali Gaev on 04.06.2026.
//

import UIKit

class ViewController: UIViewController {
    
    let mailLabel: UILabel = {
        let label = UILabel()
        label.text = "email"
        label.font = .systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let passLabel: UILabel = {
        let label = UILabel()
        label.text = "pass"
        label.font = .systemFont(ofSize: 16)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let mailField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "your mail"
        textField.borderStyle = .roundedRect
        textField.clearButtonMode = .always
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        return textField
    }()
    
    let passField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "your pass"
        textField.borderStyle = .roundedRect
        textField.isSecureTextEntry = true
        textField.clearButtonMode = .whileEditing
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        return textField
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
        setUpConstraints()
    }

    func setUpUI() {
        
        mailField.delegate = self
        passField.delegate = self
        
        mailField.tag = 1
        passField.tag = 2
        
        view.addSubview(mailField)
        view.addSubview(passField)
        view.addSubview(mailLabel)
        view.addSubview(passLabel)
    }
    
    func setUpConstraints() {
        NSLayoutConstraint.activate([
            mailField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            mailField.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            mailField.widthAnchor.constraint(equalToConstant: 250),
            
            
            passField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            passField.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 80),
            passField.widthAnchor.constraint(equalToConstant: 250),
            
            mailLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            mailLabel.bottomAnchor.constraint(equalTo: mailField.topAnchor, constant: -10),
            
            passLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            passLabel.bottomAnchor.constraint(equalTo: passField.topAnchor, constant: -10)
            
        ])
    }
    
    

}

extension ViewController: UITextFieldDelegate {
    // MARK: - 1
        func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
            print("1 - textFieldShouldBeginEditing №\(textField.tag)")
            return true
        }
        
        //    - Когда вызывается: Перед тем, как текстовое поле становится активным и начинает редактирование.
        //    - Что делает: Позволяет разрешить или запретить начало редактирования.
        //    - Возвращаемое значение:
        //    - true — разрешить редактирование
        //    - false — запретить редактирование
        
        // MARK: - 2
        func textFieldDidBeginEditing(_ textField: UITextField) {
            print("2 - textFieldDidBeginEditing №\(textField.tag)")
        }
        
        //    - Когда вызывается: После того, как текстовое поле стало активным и начало редактирование.
        //    - Что делать: Используется для отслеживания начала редактирования, например, для изменения интерфейса.
        
        // MARK: - 3
        func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
            print("3 - textFieldShouldEndEditing №\(textField.tag)")
            
            if textField == passField {
                if (textField.text ?? "").count < 8 {
                    passLabel.text = "your password must be\nmore than 7 characters long"
                    passLabel.textColor = .red
                    passLabel.numberOfLines = 0
                    return false
                } else {
                    passLabel.text = "pass"
                    passLabel.textColor = .black
                    passLabel.numberOfLines = 1
                }
            }
            return true
        }
        
        //    - Когда вызывается: Перед тем, как текстовое поле заканчивает редактирование (например, пользователь уходит с поля).
        //    - Что делать: Позволяет разрешить или запретить окончание редактирования.
        //    - Возвращаемое значение:
        //    - true — разрешить завершение редактирования
        //    - false — запретить завершение редактирования
        
        // MARK: - 4
        func textFieldDidEndEditing(_ textField: UITextField) {
            print("4 - textFieldDidEndEditing №\(textField.tag)")
        }
        
        //    - Когда вызывается: После того, как текстовое поле закончилось редактирование.
        //    - Что делать: Можно использовать для обработки введённого значения.
        
        // MARK: - 5
        func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            print("5 - textField №\(textField.tag)")
            
            if textField == mailField {
                if string == "@" {
                    if (textField.text ?? "").contains("@") {
                        return false
                    }
                    textField.text = (textField.text ?? "") + "@mail.ru"
                    return false
                }
            }
            
            return true
        }
        
        //    - Когда вызывается: При каждом изменении текста в поле (ввод, удаление, вставка).
        //    - Что делать: Позволяет контролировать и фильтровать изменения текста.
        //    - Возвращаемое значение:
        //    - true — разрешить изменение текста
        //    - false — запретить изменение текста
        
        // MARK: - 6
        func textFieldShouldClear(_ textField: UITextField) -> Bool {
            print("6 - textFieldShouldClear №\(textField.tag)")
            return true
        }
        
        //    - Когда вызывается: При нажатии на кнопку очистки (крестик справа в поле).
        //    - Что делать: Позволяет разрешить или запретить очистку текста.
        //    - Возвращаемое значение:
        //    - true — разрешить очистку
        //    - false — запретить очистку
        
        // MARK: - 7
        
        func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            print("7 - textFieldShouldReturn №\(textField.tag)")
            return true
        }
        
        //    - Когда вызывается: При нажатии кнопки Return (Enter) на клавиатуре.
        //    - Что делать: Обычно используется для скрытия клавиатуры или перехода к другому полю.
        //    - Возвращаемое значение:
        //    - true — разрешить действие по умолчанию (например, закрыть клавиатуру)
        //    - false — запретить действие
}
