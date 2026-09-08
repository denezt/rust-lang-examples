use std::thread;

struct Hamster {
	name: String,
	age: u32,
	size: u16 
}

fn eating(c: String) {
	println!("currently eating {}", c);	
}

fn main() {
	let h = Hamster {
		name: "Bruce Lee".to_string(),
		age: 2,
		size: 1 
	};
	println!("My Hamster's name is: {}",h.name);	
	println!("My Hamster's age is: {}",h.age);	
	println!("My Hamster's size is: {}",h.size);	
	let handle = thread::spawn(|| { 
		"Hello from a thread!" 
	});
	eating("seed".to_string());
	println!("{}", handle.join().unwrap());
}
