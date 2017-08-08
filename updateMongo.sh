#!/bin/bash

./showMongo.sh "
				echo 'Atualizando arquivo alo.zip no mongodb'; \
				curl -# -o /tmp/alo.zip --url https://storage.googleapis.com/sga-file/sgv/new/alo.zip; \
				cd tmp; \
				mongofiles --verbose --replace --db configs delete alo.zip; \
				mongofiles --verbose --replace --db configs put alo.zip; \
				mongofiles --db configs search alo.zip"