const cds = require('@sap/cds');
const req = require('express/lib/request');

class SpacefarerService extends cds.ApplicationService {
  /** Registering custom event handlers */
  init() {
    this.before("CREATE", "Spacefarers", (req) => this.createSF(req.data));
    this.after("CREATE", "Spacefarers", (req) => this.afterLaunch(req.data));
    this.before("READ", "Spacefarers", (req) => this.planetCheck(req));

    return super.init();
  }

  createSF(data) {
    let stardust = data.stardust;
    let navSkill = data.nav_skill;

    if(stardust < 200){
        data.stardust = 200
        console.log("The spacefarer did not have a sufficient stardust collection. The Galaxis Operations Inc. would like everyone to start there journey safely, therefore we grant the spacefarer x dust")
      }
    
    if(navSkill === "Novice"){
      console.log("You are a Novice traveller. Be extra careful out there.")
    }
  }

  /** Custom Validation */
  async afterLaunch (req) {

  }

  planetCheck(req){
    //const userPlanet = req.data.origin;
    const userPlanet = "Andar Prime";
    if(!userPlanet){
      throw new Error('User planet not found');
    }
    req.query.where({origin:userPlanet})
  }

}
module.exports = { SpacefarerService }
