//
//  CountryData.swift
//  geo-master
//

import Foundation

struct CountryData {
    static let all: [Country] = europe + americas + asia + africa + oceania

    static func countries(for continent: Continent) -> [Country] {
        all.filter { $0.continent == continent }
    }

    // MARK: - Europe

    static let europe: [Country] = [
        Country(name: "France",         capital: "Paris",           flag: "🇫🇷", continent: .europe),
        Country(name: "Germany",        capital: "Berlin",          flag: "🇩🇪", continent: .europe),
        Country(name: "Italy",          capital: "Rome",            flag: "🇮🇹", continent: .europe),
        Country(name: "Spain",          capital: "Madrid",          flag: "🇪🇸", continent: .europe),
        Country(name: "Portugal",       capital: "Lisbon",          flag: "🇵🇹", continent: .europe),
        Country(name: "United Kingdom", capital: "London",          flag: "🇬🇧", continent: .europe),
        Country(name: "Netherlands",    capital: "Amsterdam",       flag: "🇳🇱", continent: .europe),
        Country(name: "Belgium",        capital: "Brussels",        flag: "🇧🇪", continent: .europe),
        Country(name: "Switzerland",    capital: "Bern",            flag: "🇨🇭", continent: .europe),
        Country(name: "Austria",        capital: "Vienna",          flag: "🇦🇹", continent: .europe),
        Country(name: "Sweden",         capital: "Stockholm",       flag: "🇸🇪", continent: .europe),
        Country(name: "Norway",         capital: "Oslo",            flag: "🇳🇴", continent: .europe),
        Country(name: "Denmark",        capital: "Copenhagen",      flag: "🇩🇰", continent: .europe),
        Country(name: "Finland",        capital: "Helsinki",        flag: "🇫🇮", continent: .europe),
        Country(name: "Poland",         capital: "Warsaw",          flag: "🇵🇱", continent: .europe),
        Country(name: "Czech Republic", capital: "Prague",          flag: "🇨🇿", continent: .europe),
        Country(name: "Hungary",        capital: "Budapest",        flag: "🇭🇺", continent: .europe),
        Country(name: "Romania",        capital: "Bucharest",       flag: "🇷🇴", continent: .europe),
        Country(name: "Greece",         capital: "Athens",          flag: "🇬🇷", continent: .europe),
        Country(name: "Croatia",        capital: "Zagreb",          flag: "🇭🇷", continent: .europe),
        Country(name: "Serbia",         capital: "Belgrade",        flag: "🇷🇸", continent: .europe),
        Country(name: "Ukraine",        capital: "Kyiv",            flag: "🇺🇦", continent: .europe),
        Country(name: "Russia",         capital: "Moscow",          flag: "🇷🇺", continent: .europe),
        Country(name: "Turkey",         capital: "Ankara",          flag: "🇹🇷", continent: .europe),
        Country(name: "Ireland",        capital: "Dublin",          flag: "🇮🇪", continent: .europe),
        Country(name: "Iceland",        capital: "Reykjavík",       flag: "🇮🇸", continent: .europe),
        Country(name: "Slovakia",       capital: "Bratislava",      flag: "🇸🇰", continent: .europe),
        Country(name: "Bulgaria",       capital: "Sofia",           flag: "🇧🇬", continent: .europe),
        Country(name: "Slovenia",       capital: "Ljubljana",       flag: "🇸🇮", continent: .europe),
        Country(name: "Luxembourg",     capital: "Luxembourg City", flag: "🇱🇺", continent: .europe),
    ]

    // MARK: - Americas

