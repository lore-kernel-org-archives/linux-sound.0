Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218895;
	b=NsVVAuoo425owZXEsYBPeQstgM4V1gYcdIbGcTVBjXsGEoN921HM4aoCeBrSDCBuRnoL
	 CR+K3W1ZlwdLjesuh80DjPlI+Vce/SEDqVOY6AvTQFUR3OCbXPkBbTlBfMgBzNC9XkrPK
	 LNA8N0E00q0RKD8ZVvV5Z7lOY3WoV3V2jNWPvEORtzX1odX3k6LziuJ7K5Rx46aR8SALq
	 4Mu5A8b6xFB7gW3qP9QA2Fnuav1gE+Ew6U9uwUrw7Uj510hLqj5FwdqAXVpWGpzGyBR0B
	 TyhXKY/5rwJRZM2/AaWJc15ybWJ6vUenyPSPnf8LBVGHzLIp8gClHtFeOYS8TdydYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=;
	b=p+zfliTzZvELHe0Z0784fLFz4HjMLJB5DOUJfGl7ikIEpfyPn3u1tLUKtYomR3EFLwCQ
	 CDWT/Za8VpOah163ic7Ng0fatH07D30Vdd92EyD7CxztF/0aO5ZGBC/J/HtKb26A1lHsv
	 vy4MtTxJ2+E46aY7+Qlzvuw9jQ3wPtrPLS4CkwvHKH/jlFGFvjR+3k9aFB+yxbzrsZ3Uv
	 YQqzOP+TAlXBr6/Q4WXilGa8IbtARa7Kr6rz1TiEhA0QLxV4fSyvd6QOmHCtI1uJNqbeI
	 LNBw4XDB9AGhPhfI37gA2fFgs8Bcyx773D/56R36xf2pnmbT5ZPNCz2IplJUz40FDMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOwjaHzg;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F13606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 13:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fOwjaHzg
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-92182125ec0so73929436d6.2
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 05:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796218894; x=1796823694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=;
        b=fOwjaHzgKGunkVPFWRZCG8aVUYmt8Y8p6AGjRLqMGEjmkfakvvZQK81d7QSM1Zs2Lt
         W+Xxd4AMrjEQd6FDgxB213sX4OkNUnztf9XMdhWEr9qPEyk3gYhTx6yJOxhoY2V9xpYT
         zQGwT7OonBNqjbhiWw5ys9wFtfeST82MRvRWICjrjmF3nnbcuLilvBha39Hct2JPrWh6
         /ybVrkuH3bjSClMdmCi6VqHUfuWIAJ93647PfXo7TGfZuMfU7OdkiA+EyCewy+5v+ifM
         ZW5T2wEe3IaMviP9Js/jTNImXClOjQ+lg1kkTtwlUjcvB3vi+cC4BEOY847C99O1sQiV
         kifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218894; x=1796823694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=;
        b=wSIUgFKlXnp1GRZJtRSs6Jj/kM9gLhoYUTyTeWAgsP0rmcI6peSAM+rE8cKeQo5G4I
         6MWSII08pGTy9XrJzDou188EFHLEDy6USRAhrPsyQ90MDuijqtDcud6n/bTon07uuOGZ
         lGuyyAayTjT7MxXOw/jAMCh8bUEGMQeAwJ/9kvBVJ/1UCFVr29fUiUytxXjWLvbkKbqu
         RTpZzq2Fg1976gNqw06ylYV1vqBO7g0yrjkPtYYib2rI6ftXtC/67qJRiyk+Fhe+yEgD
         R4GDLXDImGKfS2OiC7D7b0V6xXqObAJaRDXeUll90DgwK2++YLvkZfJeRyVy+KVfHZaM
         mqSg==
X-Forwarded-Encrypted: i=1; AL+hErE5vpXsvFu0HyzGEByuxD2FYw2baheIQSvvl2pZHCYlN6Tu4qFBDafAvY+LnERRN+5u3g9hhHYyzvAxRg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+h+gbqW2/nSabAQe63S4ydUHWK3x88WqfenoTS37jFslLzvemq
	WAEJGq26rioDnSKb3BtXZMtjxX61dD4ZEVonRzmY6lgdyBlHqSU5p3OS
X-Gm-Gg: AZFdTZeJrqZ8RbFx3r37EbINdQrKcoBhoKgxe36RyjkfYDAQ5Dw78iImTjrnqUz3FlH
	XMrOtIyzH6T0opJtInhJRs+FOjHV4Io3oxgFzLGws4ev4OuZfC+qz8WcQI0YM8G7NLKIHO/Ma20
	Ay5EXy4A0EXhTbE3yM+bBgk3Gu5VXfiw7siygTghVM/oHHxcS2OtBlmDqqabJpM7CVjmiN1bW6P
	MLtzy/xh0t+Ah+tpc7f8hEuhkpWYXRXBkMtsI5az2u/yMYxRp4bkmReQ12dMpnFLDnqxXNxLlVf
	Mrc9GCI8lBlQkpZKgo8suxot66niIAtYLVD/BMJ9QWp5NazEdaM13NwF+mbktlHa5Ub+HUcHLzq
	wfQMnDL1cjwWJ/hNO9p0r8/OSp5/1mTnMc4RdvKUQrGSLRDeyvy5nVphklPj71/sHLzE0ErQKoW
	gWHO5IPCBfxhZj4+xt3tPJGzgU/AGfWTtJGnDRvZ37an19sSj0OQfw5RWnT0yj4rspO404r3FAl
	GHh5rHgWHVGccHXBfNAcLjoKtlNQDPcFYgXY6C+skkf43mq75XwQ6UfcHM261msb4a3G72o9B01
	Syj/1DulmIkwWDz3dnacwlHmre9tWS5N3lVPSaDR6P6ovqQUZSwa
X-Received: by 2002:a05:6214:4014:b0:91e:9cb2:d528 with SMTP id 6a1803df08f44-92134b88e30mr754508926d6.47.1796218894093;
        Wed, 02 Dec 2026 05:41:34 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0827sm350824776d6.8.2026.12.02.05.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:41:33 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:40:28 +0000
Message-ID: <20261202134028.3369-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
References: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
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

The shortname truncation check uses '>' instead of '>='.

When the source string length exactly matches the destination
buffer size, strscpy() truncates the string, but the warning
is not printed.

Use '>=' to correctly detect this truncation case.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes trailer.

 sound/hda/controllers/cix-ipbloq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..2deaba95591f 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -163,7 +163,7 @@ static int cix_ipbloq_hda_init(struct cix_ipbloq_hda *hda,
 	sname = of_get_property(pdev->dev.of_node, "model", NULL);
 	if (!sname)
 		sname = drv_name;
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_dbg(card->dev, "truncating shortname for card\n");
 	strscpy(card->shortname, sname, sizeof(card->shortname));
 
-- 
2.55.0

