use std::{
    time::Duration,
    thread,
};

use rand::Rng;

use rust_envelope::main_impl::{Envelope, Float};



fn main()
{
    let envelope = Envelope::from_cli(Float);

    let mut rng = rand::rng();

    thread::sleep(Duration::from_millis(2000));


    loop {
        let rand_num: f64 = rng.random_range(0.0..100.0);

        println!("sending: {}", rand_num);
        envelope.send(rand_num);
        thread::sleep(Duration::from_millis(500));
    }
}