    static let americas: [Country] = [
        Country(name: "United States",       capital: "Washington, D.C.", flag: "🇺🇸", continent: .americas),
        Country(name: "Canada",              capital: "Ottawa",           flag: "🇨🇦", continent: .americas),
        Country(name: "Mexico",              capital: "Mexico City",      flag: "🇲🇽", continent: .americas),
        Country(name: "Brazil",              capital: "Brasília",         flag: "🇧🇷", continent: .americas),
        Country(name: "Argentina",           capital: "Buenos Aires",     flag: "🇦🇷", continent: .americas),
        Country(name: "Chile",               capital: "Santiago",         flag: "🇨🇱", continent: .americas),
        Country(name: "Colombia",            capital: "Bogotá",           flag: "🇨🇴", continent: .americas),
        Country(name: "Peru",                capital: "Lima",             flag: "🇵🇪", continent: .americas),
        Country(name: "Venezuela",           capital: "Caracas",          flag: "🇻🇪", continent: .americas),
        Country(name: "Ecuador",             capital: "Quito",            flag: "🇪🇨", continent: .americas),
        Country(name: "Bolivia",             capital: "Sucre",            flag: "🇧🇴", continent: .americas),
        Country(name: "Uruguay",             capital: "Montevideo",       flag: "🇺🇾", continent: .americas),
        Country(name: "Paraguay",            capital: "Asunción",         flag: "🇵🇾", continent: .americas),
        Country(name: "Cuba",                capital: "Havana",           flag: "🇨🇺", continent: .americas),
        Country(name: "Jamaica",             capital: "Kingston",         flag: "🇯🇲", continent: .americas),
        Country(name: "Costa Rica",          capital: "San José",         flag: "🇨🇷", continent: .americas),
        Country(name: "Panama",              capital: "Panama City",      flag: "🇵🇦", continent: .americas),
        Country(name: "Guatemala",           capital: "Guatemala City",   flag: "🇬🇹", continent: .americas),
        Country(name: "Honduras",            capital: "Tegucigalpa",      flag: "🇭🇳", continent: .americas),
        Country(name: "El Salvador",         capital: "San Salvador",     flag: "🇸🇻", continent: .americas),
        Country(name: "Nicaragua",           capital: "Managua",          flag: "🇳🇮", continent: .americas),
        Country(name: "Dominican Republic",  capital: "Santo Domingo",    flag: "🇩🇴", continent: .americas),
        Country(name: "Haiti",               capital: "Port-au-Prince",   flag: "🇭🇹", continent: .americas),
        Country(name: "Trinidad and Tobago", capital: "Port of Spain",    flag: "🇹🇹", continent: .americas),
        Country(name: "Bahamas",             capital: "Nassau",           flag: "🇧🇸", continent: .americas),
    ]

    // MARK: - Asia

    static let asia: [Country] = [
        Country(name: "China",                capital: "Beijing",      flag: "🇨🇳", continent: .asia),
        Country(name: "Japan",                capital: "Tokyo",        flag: "🇯🇵", continent: .asia),
        Country(name: "India",                capital: "New Delhi",    flag: "🇮🇳", continent: .asia),
        Country(name: "South Korea",          capital: "Seoul",        flag: "🇰🇷", continent: .asia),
        Country(name: "Thailand",             capital: "Bangkok",      flag: "🇹🇭", continent: .asia),
        Country(name: "Vietnam",              capital: "Hanoi",        flag: "🇻🇳", continent: .asia),
        Country(name: "Indonesia",            capital: "Jakarta",      flag: "🇮🇩", continent: .asia),
        Country(name: "Malaysia",             capital: "Kuala Lumpur", flag: "🇲🇾", continent: .asia),
        Country(name: "Philippines",          capital: "Manila",       flag: "🇵🇭", continent: .asia),
        Country(name: "Singapore",            capital: "Singapore",    flag: "🇸🇬", continent: .asia),
        Country(name: "Cambodia",             capital: "Phnom Penh",   flag: "🇰🇭", continent: .asia),
        Country(name: "Myanmar",              capital: "Naypyidaw",    flag: "🇲🇲", continent: .asia),
        Country(name: "Nepal",                capital: "Kathmandu",    flag: "🇳🇵", continent: .asia),
        Country(name: "Bangladesh",           capital: "Dhaka",        flag: "🇧🇩", continent: .asia),
        Country(name: "Pakistan",             capital: "Islamabad",    flag: "🇵🇰", continent: .asia),
        Country(name: "Sri Lanka",            capital: "Colombo",      flag: "🇱🇰", continent: .asia),
        Country(name: "United Arab Emirates", capital: "Abu Dhabi",    flag: "🇦🇪", continent: .asia),
        Country(name: "Saudi Arabia",         capital: "Riyadh",       flag: "🇸🇦", continent: .asia),
        Country(name: "Israel",               capital: "Jerusalem",    flag: "🇮🇱", continent: .asia),
        Country(name: "Jordan",               capital: "Amman",        flag: "🇯🇴", continent: .asia),
        Country(name: "Iran",                 capital: "Tehran",       flag: "🇮🇷", continent: .asia),
        Country(name: "Iraq",                 capital: "Baghdad",      flag: "🇮🇶", continent: .asia),
        Country(name: "Kazakhstan",           capital: "Astana",       flag: "🇰🇿", continent: .asia),
        Country(name: "Mongolia",             capital: "Ulaanbaatar",  flag: "🇲🇳", continent: .asia),
        Country(name: "Laos",                 capital: "Vientiane",    flag: "🇱🇦", continent: .asia),
        Country(name: "Taiwan",               capital: "Taipei",       flag: "🇹🇼", continent: .asia),
        Country(name: "Afghanistan",          capital: "Kabul",        flag: "🇦🇫", continent: .asia),
        Country(name: "Georgia",              capital: "Tbilisi",      flag: "🇬🇪", continent: .asia),
        Country(name: "Armenia",              capital: "Yerevan",      flag: "🇦🇲", continent: .asia),
        Country(name: "Uzbekistan",           capital: "Tashkent",     flag: "🇺🇿", continent: .asia),
    ]

