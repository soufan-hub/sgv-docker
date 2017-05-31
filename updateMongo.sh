#!/bin/bash

./showMongo.sh "
				echo 'Atualizando arquivo alo.zip no mongodb'; \
				curl -# -o /tmp/alo.zip --url https://s3.amazonaws.com/sga-file.voy.com.br/sgv/new/alo.zip; \
				cd tmp; \
				mongofiles --verbose --replace --db configs delete alo.zip; \
				mongofiles --verbose --replace --db configs put alo.zip; \
				mongofiles --db configs search alo.zip"