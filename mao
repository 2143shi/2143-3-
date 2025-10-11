<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .input-focus:focus {
            box-shadow: 0 0 0 3px rgba(118, 75, 162, 0.3);
        }
        .shake {
            animation: shake 0.5s;
        }
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20%, 60% { transform: translateX(-5px); }
            40%, 80% { transform: translateX(5px); }
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center gradient-bg">
    <div class="w-full max-w-md px-8 py-12 bg-white rounded-2xl shadow-xl">
        <div class="text-center mb-10">
            <h1 class="text-3xl font-bold text-gray-800 mb-2">欢迎回来</h1>
            <p class="text-gray-600">请输入您的账号信息登录系统</p >
        </div>

        <form id="loginForm" class="space-y-6">
            <div>
                <label for="username" class="block text-sm font-medium text-gray-700 mb-1">用户名</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-user text-gray-400"></i>
                    </div>
                    <input type="text" id="username" name="username" required
                        class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-purple-500 input-focus transition duration-200"
                        placeholder="请输入用户名">
                </div>
                <p id="usernameError" class="mt-1 text-sm text-red-600 hidden">用户名不能为空</p >
            </div>

            <div>
                <label for="password" class="block text-sm font-medium text-gray-700 mb-1">密码</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                        <i class="fas fa-lock text-gray-400"></i>
                    </div>
                    <input type="password" id="password" name="password" required
                        class="pl-10 w-full px-4 py-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-purple-500 input-focus transition duration-200"
                        placeholder="请输入密码">
                    <button type="button" id="togglePassword" class="absolute inset-y-0 right-0 pr-3 flex items-center">
                        <i class="fas fa-eye text-gray-400 hover:text-purple-500 cursor-pointer"></i>
                    </button>
                </div>
                <p id="passwordError" class="mt-1 text-sm text-red-600 hidden">密码不能为空</p >
            </div>

            <div class="flex items-center justify-between">
                <div class="flex items-center">
                    <input id="remember" name="remember" type="checkbox" 
                        class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded">
                    <label for="remember" class="ml-2 block text-sm text-gray-700">记住我</label>
                </div>
                <a href=" " class="text-sm text-purple-600 hover:text-purple-500">忘记密码?</a >
            </div>

            <a href="https://tom.163.com/"button type="submit" 
                class="w-full flex justify-center py-3 px-4 border border-transparent rounded-lg shadow-sm text-sm font-medium text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 transition duration-200">
                登录
            </a >
        </form>

        <div class="mt-6 text-center">
            <p class="text-sm text-gray-600">
                还没有账号? 
                <a href="https://zc.reg.163.com/regInitialized?pd=csa&pkid=LbdvcGL&pkht=gm.163.com#/" class="font-medium text-purple-600 hover:text-purple-500">立即注册</a >
            </p >
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const loginForm = document.getElementById('loginForm');
            const togglePassword = document.getElementById('togglePassword');
            const passwordInput = document.getElementById('password');
            const usernameError = document.getElementById('usernameError');
            const passwordError = document.getElementById('passwordError');

            // 切换密码可见性
            togglePassword.addEventListener('click', function() {
                const icon = this.querySelector('i');
                if (passwordInput.type === 'password') {
                    passwordInput.type = 'text';
                    icon.classList.replace('fa-eye', 'fa-eye-slash');
                } else {
                    passwordInput.type = 'password';
                    icon.classList.replace('fa-eye-slash', 'fa-eye');
                }
            });

            // 表单验证
            loginForm.addEventListener('submit', function(e) {
                e.preventDefault();
                let isValid = true;

                // 验证用户名
                if (!username.value.trim()) {
                    usernameError.classList.remove('hidden');
                    username.classList.add('border-red-500');
                    username.classList.add('shake');
                    isValid = false;
                    setTimeout(() => username.classList.remove('shake'), 500);
                } else {
                    usernameError.classList.add('hidden');
                    username.classList.remove('border-red-500');
                }

                // 验证密码
                if (!passwordInput.value.trim()) {
                    passwordError.classList.remove('hidden');
                    passwordInput.classList.add('border-red-500');
                    passwordInput.classList.add('shake');
                    isValid = false;
                    setTimeout(() => passwordInput.classList.remove('shake'), 500);
                } else {
                    passwordError.classList.add('hidden');
                    passwordInput.classList.remove('border-red-500');
                }

                if (isValid) {
                    // 模拟登录成功
                    loginForm.classList.add('opacity-50', 'pointer-events-none');
                    const submitBtn = loginForm.querySelector('button[type="submit"]');
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin mr-2"></i>登录中...';
                    
                    setTimeout(() => {
                        alert('登录成功!');
                        loginForm.reset();
                        loginForm.classList.remove('opacity-50', 'pointer-events-none');
                        submitBtn.textContent = '登录';
                    }, 1500);
                }
            });
        });
    </script>
</body>
</html>