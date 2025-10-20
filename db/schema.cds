namespace sap.capire.spacefarer;

/*
* Spacefarers 
*/
entity Spacefarers {
    key ID: String;
    firstName: String;
    lastName: String;
    stardust: Integer;
    nav_skill: String;
    origin: String;
    suit_color: String;
    position: Association to Position;
    department: Association to Departments;
}

entity Departments {
    key ID: String;
    name: String;
    location: String;
    employees: Association to many Spacefarers on employees.department = $self;
    positions: Association to many Position on positions.department = $self;
}

entity Position {
    key ID: String;        
    title: String;
    employee: Association to Spacefarers;
    department: Association to Departments;
}