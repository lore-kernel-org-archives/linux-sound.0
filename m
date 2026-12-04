Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364141;
	b=0Fknkye0TFw/tJbrlMkAeRHXVrz0MSabJIPqJo8t2Drj47tPI2tvNimZRmtDVUPrSpGG
	 X9cTWvvqVxM5xCxi3bDbdqxijFEWhrI/Dc88RB3j5RedjaHk0peVr3cxrHtjNnnbJnUkw
	 /FIyWRHbjTChCLh3OOpyBrRT6pMJCo8WHd0MrFM13KT/RyrfVT+jVW6aWedj/JlmWrMQG
	 o1SFJ1cZGVh6JlNQtgjyNTirGtiSGlyBAATe5ktukCiLte4OOhBjD0zCS1NNASHKzbAdq
	 stJUpJb59vJt5KnRNRAFybS4sP6azsFIx8P/K2gPbL/fRgh2lj0JOU4U+y/3H5MqnTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2JkvoOPFWEf3INBaZ+0/apK0b4rNjjXVkZGpoSY2KVo=;
	b=qvhgfbBkOti0v7XrKaKRpaCiryttNF4jAgpuyonkqn2NaRltixnnVgwLBXqZtCenF2nQ
	 N5ExbCHkI3qHtkXRwHbAmDveZDgqaUH0Znqjp4eHxmISpUz7Kl8878oLs/xI3E4rAAArG
	 jGKJ8CK0ktPqyRoXmk6apskAEGP3kShCpWOQOwm0oJ6YQjGoq2GmmWnPKBxLwdktkx4ow
	 ZyPLCZC5mU9DSuJichdr9oU/HSB85Uyle0Irmfx4tw8DoZ+BvwTlx5PcZpRokwaitgE2X
	 FJPUNs9A9jsaDD6IOxYXbi87dMfGXeeiN2F8XR/45Mxlwio0Nxn69WmjSBzRR+WEHvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+kbtisT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D612C606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 06:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D612C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+kbtisT
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso4972647b3.2
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 22:02:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364140; cv=none;
        d=google.com; s=arc-20260327;
        b=X5N1p+HoxUCMjr3Sr4XTMguh0gXthQH8AQ4QDmPzjcWfg3jtKsB5DbLhy22r8JxPtE
         xfUDIqBHyrbZm4JhZ2wrTHSNna+ONo7xEsUBzEOJPRjzP36GihCjNHDRYDXzv4Bzu3hu
         uwzMvxdUdT8Y6I4M5VytPaYejLgQaOPvePHbgr2p0EgmxvO9JNaruTYyy7of8rSxgOO4
         /j9dc4mOkb0sE2oHkd1gkgJPcv0TVk8YfXcHmuuUVUlTsk/P8UDZNCvA4ELpco8Evq9A
         lgmXocY3I9epqja2sNn+Qsg6XhC8qZjsuIwM1Y/XLTKlzS0S90GAPbHjTjm1XoiAR7Um
         UckA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=2JkvoOPFWEf3INBaZ+0/apK0b4rNjjXVkZGpoSY2KVo=;
        fh=F9yxh7akCzdkImB/PIFpFwfTpoaHLf8G4X6tB+7l+go=;
        b=hBS4b6fRCYpNeXCnH7zG2vQgAfC77FRhhkadeQZ5mAus3oAal1UT8adDQYLUfdHdAb
         buW4flHle0uIN+OeHTYBy8vj6ZJvVBJ+0bPCvFHV5AK2rrSzvno/wDnJ7vDL4oW/poMw
         sknIOIY2+iHFoQ5kL3qyRFJzplh4c441v+2nnlp3AFU/YIyQIZ+bJdfXDTVzpfxMgtxZ
         IRTKlEjvH+RQqCmL945sZaMitIILHAhbsOC5otFd5ti9sg1EY0/7U6c9sL6IeEgB9POz
         m8eHZMl6D2XYBCQIIp0Ek6LCvZNzDhktBJZPn8MG7Lw4u5REbzwF5umxKbJfCaxO59ul
         PolQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364140; x=1796968940; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2JkvoOPFWEf3INBaZ+0/apK0b4rNjjXVkZGpoSY2KVo=;
        b=p+kbtisT7j4voxuuY9cCjq3aEFvnI0e4RWGv7vHK4fzf76h5rBf/wBCBe5qyV6r3eO
         8kRUYjyQjgYw1v32+khdL71z1HiV9PE+I3iK6lHw//dnHmZtKj1bxYRU+KP0xJ8+dQI7
         WWSrv1VkuykVf8pmp1wrDU7IbdNXenrHczZQu8jzVePe1Zofx5b1RwdgU3LhMDfks5qB
         HX26u/G9bOKWD9XJJ8ZXQJ8sp9QGRHHyEV953xl2cP69/KfWd8Ws5uf1UQDhWWjOs8db
         GsvrsqXw/8LHLabnVZPJ7b30NXzZTqUfkRVoKUgDoVJt7g4nwFele6fG3jCWga99vke0
         R+Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364140; x=1796968940;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JkvoOPFWEf3INBaZ+0/apK0b4rNjjXVkZGpoSY2KVo=;
        b=VExnnKvfmCp1kg6pGHtjmx5BzK5RUAJJ4LsHfhPuTr+hDfvxhT/nFhtN12pY9Qv5kv
         gfGueyxGGdgidYQdy+AN50GZ+Hy/bfherZMrKhg2YVgs6THt7q1pKXoWeF+gqDlWsb6h
         Itvph2yfVJjiIXgTKwoJm867Q78VC6kI42+FNerIXA+QPljMbJQcbkOdsmVWa1ZdieH5
         YWHKUEUqlg6dMTQ3dBStYPSeslEOR+H2bH/iebr0vUA/n+C1uF8cCjhZt5DbypfzF7TU
         id/6XhNWnU+jXSiPq+8icpI2a8G2QGRVrzX/VQrkH1yVbm68khU1v2hyekls2/om26XK
         fsEg==
