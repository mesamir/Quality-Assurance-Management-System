import { Component } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [RouterOutlet, CommonModule],
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.scss']   // Corrected
})
export class AppComponent {
  title = 'qams-frontend';

  // Define variables inside the class, NOT inside @Component
  currentUser: any = {
    full_name: 'Test User'
  };

  isLoggedIn = true;

  // Define methods inside the class
  logout() {
    this.isLoggedIn = false;
    this.currentUser = null;
    console.log('Logged out');
  }
}
