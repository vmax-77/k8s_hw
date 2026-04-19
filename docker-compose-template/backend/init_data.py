from base import SessionLocal, User, Base, engine
import os

def init_db():
    Base.metadata.create_all(bind=engine)
    
    db = SessionLocal()
    
    try:
        if db.query(User).count() == 0:
            users = [
                User(login='pavel', email='a@gmail.com', hashed_password='hash'),
                User(login='yura', email='b@gmail.com', hashed_password='hash')
            ]
            for user in users:
                db.add(user)
            db.commit()
            print("Тестовые пользователи добавлены")
        else:
            print("Пользователи уже существуют")
    except Exception as e:
        print(f"Ошибка: {e}")
        db.rollback()
    finally:
        db.close()

if __name__ == "__main__":
    print("Запуск init container...")
    init_db()