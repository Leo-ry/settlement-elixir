Erlang - Elixir - Ecto Schema
=============

Ecto Schema 란?
-------------

- Ecto Schema는 엘릭서 코드(Struct, 일종의 데이터 묶음)와 데이터베이스 테이블을 연결해주는 '청사진' 또는 '설계도'
    1. 매핑(Mapping): "이 엘릭서 Struct 는 데이터베이스의 A 테이블에 해당합니다" 라고 알려줌
    2. 필드(Fields): "이 엘릭서 Field 는 id, 이름, 금액 같은 데이터 조각들이 있고, 각각은 숫자 혹은 문자열 타입입니다." 라고 데이터 형태와 타입을 정의
    3. 관계(Assosiations): "하나의 User는 여러 개의 Settlement를 가질 수 있습니다" 처럼 데이터베이스의 테이블 간의 관계를 정의

-  Ecto Schema와 ORM 의 Entity?
    Ecto schema 와 ORM 의 Entity 는 데이터베이스의 형태를 프로그래밍으로 추상화하여 상호작용한다는 점에 있어서 유사점이 있지만, 중요한 차이점이 있다
    
    ORM Entity: Entity는 데이터뿐만 아니라 데이터에 관련된 행동(behavior)이나 비즈니스 로직까지 포함한다. 
    예시) User Entity 에서는 user.of() -> 객체생성, user.modifyPassword() -> 비밀번호 변경 등의 메서드 등으로 행위를 가질수 있다.
    
    Ecto schema (데이터 매퍼 방식): Ecto Schema 는 데이터 매퍼(DataMapper)에 가깝다.
        - Ecto Schema는 주로 데이터의 정의와 관계에만 집중
        - 스키마는 그 자체로 수동적인 데이터구조 (Elixir의 Struct) 일뿐, 비즈니스 로직은 포함하지않는다.
        - 비즈니스 로직은 Chageset이나 컨텍스트(Context) 모듈과 같은 다른 곳에서 처리하도록 권장됩니다. 함수형 프로그래밍 패러다임에 집중되어있으며, '관심사 분리' 를 명확하게 한다.
        