X-Gm-Message-State: AB4q+uFm1cxCQ/O6XxGitDRisP41c83oHLVk/CFEQg24Q9lBd/uLYaKJ
	oyAFvxkyvB/3Vj3eJOU5OV505roJqh8vzCe4OJCV/C8JX+81q1Hvo/zNUGU7m8HZY1hwTsqCIpH
	M3JmJdcfML0gTaGZ+dM/jg9mY8CUYi9w=
X-Gm-Gg: AZFdTZfFLafQEiNa6gXkpOjBt6w0LZjFCasJJXvw//EBArkEP+gHnjRc0YAZ22etVNW
	76aC8z6aJaMULi3tO6fBlbs/5SaX0P5vYmfa/6NiHirOoOL1DlJfRM3Kfo3EiBw2JOtdnB8jkQY
	W0nEWYEgtTZIzmO7OqNmreeokzRBtPsZUSuBOSaaF4kgBKttyD60weuKWz0u5L/WRT2zZOa/c9V
	XFSHYnavBUMyaQ1G1iQdNRVKGfRt0P3HcMwjx76XjT/f+6q0gouJh2r/coBlxFUOFoVISXZoo8e
	rfVW96Fzz8Q2A34Mgx0cn41xqyqiIInDS/9QirCnXZP37P+ew/K0HJEim23TffcdSTbgDwUgWIR
	fB503Y1f2KQseF1jDV9g22/o/aA/MwhGOEw==
X-Received: by 2002:a05:690e:1094:10b0:67d:bbf9:11e6 with SMTP id
 956f58d0204a3-67f6ec8bb74mr368911d50.60.1796364140057; Thu, 03 Dec 2026
 22:02:20 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 00:02:19 -0600
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 4 Dec 2026 00:02:19 -0600
X-Gm-Features: Aa3M54pbHW0Er8EpUwZlbbwEnkpDeo3F7COEAFDnc33LbOKsMbpSngxu3xM18yk
Message-ID: <CA+gYdc1ge7ohrRCrR32WJVqZfH3UjqFt3c4qQiREgPnpRRNVZw@mail.gmail.com>
Subject: [PATCH v5 1/5] ASoC: amd: yc: stop the shared IRQ before tearing down
 platform devices
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The IRQ handler dereferences adata->pdev[0], which is freed by
platform_device_unregister().  Mask the block's interrupts before the
platform devices are unregistered so that no new interrupt can be raised
while they are being torn down; the IRQ action itself stays owned by
devres and is released during the normal unwind.

The defensive !yc_pdm_data check is kept for a platform device whose
probe failed and left the drvdata unset, but it must clear the
write-1-to-clear status bit before returning: the line is
level-triggered, and leaving the bit latched re-fires the handler until
the IRQ is disabled.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index baf2baeb9952..499273784f97 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -133,6 +133,14 @@ static irqreturn_t acp6x_irq_handler(int irq, void *dev_id)
 	val = acp6x_readl(adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 	if (val & BIT(PDM_DMA_STAT)) {
 		yc_pdm_data = dev_get_drvdata(&adata->pdev[0]->dev);
+		if (!yc_pdm_data) {
+			/* Level-triggered: clear the latched status or the
+			 * line stays asserted and re-fires immediately.
+			 */
+			acp6x_writel(BIT(PDM_DMA_STAT),
+				     adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
+			return IRQ_HANDLED;
+		}
 		acp6x_writel(BIT(PDM_DMA_STAT), adata->acp6x_base + ACP_EXTERNAL_INTR_STAT);
 		if (yc_pdm_data->capture_stream)
 			snd_pcm_period_elapsed(yc_pdm_data->capture_stream);
@@ -355,6 +363,13 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;

 	adata = pci_get_drvdata(pci);
+
+	/* Mask the block's interrupts before the platform devices they
+	 * dereference are unregistered; the IRQ action itself is owned by
+	 * devres and is released during the normal unwind.
+	 */
+	acp6x_disable_interrupts(adata->acp6x_base);
+
 	if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
 		for (index = 0; index < ACP6x_DEVS; index++)
 			platform_device_unregister(adata->pdev[index]);
-- 
2.56.1
