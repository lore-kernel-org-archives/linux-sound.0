Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823430;
	b=gIHzSIUXHx4qPTohSIX2Wr/dpAngrJENUTJ6/f9GXWDN8Cn0ez6hOWEzCYByw6lbhXQK
	 v4fliEznh2GcD+O+VMUnyhJzLnQswbr7a0F3o6Kf77WeRIh/AI8sT7w9/mAkco7SXCK6t
	 jY/+G9DuxzGCb6J6cTwydg8hTn1Ur7hAZhrpAv6uK7PJ1f3WSioOozhNOBxr4RhkoYha4
	 XhBCnHNCk0kHAJFtvjmAAmk1wLC+pLHM+ywXf6BxBKwEDS2cQMtHtvmiTGRLj5xTKkTBq
	 UEyRdO8oNrn8dS+FFcSYTfGxqUVkxDng8gwdmCIZHYkiVfCXGiL4W9i89X/+y/rug8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/jnqAgroke0FN9mZNznN8lozlgul3BvOw9AnxGY2N6k=;
	b=kiefPyP9b199H91GNrnuDE5adBjYOqSlQRj/9+RN33TTF7p8O1rdczxlNZ4NfRAYxrv1
	 Jl2FqJ0My1sgPVyXG3HA49VDSs3W68qq5WTAah2cVEKymcqrNFk4VUnwJf6K+OAYB8xzP
	 Z70Txx5a8R5XqRmgols1P34vqY36UnGk9kaaf7xFjb+4Wi2vpQCNfzf1SFVKtpoJW3m95
	 H3zv9gccX106KQ2/aaBv3ydKIWE4HGwoYczSDalvgij9u07Gkhflfg41x2AwBsxDPrB3M
	 O8EUTE8HH5f9xGj6+l/+pgD3uWawzu/NCDtOzEONTSFAtlkV42vvYSf39dODtkd6qSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQf35LAA;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85114606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85114606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQf35LAA
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3869f03af6aso1229254eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823430; x=1797428230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jnqAgroke0FN9mZNznN8lozlgul3BvOw9AnxGY2N6k=;
        b=rQf35LAAyouiMg9gLWnk1nKjjAbiG0gdK2lcmQ1NErVnfegBDCkJgD/IjAR+HyjO2J
         DuK6NnUtS1/Oezk2q6bniOtUZahgRYQrweyn1eueBKW/LundKl01MLjuSKBsm2b6eUV9
         Dpe6ipYsjvwiQDutkhfaqstKw8lrvyvMWUlSoQJrUh0GT6HPVTS0WdiwGjKJvR4/U2G1
         dnxyrUNDawv4TSAyIEe1ehYDLkuCoZAX6SDKqL9yr65HuJuYrgAJoicVqh/YdvNKngiG
         9t3VNkIefIoJWcfyjEYKiejGLIv+Fz5BJVx3GPfnZWbBztN155I0MAwTUV5h77pH/LOj
         OQoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823430; x=1797428230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jnqAgroke0FN9mZNznN8lozlgul3BvOw9AnxGY2N6k=;
        b=rKaW8ylsszUGxcwicviIqSfIgQMqnvYJXdf/VvEwoWOVtldOKmnx78rnDqEEDWZPI+
         S8hjNySdjbKiA+YW6IPW23X9aI3yIzfrCseZc5htHqHyT6ZXVT0JYtMQG0Dswkh6vyJg
         kc0qcquJzHDyCnRr+LuehcFxflqngTPWzuS8YcMXjkxZ81lHVFYlBdRa4KBvZBWpZcq1
         FDYaPq3r8djfvWRO6fEyO6FZeW+QNO0x5U2XF4MiFOQNga20Ky1IKLc8fdSVcPggUlGP
         Wc2hpUddQmTBjPCAmvkeOM2xIdyD4Xq9AkAWJVXKR2jPE8V8tFUIfpTSmtqPb46zzvrt
         6zMw==
X-Forwarded-Encrypted: i=1; AL+hErFIhaWjDFpKZ2l63q+dk3MKlUue4lfQu/tecSkfM1g2CTtW/7gv4IzUsott6vFK/Ug4j1ofsP2p2heXxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIf+8O+bE5wJVTc0jRrEA6AaKPe7U0iPL4i19bjMeOHbQ96VYi
	aHEPk4+8Azhca7de/VHjgVaB9ux6dJeiw65s5EEQVrGbOG42rhjMyqku
X-Gm-Gg: AZFdTZfcUFaUix+n+UG1wNUZZYmjrm7ATQomhnPWraChC2xvjP+/TqrqIJVw4ZjJa70
	Gkd6zIgjvAkyGfXRw6YMlbO/o7h60X9QOjqcnB2JVjRQZ4xNeo/ViS6VkBe/piDIfCiESvP6KID
	f/4ENyvNYo097qkdCZck10ZiaOpJzEt7hVT4IfIHrGXB8bBcA6PnVXxlQFn6T5kNY0X53jyITFx
	lXfdq/QhtOXtV4hCSu+h04WPPODiNp2Ko3sQ7Cr7xyhcLjELxWcnc3KsgFvOZ/XcNwtWeBuhzoJ
	UQ2lgJPy1/1mIpxWj0CAfX+WU7n4bjO0+3L2xgyxfgcbrDDwnG3jzvScbvpY94o410ik/kZrEbh
	+99QBQN/EeBqrSGUaKefqNYaftcOtp7Dnkf96St6YoakO/aOH46wyhoNvHxpLXv5xMIl5iGkFOr
	t1WTm6m37U2zjXAOK0otuiLEw7x+j5T61U9EjrsvAfrwJLpShgwTMKVqaLCsFiJkxAVBAe8acBp
	6S9MDwLAJ9g87Vr6iuRxGbrf9jgXB4hTNren92A/aNyiMy7mDHV2fsyZJhUCNffj1XiqzJH4jlx
	/8d3SoHaUAOXbhlJPOMs1OXLBkyRdqi8r5kSQythGTd8uatDPN+AGMc6QwHw6nMFoG5wsWcvuaR
	xM+5FpNLuAXCy4I7EVgEDAP15cuj+t5QHvwdQqwU1I0eh038kAi95g1xfMs3ImyS/y8xIypcMZo
	l5
X-Received: by 2002:a05:7301:1889:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389bc330378mr2437178eec.4.1796823429577;
        Wed, 09 Dec 2026 05:37:09 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:09 -0800 (PST)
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
Subject: [PATCH v4 04/10] ASoC: amd: raven: Preserve probe error codes
Date: Wed,  9 Dec 2026 20:36:13 +0700
Message-Id: <20261209133619.1215-5-phucduc.bui@gmail.com>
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

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Remove the redundant error messages.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/raven/acp3x-pcm-dma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/sound/soc/amd/raven/acp3x-pcm-dma.c b/sound/soc/amd/raven/acp3x-pcm-dma.c
index 8000506c9698..2183480112ed 100644
--- a/sound/soc/amd/raven/acp3x-pcm-dma.c
+++ b/sound/soc/amd/raven/acp3x-pcm-dma.c
@@ -422,16 +422,13 @@ static int acp3x_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp3x_i2s_component,
 						 NULL, 0);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp i2s component\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
+
 	status = devm_request_irq(&pdev->dev, adata->i2s_irq, i2s_irq_handler,
 				  irqflags, "ACP3x_I2S_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP3x I2S IRQ request failed\n");
-		return -ENODEV;
-	}
+	if (status)
+		return status;
 
 	return 0;
 }
-- 
2.43.0

