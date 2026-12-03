Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302060;
	b=zwo7IIzlOKfd0iE4/RXWMzwTGE2wAhXr19P0BaJzAZbzeWqfumpNYiB3xi5f7sRwvr6i
	 cYokIhNg+62uh8g0jNaunIWkIJ9l02NSACU0vp4icDaAayzufsh06PWCeZEBheMM1rjru
	 N1DMuTvtmA1aauDULVWvav6xL8j0ZGD7V9/NA8jSKhs0bMMRhnDc+Enbw1yNbj8VqWN/0
	 X4neKd9726Ngwx7TdHlk/2IC3eF2WJ0vAWSMz94h1ezuwJo2FrRbcWyOntBYG3TNgRqIo
	 H73wZgnci6stgNVq2T+j7I2EKGziIOJkFhP08YTIJc6x9uWgMhQ6KG5WUrnO5w4em2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
	b=Fzs+JomU6WKaUBZ0wQQwJBf+7ojbQEvGTVEVDtBVd644eC0UrvbchDAop5nEUfOIFfRE
	 xCGtAu/aOpnueuwHrjACRNrS87eo4R0Mh0vW4sVNVHrFKEYO7PjgKx31VgITs/xDNpESg
	 L/IwkaRW2NolimtLx0cM/3wJ25q3qAkKJqevqlt4YLW4ziTJZwdqO+Ybt7cVlcJUPzQIJ
	 yCEHwEHSaLeO2nfuDBhQMtHAgnk6+99q8UlF4MA/19nlO9qu3wdfexuWKl6tjFp930rkd
	 Qm3LD99rcH2hvpiuuEEBabRVinkSG33aLMUu6l1vym+C96z824c2smYWljXI45hwZ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnV6ZrOI;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E91606A69B
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 12:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E91606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnV6ZrOI
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a358881793so7683729f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 04:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302059; x=1796906859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
        b=hnV6ZrOIRKsQfNkDev4Ub2Mj6FbKVRhCsCOjuD+DuF4gJONfkvy6XvMUzHMjsrmX7a
         txCBG5kcWQohWE17iW3qL4u+4T5V6MkpX2ZCm9G9Le+2DWrINTxstqUwDv15g4JRrwtv
         bFYzkY+IBvupjZb+qjv8+QS4UDi7c/9q/esJoojK68rDqFcTRfEbfD/RdtQuDqVSsiCL
         uae82oOfOBnqNlQtCrzX9iz09X9mX2N7divvfUNhRXZBxI2x/Vsrw3Jy5o0bALjuX0Zh
         bKGMsqy1f1wQR3xMGNRyLaM+tue7u4I98AOlktct7gKssb/M/ZTVz/Nefp0J+qjcHKxN
         JpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302059; x=1796906859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
        b=0OuOPyTh+P8pB8iDgUUwS6pZ+nJu8P08zvXICAQX3OERB21u2r0rYG7TzIv8CzdZqA
         P+dbh9c6ngGxVgNA4WCM3+QORjD/E5Ro46rJufakTUra3VvP3i9aQY5AIruIqPVN9r/K
         vqs3lhSD/GYJ1w2U/2rzU9LqUar7RYy0NUYQK2fY3ADjWOE+tR+0V9ybAWn9Fof/PJ9Q
         afCOS0T+DCQ49W6Y4e+TE7ZP7CQxcqlaBRZxhKMYELDsVUOay6A97jNBMSY04nznHe69
         TsXPf6N01XxkGTmMmmuJ+YLeQJ6hWyFYAZZssNUiqKbjqLnEeJm3g/xnIuxI3vj0GLNV
         LmAQ==
X-Forwarded-Encrypted: i=1; AL+hErFr0e0TbL8DlYXodrwF6wv/YrznFDIxc1ah1lkUEyZ4+sLqZ/nnEEHcjJWvIY2pnkWxMIIC6IoRLpWQAA==@vger.kernel.org
X-Gm-Message-State: APuU4Z84tfbd/eJ2iL9FDmyM6nAsjlSU/sPzSFtsJkFu2aVBP6YcUs4v
	RHsgTX7wRf3UqPzfO0syLjmbE+iwCeRotncMDhe9AHRfANBPYhM7kw5u
X-Gm-Gg: AZFdTZdgLypuucp07rua2B+8JJ//qp0v2WrhA9tVUMVN6pLZmfKOpc00/Y750K9139W
	o5Q02NWuiKrgadYNzGB38WwsueU/S2ARgbixBMk0txBJupOf0A+ACnfM1npNFv+i26vmMBwQ8xE
	Ex4ukl/YZP/dzrAOHLZmZ/TzVbyszNHBWyaq4vQ/rsMdPFSl/yWND6QGJJuNkz4xffbKB+UiyvQ
	wGk/u2yCTZZKfkvrHdcFfeZA6aRD/gEQipIBPQPlBUudZKKybKZlXA/P9Mb3JTO1WlCyJBlDQuh
	1IJClC3Koysq6dFliYlI6MCGrHocVMWb7UpVTRQnG8Yr/LTg9O5GUoUOQ6A7WuQWjrGDZn0xST3
	xILjZ0791y0jptMx7DTnJqY44PBHmih8zjkRUoVxJvqzR711QXpJ0KO+49gmn+FGACgbQEsdb7z
	g33frz/v4NXUoUStp5ml+PufJBdhs/TyBZCgw6jGu3YEluGryxTdWK3kP6Fs2jBYrU3J2kB4K+n
	ip7Snwz6C3TSUEqm8ZB3ECg7RRR0RDbA+a/Y3aJva/gHjwh5JJltLJSg7ULl4TZ0HA1DkkTKB7A
	MlQ+p+XhCID/pyObbFss9lUYCclK8lDzPUo=
X-Received: by 2002:a05:6000:1788:b0:4a9:1649:9eaf with SMTP id ffacd0b85a97d-4abb86e5099mr81554593f8f.57.1796302058831;
        Thu, 03 Dec 2026 04:47:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:38 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 3/7] ASoC: nau8810: set NAU8810_REFIMP_80K only once
Date: Thu,  3 Dec 2026 13:47:29 +0100
Message-ID: <20261203124733.2101884-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The bias level goes from STANDBY to PREPARE and then to ON before a
stream, and both PREPARE and ON set NAU8810_REFIMP_80K. Set it only in
PREPARE.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 3ebef741f07a..de268eb68e53 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -781,6 +781,8 @@ static int nau8810_set_bias_level(struct snd_soc_component *component,
 
 	switch (level) {
 	case SND_SOC_BIAS_ON:
+		break;
+
 	case SND_SOC_BIAS_PREPARE:
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_REFIMP_MASK, NAU8810_REFIMP_80K);
-- 
2.56.0

