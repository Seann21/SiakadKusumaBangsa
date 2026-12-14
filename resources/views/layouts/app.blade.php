
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
  <title>SIAKAD SMK KUSUMA BANGSA</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="{{ asset('plugins/fontawesome-free/css/all.min.css') }}">
  <link rel="stylesheet" href="{{ asset('plugins/icheck-bootstrap/icheck-bootstrap.min.css') }}">
  <link rel="stylesheet" href="{{ asset('plugins/toastr/toastr.min.css') }}">
  <link rel="stylesheet" href="{{ asset('dist/css/adminlte.min.css') }}">
  <link rel="icon" href="{{ asset('img/faviconsmk.png') }}">
  <style>
    body.login-page {
      height: auto !important;
      min-height: 100vh;
      padding: 44px 20px;
      background-image: linear-gradient(rgba(15, 23, 42, 0.56), rgba(15, 23, 42, 0.72)), url('{{ asset("img/wallup.jpg") }}') !important;
      background-size: cover;
      background-position: center;
      background-attachment: fixed;
    }
    .login-box {
      width: 100%;
      max-width: 440px;
      margin: 0 auto;
    }
    .login-box.login-box-wide {
      max-width: 820px;
    }
    .login-header {
      text-align: center;
      margin-bottom: 22px;
    }
    .login-header img {
      width: 230px;
      max-width: 75%;
      height: auto;
      margin-bottom: 10px;
    }
    .login-header-title {
      font-size: 24px;
      font-weight: 700;
      color: #ffffff;
      margin: 0;
      letter-spacing: 0.01em;
    }
    .login-box .card {
      border: 0;
      border-radius: 8px;
      overflow: hidden;
      box-shadow: 0 14px 34px rgba(0, 0, 0, 0.28);
      margin-bottom: 18px;
    }
    .login-box .login-card-body {
      padding: 28px 30px;
      border-radius: 8px;
    }
    .login-split {
      display: flex;
      flex-wrap: wrap;
    }
    .login-form-col {
      flex: 1 1 52%;
      min-width: 0;
      padding: 32px 34px;
      background-color: #ffffff;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }
    .login-demo-col {
      flex: 1 1 48%;
      min-width: 0;
      padding: 30px 30px;
      background-color: #f4f7fb;
      border-left: 1px solid #e2e8f0;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }
    @media (max-width: 767.98px) {
      body.login-page {
        padding: 28px 14px;
      }
      .login-form-col,
      .login-demo-col,
      .login-box .login-card-body {
        flex: 1 1 100%;
        padding: 24px 20px;
      }
      .login-demo-col {
        border-left: 0;
        border-top: 1px solid #e2e8f0;
      }
    }
    .login-heading {
      font-size: 18px;
      font-weight: 700;
      color: #0f172a;
      margin-bottom: 4px;
    }
    .login-subheading {
      font-size: 13.5px;
      color: #475569;
      margin-bottom: 22px;
    }
    .login-form-col .form-control {
      height: 44px;
      font-size: 14px;
      border-color: #cbd5e1;
      border-top-left-radius: 6px;
      border-bottom-left-radius: 6px;
    }
    .login-form-col .input-group-text {
      border-color: #cbd5e1;
      background-color: #f8fafc;
      color: #475569;
      border-top-right-radius: 6px;
      border-bottom-right-radius: 6px;
      padding: 0 14px;
    }
    .login-form-col .btn-primary {
      min-height: 44px;
      border-radius: 6px;
      font-weight: 600;
      font-size: 14.5px;
      background-color: #0069d9;
      border-color: #0062cc;
    }
    .login-form-col .btn-primary:hover {
      background-color: #0056b3;
      border-color: #004a99;
    }
    .login-links {
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 8px;
      margin-top: 18px;
      padding-top: 16px;
      border-top: 1px solid #e2e8f0;
      font-size: 13.5px;
    }
    .login-links a {
      color: #0056b3;
      font-weight: 500;
    }
    .login-links a:hover {
      text-decoration: underline;
    }
    .demo-panel-title {
      font-size: 15px;
      font-weight: 700;
      color: #0f172a;
      margin-bottom: 4px;
    }
    .demo-panel-subtitle {
      font-size: 12.5px;
      color: #475569;
      margin-bottom: 14px;
      line-height: 1.45;
    }
    .demo-account-btn {
      display: flex;
      align-items: center;
      width: 100%;
      min-height: 60px;
      text-align: left;
      background-color: #ffffff;
      border: 1px solid #cbd5e1;
      border-radius: 6px;
      padding: 10px 14px;
      margin-bottom: 10px;
      cursor: pointer;
      transition: background-color 0.15s ease, border-color 0.15s ease;
    }
    .demo-account-btn:last-child {
      margin-bottom: 0;
    }
    .demo-account-btn:hover {
      background-color: #eff6ff;
      border-color: #0069d9;
    }
    .demo-account-btn:active,
    .demo-account-btn.is-selected {
      background-color: #e0edff;
      border-color: #0056b3;
    }
    .demo-account-btn:focus {
      outline: 2px solid #0069d9;
      outline-offset: 2px;
    }
    @media (prefers-reduced-motion: reduce) {
      .demo-account-btn {
        transition: none;
      }
    }
    .demo-role-wrap {
      display: flex;
      align-items: center;
      width: 96px;
      margin-right: 12px;
      flex-shrink: 0;
    }
    .demo-role-icon {
      width: 32px;
      height: 32px;
      border-radius: 6px;
      background-color: #e6f0ff;
      color: #0056b3;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 14px;
      margin-right: 9px;
      flex-shrink: 0;
    }
    .demo-role-name {
      font-size: 13.5px;
      font-weight: 700;
      color: #0f172a;
    }
    .demo-cred-details {
      flex: 1;
      min-width: 0;
      font-size: 12.5px;
      line-height: 1.5;
      color: #1e293b;
      padding-left: 12px;
      border-left: 1px solid #e2e8f0;
    }
    .demo-cred-line {
      display: block;
      word-break: break-all;
    }
    .demo-cred-label {
      color: #475569;
      font-weight: 600;
    }
    .demo-cred-code {
      font-family: Consolas, Monaco, monospace;
      color: #0b2e59;
      font-weight: 600;
    }
    .login-footer {
      text-align: center;
      font-size: 13px;
      color: #e2e8f0;
      margin-top: 4px;
    }
    .login-footer a {
      color: #ffffff;
      font-weight: 600;
    }
  </style>
</head>
<body class="hold-transition login-page">
  <div class="login-box @yield('box_class')">
    <header class="login-header">
      <img src="{{ asset('img/logokihh.png') }}" width="230" height="58" fetchpriority="high" alt="Logo SMK Kusuma Bangsa">
      <h1 class="login-header-title">@yield('page')</h1>
    </header>

    <main class="card">
      @yield('content')
    </main>

    <footer class="login-footer">
      Copyright &copy; {{ date('Y') }} &bull; <a href="{{ url('/') }}">SMK Kusuma Bangsa</a>
    </footer>
  </div>

<!-- jQuery -->
<script src="{{ asset('plugins/jquery/jquery.min.js') }}"></script>
<script src="{{ asset('plugins/toastr/toastr.min.js') }}"></script>
<!-- page script -->
<script>
  $(document).ready(function(){
      $('#role').change(function(){
          var kel = $('#role option:selected').val();
          if (kel == "Guru") {
            $("#noId").addClass("mb-3");
            $("#noId").html(`
              <input id="nomer" type="text" maxlength="5" onkeypress="return inputAngka(event)" placeholder="No Id Card" class="form-control @error('nomer') is-invalid @enderror" name="nomer" autocomplete="nomer">
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-id-card"></span>
                </div>
              </div>
              `);
            $("#pesan").html(`
              @error('nomer')
                <span class="invalid-feedback" role="alert">
                  <strong>{{ $message }}</strong>
                </span>
              @enderror
            `);
          } else if(kel == "Siswa") {
            $("#noId").addClass("mb-3");
            $("#noId").html(`
              <input id="nomer" type="text" placeholder="No Induk Siswa" class="form-control" name="nomer" autocomplete="nomer">
              <div class="input-group-append">
                <div class="input-group-text">
                  <span class="fas fa-id-card"></span>
                </div>
              </div>
            `);
            $("#pesan").html(`
              @error('nomer')
                <span class="invalid-feedback" role="alert">
                  <strong>{{ $message }}</strong>
                </span>
              @enderror
            `);
          } else {
            $('#noId').removeClass("mb-3");
            $('#noId').html('');
          }
      });
  });
  function inputAngka(e) {
    var charCode = (e.which) ? e.which : event.keyCode
    if (charCode > 31 && (charCode < 48 || charCode > 57)){
      return false;
    }
    return true;
  }
</script>
@yield('script')

@error('id_card')
  <script>
    toastr.error("Maaf User ini tidak terdaftar sebagai Guru SMK Kusuma Bangsa!");
  </script>
@enderror
@error('guru')
  <script>
    toastr.error("Maaf Guru ini sudah terdaftar sebagai User!");
  </script>
@enderror
@error('no_induk')
  <script>
    toastr.error("Maaf User ini tidak terdaftar sebagai Siswa SMK Kusuma Bangsa");
  </script>
@enderror
@error('siswa')
  <script>
    toastr.error("Maaf Siswa ini sudah terdaftar sebagai User!");
  </script>
@enderror
@if (session('status'))
  <script>
    toastr.success("{{ Session('success') }}");
  </script>
@endif
@if (Session::has('error'))
    <script>
        toastr.error("{{ Session('error') }}");
    </script>
@endif

</body>
</html>
