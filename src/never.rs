// i dont know why named never is so fun to me
pub trait Function {
    type Output;
}

impl<O> Function for fn() -> O {
    type Output = O;
}

pub type Never = <fn() -> ! as Function>::Output;
