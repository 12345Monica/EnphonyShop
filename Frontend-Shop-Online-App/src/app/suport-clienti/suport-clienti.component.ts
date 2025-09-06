import { NgSwitch, NgIf, NgSwitchCase } from '@angular/common';
import { Component } from '@angular/core';
import { FormBuilder, FormGroup, ReactiveFormsModule, Validators } from '@angular/forms';
import { MatButtonModule } from '@angular/material/button';
import { MatCardModule } from '@angular/material/card';
import { MatFormFieldModule } from '@angular/material/form-field';
import { MatInputModule } from '@angular/material/input';

@Component({
  selector: 'app-suport-clienti',
   imports: [MatCardModule, MatButtonModule, MatFormFieldModule, MatInputModule, ReactiveFormsModule,NgIf],
  templateUrl: './suport-clienti.component.html',
  styleUrl: './suport-clienti.component.css'
})

export class SuportClientiComponent {
    suportForm: FormGroup;
      constructor(private formBuilder: FormBuilder) {
        this.suportForm = this.formBuilder.group(
      {
        name: ['', Validators.required],
        email: ['', [Validators.required, Validators.email]],
        details: ['', Validators.required],
        address: [''],
        phone: [''],
      },
    );
      }

    public onSubmit(){

    }

}
