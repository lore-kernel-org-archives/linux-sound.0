Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383613;
	b=3utfb8pT40WjJr8gN4vY72Ly8+CMpFSfIQR7rrRrsKnDoxkvIbQrEStCZ0QtOjUOKo0t
	 wtoMBXJO4b2eQwDJiGKOH1CeJms42tMpiza9i2+rP2His9FbLiwCUAoBiZwGPQh3tW8xG
	 MYBOPP9F4L5VIs/IdazdhSy/4gi4BNP9KQzLV0yLFK2YQiTCAPPDbfEsMx+jd6jaj9MwL
	 x/UtGyBWHVdLKzYZ42xB3w69oOmcJTWBXSa5rf83agjC4HVQ8C8c0hgNuD7RpGipkMNEy
	 3nujjiiCoNU6mTD5IaKulp3VsiHJgTFKO3dmH0kUvt/0hTXDOqDjNuff5mNNVjJOH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DtGGJVDALbCmDaB65pzfSP4sh2ZreLJxPZV0Xth656g=;
	b=QKK/n6+SHKhhrz+Q6kjP2aICiXB5khkOq/m1WyF5gNmb5kGlIbhEffszaW6Pc8q+YukV
	 yD+bgemeuoh1o6qlhtk6XpsuRaK5lsKzfEhr3RWDO1/jAkiHdvKQL6yVXUz7igFlY2OSN
	 MPyKQ9EnR4AX7RUjnhUjtvLMqV82dCKzNBYwBKd0bOwWKhEgxEMnojtzdTgN/TCyRpPj+
	 h5zNHI9zhGbWNhwI7AuHNTnJmV5O7DQkP1xNsLWg9akaX3l5E8HdzqHm5bY7wdZslLgjS
	 +sjXJGjsX3jyR1MlKSX0rV54YlrkjFIjpc3A2f22RPTvGXvH5XcqNuQbY/HJQpJOJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V27Sz4Yo;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7DF606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7DF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V27Sz4Yo
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f052ae3c86so5664365ad.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383612; x=1796988412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DtGGJVDALbCmDaB65pzfSP4sh2ZreLJxPZV0Xth656g=;
        b=V27Sz4Yo0+IMUGFSpUeue6QDM1pXkXdONAj/BKnnbD3bzLbEkzEQNCTBgxdak9yepO
         3OW49/iJQ6jYsTOpehPr2zuL2hnLatc5mnuQFSQ5yVasCqgEBE5E6pHTU2iK2nxTLW8u
         X06Js2i2vr8wugut9u/jY76VXoGXXtNZDZb4XBW/111irs1mtskyHjZIZrn5KrI7Uo6n
         4SL6wcg7600jBU9yx036DUkJpj8Ek+reCiDdfSj07pFJ7y1WCBpb0m2PVOrghmONJL+J
         kQQYZ1Pj+bUMB0jYV0UKNhqlFrg/3rS/sUGMG2CN/odG32CJqoKXa7gAe69WtikRVKsA
         UqYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383612; x=1796988412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DtGGJVDALbCmDaB65pzfSP4sh2ZreLJxPZV0Xth656g=;
        b=WfXnuzUwX2tXaYg1udvfqzrgWIJ18PA1i5lcXmAqatCFdRdQ399LWGKXsxAuG0sEzl
         +adPHvZ2aM1+yF9Bi0P0HgNw9cIjlTkdm0s5atOvf2ReKM436Vtb5CheyEGym80lvjvR
         o39YEssr3J1SicWO4sZFYe6/bgyDdm7KB5Q4qGKFCEHNCUU1qXG63WcQPg5zY4zLZI5R
         3TJzTxGuti0Jce5k6tTGaWclNpiFy7vvS8UAmabgczKHQR99fuEjdm3K0l6FQcKxGmmv
         dvV3OFpbh9D4NGRo1zur1ZUQoNZIJ7fNm7qvqzUo004MLONLP+g+2L99hH0undqcAIY5
         5gYw==
X-Forwarded-Encrypted: i=1; AL+hErHF7JBlXa//H5b3pVg1EKiuQ/JKVIFHGUoYf5xNHsDiRoQ5sN8TekgM3HJkh3MCzzfvxiADGtOmGb3IMw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DmNx/t29QC4XPnTMf7hjXtIiXFqYGzZT61uoqm2sMuWp8ntBy
	ihZtlP3LYYacrtu6cHBy2VWZjDfrWzjx24C6wBZ3DxAMR65V3yjK7bkX
X-Gm-Gg: AZFdTZc9O/oY/IIomh/GwOeyjuVVkyOUGsmsaGZm7o1TBedRxuvAKzlv6f3RhtGn+X3
	CaCucE/f9R6qJbJFWkymHHXxiPVlgMOJVeExDz2EeULl95gDHDFAK99cjYi5zYUe5pXwYxX+xi9
	bMk7G5IBk8HIBmNzHyX125/pAqwprUVe3rMyF2K8UabIiw3GSsGVpA2yuBQk8xLafQz2EaODI6r
	fqMWMuppoPb7LNgRtNBQ1oke2Ciix5Efi5Jm19rhqeeU6SXlkbeRkyPcfs2fgjPRSsmrND5E47h
	i679A4Uxew/NfO55Nk6BeV+QMj6/puZ82iUPUPd2IT0+uyHmJIKziLKgPTpKw8BJwRDkIc+/98V
	16IDTvkOhVHbCZE1LtwOseybVZ/eq94IoWNghAn6eqBxoWDi0sno9LEXis1WtOH8A6ZVJgPDfep
	G/cvozK7e/QyTKxWUurgyTT9v/aI1sKxjqK1/iyt9eUDwXbmzbye7R1wRTjlDGv8FCDE6bQ5yGo
	+S2iLUFBia4aNf4OB7St6HWZ+po1BT0N2w51T8k0J8yM8lPxnwWFToJ3LlQh/FF8LKm5gMRz/Tv
	bvRKf2lz2w57500WKbk+NY2AYlMwaP3BDAysrh3Kjhm/ZGB6skAN9PkHZHH8+wbkSPN743VTFSG
	IeOsSiAYzweOK9PMV5M0RdUswMLRBgvIWdAEDM1x8mx2T
X-Received: by 2002:a17:903:3886:b0:2ed:18cc:d3ac with SMTP id d9443c01a7336-2f1ba13c21amr15860845ad.16.1796383611879;
        Fri, 04 Dec 2026 03:26:51 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm10124665ad.25.2026.12.04.03.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:26:51 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: codecs: ak4xxx: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:26:24 +0700
Message-ID: <20261204112626.63927-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series converts the AK4458 and AK5558 drivers to use
devm_pm_runtime_enable() and removes their redundant remove
callbacks.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: codecs: ak4458: Use devm_pm_runtime_enable()
  ASoC: codecs: ak5558: Use devm_pm_runtime_enable()

 sound/soc/codecs/ak4458.c | 14 +++++---------
 sound/soc/codecs/ak5558.c | 14 +++++---------
 2 files changed, 10 insertions(+), 18 deletions(-)

-- 
2.43.0