    // MARK: - Africa

    static let africa: [Country] = [
        Country(name: "Nigeria",      capital: "Abuja",          flag: "🇳🇬", continent: .africa),
        Country(name: "South Africa", capital: "Pretoria",       flag: "🇿🇦", continent: .africa),
        Country(name: "Kenya",        capital: "Nairobi",        flag: "🇰🇪", continent: .africa),
        Country(name: "Egypt",        capital: "Cairo",          flag: "🇪🇬", continent: .africa),
        Country(name: "Morocco",      capital: "Rabat",          flag: "🇲🇦", continent: .africa),
        Country(name: "Algeria",      capital: "Algiers",        flag: "🇩🇿", continent: .africa),
        Country(name: "Tunisia",      capital: "Tunis",          flag: "🇹🇳", continent: .africa),
        Country(name: "Ethiopia",     capital: "Addis Ababa",    flag: "🇪🇹", continent: .africa),
        Country(name: "Ghana",        capital: "Accra",          flag: "🇬🇭", continent: .africa),
        Country(name: "Tanzania",     capital: "Dodoma",         flag: "🇹🇿", continent: .africa),
        Country(name: "Uganda",       capital: "Kampala",        flag: "🇺🇬", continent: .africa),
        Country(name: "Rwanda",       capital: "Kigali",         flag: "🇷🇼", continent: .africa),
        Country(name: "Senegal",      capital: "Dakar",          flag: "🇸🇳", continent: .africa),
        Country(name: "Ivory Coast",  capital: "Yamoussoukro",   flag: "🇨🇮", continent: .africa),
        Country(name: "Cameroon",     capital: "Yaoundé",        flag: "🇨🇲", continent: .africa),
        Country(name: "Zimbabwe",     capital: "Harare",         flag: "🇿🇼", continent: .africa),
        Country(name: "Mozambique",   capital: "Maputo",         flag: "🇲🇿", continent: .africa),
        Country(name: "Madagascar",   capital: "Antananarivo",   flag: "🇲🇬", continent: .africa),
        Country(name: "Angola",       capital: "Luanda",         flag: "🇦🇴", continent: .africa),
        Country(name: "Zambia",       capital: "Lusaka",         flag: "🇿🇲", continent: .africa),
        Country(name: "Namibia",      capital: "Windhoek",       flag: "🇳🇦", continent: .africa),
        Country(name: "Botswana",     capital: "Gaborone",       flag: "🇧🇼", continent: .africa),
        Country(name: "Libya",        capital: "Tripoli",        flag: "🇱🇾", continent: .africa),
        Country(name: "Sudan",        capital: "Khartoum",       flag: "🇸🇩", continent: .africa),
        Country(name: "Malawi",       capital: "Lilongwe",       flag: "🇲🇼", continent: .africa),
        Country(name: "Somalia",      capital: "Mogadishu",      flag: "🇸🇴", continent: .africa),
        Country(name: "DR Congo",     capital: "Kinshasa",       flag: "🇨🇩", continent: .africa),
        Country(name: "Mali",         capital: "Bamako",         flag: "🇲🇱", continent: .africa),
    ]

    // MARK: - Oceania

    static let oceania: [Country] = [
        Country(name: "Australia",        capital: "Canberra",      flag: "🇦🇺", continent: .oceania),
        Country(name: "New Zealand",       capital: "Wellington",    flag: "🇳🇿", continent: .oceania),
        Country(name: "Fiji",              capital: "Suva",          flag: "🇫🇯", continent: .oceania),
        Country(name: "Papua New Guinea",  capital: "Port Moresby",  flag: "🇵🇬", continent: .oceania),
        Country(name: "Samoa",             capital: "Apia",          flag: "🇼🇸", continent: .oceania),
        Country(name: "Tonga",             capital: "Nukuʻalofa",    flag: "🇹🇴", continent: .oceania),
        Country(name: "Vanuatu",           capital: "Port Vila",     flag: "🇻🇺", continent: .oceania),
        Country(name: "Solomon Islands",   capital: "Honiara",       flag: "🇸🇧", continent: .oceania),
        Country(name: "Micronesia",        capital: "Palikir",       flag: "🇫🇲", continent: .oceania),
        Country(name: "Palau",             capital: "Ngerulmud",     flag: "🇵🇼", continent: .oceania),
    ]
}
