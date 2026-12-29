#!/usr/bin/env bash
# Crée les 3 credentials Jenkins du TP. Le token est demandé au clavier, jamais stocké ici.
set -euo pipefail
C=jenkins-tp
H=/var/jenkins_home

read -rsp "Token Docker Hub : " T; echo
[ -n "$T" ] || { echo "Token vide, recommencez."; exit 1; }

docker exec "$C" mkdir -p "$H/init.groovy.d"
printf '%s' "$T" | docker exec -i "$C" sh -c "umask 077; cat > $H/hubtoken"
unset T

docker exec -i "$C" sh -c "cat > $H/init.groovy.d/creds.groovy" <<'EOF'
import com.cloudbees.plugins.credentials.CredentialsScope
import com.cloudbees.plugins.credentials.SystemCredentialsProvider
import com.cloudbees.plugins.credentials.domains.Domain
import com.cloudbees.plugins.credentials.impl.UsernamePasswordCredentialsImpl
import org.jenkinsci.plugins.plaincredentials.impl.StringCredentialsImpl
import hudson.util.Secret

def home = jenkins.model.Jenkins.get().rootDir
def f = new File(home, 'hubtoken')
try {
    def store = SystemCredentialsProvider.getInstance().getStore()
    def add = { c -> store.addCredentials(Domain.global(), c) }
    def rnd = { Secret.fromString(UUID.randomUUID().toString().replace('-', '')) }
    add(new UsernamePasswordCredentialsImpl(CredentialsScope.GLOBAL, 'dockerhub-creds', 'Docker Hub', 'loullame', f.text.trim()))
    add(new StringCredentialsImpl(CredentialsScope.GLOBAL, 'db-password', 'PostgreSQL', rnd()))
    add(new StringCredentialsImpl(CredentialsScope.GLOBAL, 'flask-secret-key', 'Flask', rnd()))
} finally {
    f.delete()
    new File(home, 'init.groovy.d/creds.groovy').delete()
}
EOF

docker restart "$C" >/dev/null
echo "Termine : Jenkins redemarre (environ 1 minute)."
