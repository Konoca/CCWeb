print('Updating CCWeb...')
-- shell.execute('wget', 'run', 'https://raw.githubusercontent.com/Konoca/CCWeb/refs/heads/main/client')
require('/updater')
os.startTimer(0.1)
