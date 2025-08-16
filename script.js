const loginBtn = document.getElementById( 'loginBtn')
const username = document.getElementById('username');
const password = document.getElementById('password');
const errorMsg = document.getElementById('errorMsg');
const gallery = document.getElementById('gallery');

const adminUser = "admin";
const adminPass = "admin";

  loginBtn.addEventListener('click', () => {
    if (username.ariaValueMax.trim() === adminUser &&  passworld.value.trim() === adminPass) {errorMsg.classList.add('hidden');
      document.querySelector('.login-container').classList.add('hidden');
      gallery.classList.remove('hidden');
    } else {errorMsg.textContent = 'Invalid username or password. ';
      errorMsg.classList,remove('hidden') ;
    }
  });
