create table users (
	user_id integer generated always as identity,
	user_name varchar(50) not null,
	constraint users_pk primary key (user_id),
	constraint users_name_chk check (
	    user_name ~ '^[[:alpha:]][[:alpha:]'' -]{1,49}$'
	)
)

create table disks (
	disk_id integer generated always as identity,
	disk_name varchar(40) not null,
	constraint disks_pk primary key (disk_id),
	constraint disks_name_chk check (
	    disk_name ~ '^[[:alnum:]][[:alnum:]'' _-]{0,39}$'
	)
)

create table ar_markers (
	marker_id integer generated always as identity,
	marker_code varchar(4) not null,
	marker_size numeric(4,  1) not null,
	disk_id integer not null,
	constraint ar_markers_pk primary key (marker_id),
	constraint ar_markers_code_uk unique (marker_code),
	constraint ar_markers_disk_uk unique (disk_id),
	constraint ar_markers_code_chk check (marker_code ~ '^[0-9]{1,4}$'),
	constraint ar_markers_size_chk check (marker_size >= 5),
	constraint ar_markers_disk_fk foreign key (disk_id)
	references disks (disk_id)
)

create table angle_registrations (
	registration_id integer generated always as identity,
	angle_num numeric(5,  2) not null,
	registration_date timestamp not null,
	marker_id integer not null,
	constraint angle_registrations_pk primary key (registration_id),
	constraint angle_registrations_angle_chk check (
	    angle_num >= 0 AND angle_num < 360
	),
	constraint angle_registrations_marker_fk foreign key (marker_id)
	references ar_markers (marker_id)
)

create table rotations (
	rotation_id integer generated always as identity,
	rotation_direction varchar(3) not null,
	rotation_magnitude numeric(5,  2) not null,
	user_id integer not null,
	disk_id integer not null,
	registration_id integer not null,
	constraint rotations_pk primary key (rotation_id),
	constraint rotations_angle_uk unique (registration_id),
	constraint rotations_direction_chk check (
	    rotation_direction IN ('CW',  'CCW')
	),
	constraint rotations_magnitude_chk check (
	    rotation_magnitude >= 0 AND rotation_magnitude <= 180
	),
	constraint rotations_user_fk foreign key (user_id)
	references users (user_id),
	constraint rotations_disk_fk foreign key (disk_id)
	references disks (disk_id),
	constraint rotations_angle_fk foreign key (registration_id)
	references angle_registrations (registration_id)
)

create table controlled_parameters (
	parameter_id integer generated always as identity,
	parameter_name varchar(30) not null,
	constraint controlled_parameters_pk primary key (parameter_id),
	constraint controlled_parameters_uk unique (parameter_name),
	constraint controlled_parameters_chk check (
	    parameter_name ~ '^[[:alpha:]][[:alpha:] ]{0,29}$'
	)
)

create table parameter_values (
	value_id integer generated always as identity,
	value_num numeric(5,  2) not null,
	parameter_id integer not null,
	registration_id integer not null,
	constraint parameter_values_pk primary key (value_id),
	constraint parameter_values_angle_uk unique (registration_id),
	constraint parameter_values_chk check (
	    value_num >= 0 AND value_num <= 100
	),
	constraint parameter_values_param_fk foreign key (parameter_id)
	references controlled_parameters (parameter_id),
	constraint parameter_values_angle_fk foreign key (registration_id)
	references angle_registrations (registration_id)
)
