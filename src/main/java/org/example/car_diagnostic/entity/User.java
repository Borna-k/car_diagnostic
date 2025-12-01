package org.example.car_diagnostic.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "user")
public class User {
    @Id
    private Long id;
    private String username;
    private String password;
    @OneToOne
    @MapsId
    @JoinColumn(name = "id")
    private Person person;

}
