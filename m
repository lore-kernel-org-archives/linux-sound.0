Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903349;
	b=3dnBvldZTm1npztMeu7knoH4YShpGGijZxxhwyYbNloE8mIIy/1ckqmVi7hgTi5aTMgM
	 frL70HWz0DbBahvPOceVv/qPZgijLQ4s+U2rcCSBD89BO9kUeXCbSW8TJoCCW3+OFe5Y6
	 +Npuk/zwrWRh5NarqIodwHm9LwEb+Wt6uRz5TdZ0KOrfp+itQ0jecI7csR1Z2J07TDLdm
	 tHZ0OY5rikyMybzX9eEJdqwSDDuqCcRiGWhbJiRve33hQEuNRBhndh9pIviVva/ye/NOy
	 h4EQkCXnQB5X2Ll7neQAdOuM2wlCfIjXSoC3TcXSW8ldOggH3UpVL2mapHHWLp1fSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nnOYhCxpx6V1dqI51MovTgJJlvo4opDZEUL0hqPJSak=;
	b=pOAabVE+CKKIh5ybLHPP2u2A8QyEqOhgIV/szsdUtx39BUWWcmGqtWIxV11PtBE64NHr
	 4M7D3jlUgaeouWy7bFfj/ufcpArQmBvVYN7nReLnuvET7ub7Pm0uUM2n9+iQkZJLP0SPF
	 bE1Kn+yfqpf8cOQD14fkpGscx7lublUgkcfSXidk83tlP8WtTkqxRImFUId5Rlp+7irjE
	 ddW/oHZ1bceA+8FncVCHc9jklTbARtYqXA/+MwHPI8/MPpFIjatvbdRRMwkgOuVRJ9VYg
	 RmnBGu0/8ZOJ3lHI6TnxQX7utptWsQZetYmyrBDZqQqmfnim0J/rvNE4EqjRGgo6GXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dum+KtLc;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E5F606A335
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E5F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dum+KtLc
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04b676219so3650695ad.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 03:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796903348; x=1797508148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnOYhCxpx6V1dqI51MovTgJJlvo4opDZEUL0hqPJSak=;
        b=dum+KtLcD7vPW9YZNqYrqRqYb99mwD5uyFchywTK66K3E0E9fZKMg6Y91PXGb+5GWe
         1A5g7poRiMr6po+Pm1gE6zw5wntaNSRb65mD+7zoOuwVL9dchUG6QrUjGCP+9gKi4vtA
         WJ0HWWTRKFcvzvab7vBc5MoLTSjD6ThQcMLOjhORkyGc1KNwFJGGtGBIOsYCQzMnI4Nl
         C9JGvgGJUNzpKn6M9zx96jTxTuCPDOtkN9jJMsYgKC3GJXbe7iTULpvH7PJTy7c3GabK
         7JUn2csPVXvlSyuu5C/A6wlJgWQshL/p3Sr0JOWgVZ0dGJuPXzSHHQ+j2u5G9C6JtVXi
         Jenw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903348; x=1797508148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnOYhCxpx6V1dqI51MovTgJJlvo4opDZEUL0hqPJSak=;
        b=oxoMKg3A6EG+yzyI5ImB7zmKdx+Olt869jpegDcTpcQI9SZc2QQMcrO7vnsUlHm5De
         Ge/NDLIucvbdLVb8dVLe/6i1nz7iJazXVG3z4LqeaDY2rCxJHGx78uptc2U7u8aC9T9h
         KlUZw5Sxog4wvuv5Q6k+fkNYWG1igOFSzhBJ8141n1d+CVuNepjeG5QJWy1fyoXP/Gkb
         fTHyCa74YfW/sq5HhGY16ONW968R3YsbV5zsjrwfeKa+v/U4qwfcnz92LwHT7fjuX9we
         r1VocQmgkGwm+FlbDhteKB9AA/71ZCyJydmC+bxsUdYn8DgJyoswoghSa6HoO7evklxY
         rV+g==
X-Forwarded-Encrypted: i=1; AL+hErFzSTVUouZH8xjpeCrI1T9j5O+kB/Hz1tWV3JlTKjXtF8a27Uez/mp4rR5pqFIer8abs4wQtgDNqbLEMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHD3bA5+Pez/Z5FW2lig3McA1n6aR/5ndCoJPnvaEu9qmf1DXRT
	Vc3HNXVC6MrJ4NHlAqFSty1vQ8DAIVflwG0f1Up+aIMQHwLgiF9yK72i
X-Gm-Gg: AZFdTZfMTLKVhWFDyK1YayeXeUtB083mz6V9vyBpKmeu+q5iY6ck9rp0ONm2nb8laeK
	1+HVC8O9YXFmFpS8fKyA24Tfx3f3ux2jZLt/Lz0Aa+bOOf+B+hTWfnelxh0LOLOz/5QyT22MOGm
	GDenN5qlu+szzZ5qDEMnlYvTaUxLyVHpygJzTSdsp1hBQX8rA77z00s8Svklpwe/vTqpjP15TZm
	h/XIp6vF1oSY4gxa5ZLsfUebMpnK0q9hvcekv6FM8JzEtljrC76waj0GD2RkS/8bhHgzUJjjaz4
	mgkEorYJRUHCKXYSERSw55bUgnE5u5kCB/mpnbfwjm8asLAhGbCg1i23LSohl4e7AGPd0jSPIuL
	T5VeEQ4d02MkauQIA1CPphdhxmDCM49m33wPksM81yvQAap6RLc5GkFmw58dV2ZkhvU5yF5dKCI
	AxYwrqH++pqbFIfj7CjoFXmkW+4z9b4/sJu/3mkJivFnz2AapzSiCR2Dafg5Un5Gu30j7cEkHPT
	JYMjrmwCUodIOBcWcAK4UPryD5iHM9yMlF6XSOMAjWRlWKRz6nsCC8Nmnxhv07bbqL8o/f3Hkzl
	ZQMElI88esKKGWTZmbpxaHVpq7iZdDVnhBbSrMQmEi41VtRcg/0+IkAKndgVP8Fu0g9AaHdsUJn
	KqfQc3eCDsaKvkl5GMTX7cN/3FoitmyK4Cz5BEnQWJo/F
X-Received: by 2002:a17:903:41cc:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f42c586649mr68330305ad.39.1796903348358;
        Thu, 10 Dec 2026 03:49:08 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm38249895ad.34.2026.12.10.03.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:49:08 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v5 08/10] ASoC: amd: vangogh: Remove redundant error messages
Date: Thu, 10 Dec 2026 18:48:03 +0700
Message-ID: <20261210114805.355101-9-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210114805.355101-1-phucduc.bui@gmail.com>
References: <20261210114805.355101-1-phucduc.bui@gmail.com>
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

The errors are already reported deeper in the call chain,
so additional dev_err() calls are unnecessary.

Reviewed-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index f9b67fa9259a..7dc0da7ede15 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -412,16 +412,13 @@ static int acp5x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp5x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
+	if (status)
 		return status;
-	}
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP5x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP5x I2S IRQ request failed\n");
+	if (status)
 		return status;
-	}
 
 	return 0;
 }
-- 
2.43.0

