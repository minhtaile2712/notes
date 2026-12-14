---
title: caddy
---

```
{
    acme_ca https://acme-staging-v02.api.letsencrypt.org/directory
}

localhost {
    respond "Caddy is running!"
}

portainer.localhost {
    reverse_proxy https://tmt-d12-sv:9443 {
	    transport http {
		    tls_insecure_skip_verify
	    }
    }
}

pgadmin.localhost {
    reverse_proxy tmt-d12-sv:5433
}

kafka-ui.localhost {
    reverse_proxy tmt-d12-sv:8080
}

seq.localhost {
    reverse_proxy tmt-d12-sv:5341
}

gateway.localhost {
    reverse_proxy tmt-d12-sv:11001
}

authen.localhost {
    reverse_proxy tmt-d12-sv:10009
}

setting.localhost {
    reverse_proxy tmt-d12-sv:10010
}

custom.localhost {
    reverse_proxy tmt-d12-sv:10002
}

invent.localhost {
    reverse_proxy tmt-d12-sv:10007
}

cashbook.localhost {
    reverse_proxy tmt-d12-sv:10005
}

order.localhost {
    reverse_proxy tmt-d12-sv:10003
}

product.localhost {
    reverse_proxy tmt-d12-sv:10001
}

public.localhost {
    reverse_proxy tmt-d12-sv:10012
}

file.localhost {
    reverse_proxy tmt-d12-sv:10011
}

```
