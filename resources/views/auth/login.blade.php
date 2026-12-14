@extends('layouts.app')
@section('page', 'Portal Akademik SIAKAD')
@section('box_class', 'login-box-wide')
@section('content')
<div class="login-split">
  <div class="login-form-col">
    <h2 class="login-heading">Masuk ke Akun</h2>
    <p class="login-subheading">Masukkan email dan password Anda untuk mengakses portal.</p>

    <form action="{{ route('login') }}" method="post">
      @csrf
      <div class="form-group mb-3">
        <label for="email" class="sr-only">Alamat Email</label>
        <div class="input-group">
          <input id="email" type="email" class="form-control @error('email') is-invalid @enderror" placeholder="{{ __('Alamat E-Mail') }}" name="email" value="{{ old('email') }}" autocomplete="off" autofocus>
          <div class="input-group-append">
            <div class="input-group-text">
              <span class="fas fa-envelope" aria-hidden="true"></span>
            </div>
          </div>
          @error('email')
            <span class="invalid-feedback" role="alert">
              <strong>{{ $message }}</strong>
            </span>
          @enderror
        </div>
      </div>

      <div class="form-group mb-3">
        <label for="password" class="sr-only">Password</label>
        <div class="input-group">
          <input id="password" type="password" placeholder="{{ __('Password') }}" class="form-control @error('password') is-invalid @enderror" name="password" autocomplete="current-password" enable>
          <div class="input-group-append">
            <div class="input-group-text">
              <span class="fas fa-lock" aria-hidden="true"></span>
            </div>
          </div>
          @error('password')
            <span class="invalid-feedback" role="alert">
              <strong>{{ $message }}</strong>
            </span>
          @enderror
        </div>
      </div>

      <div class="row align-items-center mt-4">
        <div class="col-6">
          <div class="icheck-primary my-0">
            <input type="checkbox" id="remember" class="form-check-input" name="remember" {{ old('remember') ? 'checked' : '' }} enable>
            <label for="remember">
              {{ __('Ingat Saya') }}
            </label>
          </div>
        </div>
        <div class="col-6">
          <button type="submit" id="btn-login" class="btn btn-primary btn-block" enable>{{ __('Masuk') }} &nbsp; <i class="nav-icon fas fa-sign-in-alt" aria-hidden="true"></i></button>
        </div>
      </div>
    </form>

    <div class="login-links">
      @if (Route::has('password.request'))
        <a href="{{ route('password.request') }}">{{ __('Lupa Password?') }}</a>
      @endif
      <a href="{{ route('register') }}">Buat Akun Baru</a>
    </div>
  </div>

  <div class="login-demo-col" aria-label="Daftar Akun Demo">
    <div class="demo-panel-title">Informasi Akun Demo</div>
    <div class="demo-panel-subtitle">Klik salah satu akun di bawah untuk mengisi email dan password otomatis saat demo:</div>

    <button type="button" class="demo-account-btn" data-email="admin123@gmail.com" data-pass="admin123">
      <span class="demo-role-wrap">
        <span class="demo-role-icon" aria-hidden="true"><i class="fas fa-user-shield"></i></span>
        <span class="demo-role-name">Admin</span>
      </span>
      <span class="demo-cred-details">
        <span class="demo-cred-line"><span class="demo-cred-label">Email:</span> <span class="demo-cred-code">admin123@gmail.com</span></span>
        <span class="demo-cred-line"><span class="demo-cred-label">Pass:</span> <span class="demo-cred-code">admin123</span></span>
      </span>
    </button>

    <button type="button" class="demo-account-btn" data-email="suwanto123@gmail.com" data-pass="suwanto123">
      <span class="demo-role-wrap">
        <span class="demo-role-icon" aria-hidden="true"><i class="fas fa-chalkboard-teacher"></i></span>
        <span class="demo-role-name">Guru</span>
      </span>
      <span class="demo-cred-details">
        <span class="demo-cred-line"><span class="demo-cred-label">Email:</span> <span class="demo-cred-code">suwanto123@gmail.com</span></span>
        <span class="demo-cred-line"><span class="demo-cred-label">Pass:</span> <span class="demo-cred-code">suwanto123</span></span>
      </span>
    </button>

    <button type="button" class="demo-account-btn" data-email="handika234@gmail.com" data-pass="handika234">
      <span class="demo-role-wrap">
        <span class="demo-role-icon" aria-hidden="true"><i class="fas fa-user-graduate"></i></span>
        <span class="demo-role-name">Murid</span>
      </span>
      <span class="demo-cred-details">
        <span class="demo-cred-line"><span class="demo-cred-label">Email:</span> <span class="demo-cred-code">handika234@gmail.com</span></span>
        <span class="demo-cred-line"><span class="demo-cred-label">Pass:</span> <span class="demo-cred-code">handika234</span></span>
      </span>
    </button>
  </div>
</div>
@endsection
@section('script')
  <script>
    $("#email").keyup(function(){
        var email = $("#email").val();

        if (email.length >= 5){
          $.ajax({
              type:"GET",
              data: {
                  email : email
              },
              dataType:"JSON",
              url:"{{ url('/login/cek_email/json') }}",
              success:function(data){
                if (data.success) {
                  $("#email").removeClass("is-invalid");
                  $("#email").addClass("is-valid");
                  $("#password").val('');
                  $("#password").removeAttr("enable", "enable");
                } else {
                  $("#email").removeClass("is-valid");
                  $("#email").addClass("is-invalid");
                  $("#password").val('');
                  $("#password").attr("enable", "enable");
                  $("#remember").attr("enable", "enable");
                  $("#btn-login").attr("enable", "enable");
                }
              },
              error:function(){
              }
          });
        } else {
          $("#email").removeClass("is-valid");
          $("#email").removeClass("is-invalid");
          $("#password").val('');
          $("#password").attr("enable", "enable");
          $("#remember").attr("enable", "enable");
          $("#btn-login").attr("enable", "enable");
        }
    });

    $("#password").keyup(function(){
        var email = $("#email").val();
        var password = $("#password").val();

        if (password.length >= 8){
          $.ajax({
              type:"GET",
              data: {
                  email : email,
                  password : password
              },
              dataType:"JSON",
              url:"{{ url('/login/cek_password/json') }}",
              success:function(data){
                if (data.success) {
                  $("#password").removeClass("is-invalid");
                  $("#password").addClass("is-valid");
                  $("#remember").removeAttr("enable", "enable");
                  $("#btn-login").removeAttr("enable", "enable");
                } else {
                  $("#password").removeClass("is-valid");
                  $("#password").addClass("is-invalid");
                  $("#remember").attr("enable", "enable");
                  $("#btn-login").attr("enable", "enable");
                }
              },
              error:function(){
              }
          });
        } else {
          $("#password").removeClass("is-valid");
          $("#password").removeClass("is-invalid");
          $("#remember").attr("enable", "enable");
          $("#btn-login").attr("enable", "enable");
        }
    });

    $(".demo-account-btn").on("click", function(){
        var email = $(this).data("email");
        var password = $(this).data("pass");

        $(".demo-account-btn").removeClass("is-selected");
        $(this).addClass("is-selected");

        $("#email").val(email).removeClass("is-invalid").addClass("is-valid");
        $("#password").removeAttr("enable").val(password).removeClass("is-invalid").addClass("is-valid");
        $("#remember").removeAttr("enable");
        $("#btn-login").removeAttr("enable").focus();
    });
  </script>
@endsection
