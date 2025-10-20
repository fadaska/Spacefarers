using {sap.capire.spacefarer as sf} from '../db/schema';

service SpacefarerService {
    entity Spacefarers as projection on sf.Spacefarers;

    @readonly
    entity Departments as projection on sf.Departments;

    @readonly
    entity Position as projection on sf.Position;
};
annotate SpacefarerService with @(requires: 'app-user');

service AdminService {
    
    entity Spacefarers as projection on sf.Spacefarers;

    entity Departments as projection on sf.Departments;

    entity Position as projection on sf.Position;

}
annotate AdminService with @(requires: 'app-admin');

annotate SpacefarerService.Spacefarers with @odata.draft.enabled; 