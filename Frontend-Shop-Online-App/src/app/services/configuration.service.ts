import {Injectable} from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class ConfigurationService {

  constructor() {
  }

  public footerConfig() {
    return {
      author: 'Poenari Ionela Monica',
      group: 'JavaRemoteRo78',
      projectTitle: '_______'
    }
  }

}
