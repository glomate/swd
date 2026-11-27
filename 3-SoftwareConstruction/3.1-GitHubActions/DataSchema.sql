CREATE TABLE users (
    user_id INTEGER GENERATED ALWAYS AS IDENTITY,
    user_name VARCHAR(50) NOT NULL,
    CONSTRAINT users_pk PRIMARY KEY (user_id),
    CONSTRAINT users_name_chk CHECK (
        user_name ~ '^[[:alpha:]][[:alpha:]'' -]{1,49}$'
    )
);

CREATE TABLE disks (
    disk_id INTEGER GENERATED ALWAYS AS IDENTITY,
    disk_name VARCHAR(40) NOT NULL,
    CONSTRAINT disks_pk PRIMARY KEY (disk_id),
    CONSTRAINT disks_name_chk CHECK (
        disk_name ~ '^[[:alnum:]][[:alnum:]'' _-]{0,39}$'
    )
);

CREATE TABLE ar_markers (
    marker_id INTEGER GENERATED ALWAYS AS IDENTITY,
    marker_code VARCHAR(4) NOT NULL,
    marker_size NUMERIC(4, 1) NOT NULL,
    disk_id INTEGER NOT NULL,
    CONSTRAINT ar_markers_pk PRIMARY KEY (marker_id),
    CONSTRAINT ar_markers_code_uk UNIQUE (marker_code),
    CONSTRAINT ar_markers_disk_uk UNIQUE (disk_id),
    CONSTRAINT ar_markers_code_chk CHECK (marker_code ~ '^[0-9]{1,4}$'),
    CONSTRAINT ar_markers_size_chk CHECK (marker_size >= 5),
    CONSTRAINT ar_markers_disk_fk FOREIGN KEY (disk_id)
    REFERENCES disks (disk_id)
);

CREATE TABLE angle_registrations (
    registration_id INTEGER GENERATED ALWAYS AS IDENTITY,
    angle_num NUMERIC(5, 2) NOT NULL,
    registration_date TIMESTAMP NOT NULL,
    marker_id INTEGER NOT NULL,
    CONSTRAINT angle_registrations_pk PRIMARY KEY (registration_id),
    CONSTRAINT angle_registrations_angle_chk CHECK (
        angle_num >= 0 AND angle_num < 360
    ),
    CONSTRAINT angle_registrations_marker_fk FOREIGN KEY (marker_id)
    REFERENCES ar_markers (marker_id)
);

CREATE TABLE rotations (
    rotation_id INTEGER GENERATED ALWAYS AS IDENTITY,
    rotation_direction VARCHAR(3) NOT NULL,
    rotation_magnitude NUMERIC(5, 2) NOT NULL,
    user_id INTEGER NOT NULL,
    disk_id INTEGER NOT NULL,
    registration_id INTEGER NOT NULL,
    CONSTRAINT rotations_pk PRIMARY KEY (rotation_id),
    CONSTRAINT rotations_angle_uk UNIQUE (registration_id),
    CONSTRAINT rotations_direction_chk CHECK (
        rotation_direction IN ('CW', 'CCW')
    ),
    CONSTRAINT rotations_magnitude_chk CHECK (
        rotation_magnitude >= 0 AND rotation_magnitude <= 180
    ),
    CONSTRAINT rotations_user_fk FOREIGN KEY (user_id)
    REFERENCES users (user_id),
    CONSTRAINT rotations_disk_fk FOREIGN KEY (disk_id)
    REFERENCES disks (disk_id),
    CONSTRAINT rotations_angle_fk FOREIGN KEY (registration_id)
    REFERENCES angle_registrations (registration_id)
);

CREATE TABLE controlled_parameters (
    parameter_id INTEGER GENERATED ALWAYS AS IDENTITY,
    parameter_name VARCHAR(30) NOT NULL,
    CONSTRAINT controlled_parameters_pk PRIMARY KEY (parameter_id),
    CONSTRAINT controlled_parameters_uk UNIQUE (parameter_name),
    CONSTRAINT controlled_parameters_chk CHECK (
        parameter_name ~ '^[[:alpha:]][[:alpha:] ]{0,29}$'
    )
);

CREATE TABLE parameter_values (
    value_id INTEGER GENERATED ALWAYS AS IDENTITY,
    value_num NUMERIC(5, 2) NOT NULL,
    parameter_id INTEGER NOT NULL,
    registration_id INTEGER NOT NULL,
    CONSTRAINT parameter_values_pk PRIMARY KEY (value_id),
    CONSTRAINT parameter_values_angle_uk UNIQUE (registration_id),
    CONSTRAINT parameter_values_chk CHECK (
        value_num >= 0 AND value_num <= 100
    ),
    CONSTRAINT parameter_values_param_fk FOREIGN KEY (parameter_id)
    REFERENCES controlled_parameters (parameter_id),
    CONSTRAINT parameter_values_angle_fk FOREIGN KEY (registration_id)
    REFERENCES angle_registrations (registration_id)
);
