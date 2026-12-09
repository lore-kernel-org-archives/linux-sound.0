Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823457;
	b=cKI4YKq8DbPWnHFYQb3WME8gMsA37jYhBsk35z8jMSiskEZOpvyeS7NXwUIKBRefAbeg
	 enFe2gt3Bb6mDB5M8YdbDiMBcUUMWaty1ZM8kBjXnnhnKep3gHfxMLnh0cZWhkYXk2+hn
	 V3tsr2sgw0kvQ0XihSvWAccZyioJG1wiuOIFv+IiJBOqL8ftIXAFG3VH/vtNqeTlRG0Ce
	 xsjtPBC4G8wCIcyqTDB5OBjbbNxrYpTSZa+rhPX+t4yjrP3HV9SdCMsWRajUGL02nLj0V
	 hCkdZ/aJ/gTNslqERP2jbRaSYKpsjW+phGPg5mNExvKEqyxZZ8zLmXxEEqS1ZrJwi5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jsc5cQpefQ9qJN8vhcqmXKeYoNUGJ6X+pYx1uUcJJW4=;
	b=PfEHwTrtjE5s5I+rt7NiHX/6OKHjeRAVDcgjs4S/RcVOPEdqAp9vSVX+uWIp5/mYcF8X
	 E7+AvRvJPQGmj3nbATbEg9Vde6RiM+kMvXD5C700Aon8gf7q9cDv9VIhBcFuAtxCLDPNy
	 jU3zEXrtQz4Sx5EfVq+ysROcfpuHb0YgjmCB0sG6jChozcSeuSdlWHq/9fiSXsezhfcv5
	 4F6SSnrsc5vyEddYENzEexj2fnszTo48R+IsrU18ZXJwGmGzNLcvrHrItEtpRQpYBWG5s
	 W/3m29L2/O/B2oUFsoSvY/ruJ7y7cq7GTUhfAwzxdLOFvxUQckZ4vC0/t6ragu+3fCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8+cn2Pr;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64441606A336
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64441606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8+cn2Pr
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389b2887035so1039894eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823456; x=1797428256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsc5cQpefQ9qJN8vhcqmXKeYoNUGJ6X+pYx1uUcJJW4=;
        b=f8+cn2PrPMoCt35q/1Kulmn4+GhB7cFKiFgVFLb/TUPAsv/dwLyJt16ujWTlGaB+5B
         OU2sTgVRozu6G8QAcQbnOWLi6c+ZS8kZjb7qT0bUe04+6ZefkBVNATL6ZqL3aKVmVQE8
         dpIS/w32XraHglLyc6LMfR8KvxkMg2k/u71JmQQNZWtup0OGWUbCIsFmKSxMCaEh6GM0
         hrNdBZKJMQW2ps0doOie1wnWX8LbxUSOEvi6d2jtfNwdC5Qr0iydd4uc7lao0EK7JAFs
         FPOqEpVVY+eCnIju6IQBXpBI2CHvJDApQziqznJSFjs65QNAwNGLLj/KD2efrEohyT2R
         orkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823456; x=1797428256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsc5cQpefQ9qJN8vhcqmXKeYoNUGJ6X+pYx1uUcJJW4=;
        b=QBhlQjzSXgxhMMuppm0TssxiiVUoREoNqnEk9nw913ieBTPVIUyn2hya6vVMHFBBdZ
         fQ60mYxmbVoKxQYAYC88aBgCQvpGigJ5Gyx2xNvuz92anl69Pf/OpcaDIBXasHDQL+gt
         4LcItj3ocQhMGIZkjorsLEML/5YLEjmINi0QhGvQW2/6a51k5z3zjbAvfwzR/+pVbaDc
         xkSshGPuvaTvkmZEZFOAYnCdggz1Kw4ZSb6/IngtWE+zE3jMwl0bJo6PZhzljyWPC2F3
         D1mcjru4+Do1uB5JNd1ncMatBuL3Aa0QaxF8JzFKKX/F3x/TKdLTTjh6ZeaALpZNAa6b
         FkEA==
X-Forwarded-Encrypted: i=1; AL+hErHoEltgFJaB896Zyeo0Bs1EPzIKKAfV6a4Vm5hRWSVGI5CzISIg3tz4NjPiDXzNYTNjzrXqergmxgLr8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFQPAH1R6uLfpljYewd4mq6OAKgn9Eio77gbtvTD7hoAj/xf9/
	hX+STIKqOQQzwFwgwT3U10STXygrp6JVVfnF6RCgJMICIYFPGT8asxKC
X-Gm-Gg: AZFdTZdZ2CR4PMGL8Ye1Q7RzAvxTijJMxdJK1xnipIETnKXrcvmDMLsuVO3dTffLYJ3
	MhzpqYTEfV0zH6psi5g8rJJXcPiUTeXIB4sWOSfQIOidbVkRBn/xhe2i/qpVzW6AcyIzxnU1Mr2
	gru81gmBQJ3HbDtHxERGgEYFgYFcOvEASVXKNyHTtug7olm2vsb2wGJm1fEYWRpk+pq5dsmMGWp
	SsGfvHoEDqbq30NLwu1k0Ny5eReVr0TatG7m6xJNXwHXLgRUee9D1cvADfsfWLDgsqO3GfJl7TB
	ymT5BVEULxT/5chxV86f5wWg1Uux6jeSQm+yhXDsn1UKjegCunHtcV7IGOxeOLa3S7c7EJyjF5N
	v/P53HUHrHJeISTh82x4+oSQdoVIE6gTPwzRmDSsG+PTr9KFm3Rc05V7480bZb5XF7uhxhK7grX
	ulP1tuptpbHd3Ivy43TN2L8qkHGMeQ8jofWvGfJICTJ6GwVPI0hMSFZ/u/BpXkC+HE6oRzPIpj+
	4tgnaVEkdCffmE1u0Z8cRPBzl6PUiq8u3KJK3SceCpJFBjLQ55oukceYbgz/LYJtDYPbB0FaGWD
	k2YviaILY5fMZgM/7ayaKNvxQgDCfyBq00t1iFqAVFjYEVUruTSuJDP4KyJYza9NOzg0fUxpBED
	eVOo9Suz0JFtV9vUs8adlikGzeQZ+V5YBP6Ssiny/BUzTkDZYLIt3QtYtmmfGdEsMpJep6Cxh1L
	o+
X-Received: by 2002:a05:693c:2207:10b0:386:5adb:ac25 with SMTP id 5a478bee46e88-389bc59e4eemr2617385eec.22.1796823456543;
        Wed, 09 Dec 2026 05:37:36 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:36 -0800 (PST)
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
Subject: [PATCH v4 08/10] ASoC: amd: vangogh: Remove redundant error messages
Date: Wed,  9 Dec 2026 20:36:17 +0700
Message-Id: <20261209133619.1215-9-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/sound/soc/amd/vangogh/acp5x-pcm-dma.c b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
index df708da12cd5..de0b561941f6 100644
--- a/sound/soc/amd/vangogh/acp5x-pcm-dma.c
+++ b/sound/soc/amd/vangogh/acp5x-pcm-dma.c
@@ -414,16 +414,13 @@ static int acp5x_audio_probe(struct platform_device *pdev)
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

