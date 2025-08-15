class ContactModel {
  final String name;
  final String company;
  final String designation;
  final String phone;
  final String email;
  final String website;
  final String address;
  final String linkedin;

  const ContactModel({
    this.name = '',
    this.company = '',
    this.designation = '',
    this.phone = '',
    this.email = '',
    this.website = '',
    this.address = '',
    this.linkedin = '',
  });

  ContactModel copyWith({
    String? name,
    String? company,
    String? designation,
    String? phone,
    String? email,
    String? website,
    String? address,
    String? linkedin,
  }) {
    return ContactModel(
      name: name ?? this.name,
      company: company ?? this.company,
      designation: designation ?? this.designation,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      website: website ?? this.website,
      address: address ?? this.address,
      linkedin: linkedin ?? this.linkedin,
    );
  }

  Map<String, String> toMap() => {
    'name': name,
    'company': company,
    'designation': designation,
    'phone': phone,
    'email': email,
    'website': website,
    'address': address,
    'linkedin': linkedin,
  };


  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(
      name: map['name'] ?? '',
      company: map['company'] ?? '',
      designation: map['designation'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      website: map['website'] ?? '',
      address: map['address'] ?? '',
      linkedin: map['linkedin'] ?? '',
    );
  }
}
