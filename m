Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287915;
	b=FfV10E3APdixwxIGWSQBpb2bH+z8fkW1YEXwd2vEcnGWGhxZtJsn7or0ldG2Mj1qNl8X
	 av8evgt5VBJ8ubhuhaR/1fjPZzqffaeSWNnBq/6OCFcD99DDEIwn7MorBAioyFeaa3Red
	 +CQHuBV69GqZ7XFG5zm6SLjArqpA/iBD5ud5/T0JTrBzjItFMtkMVSz2qjW2OCfC7pwiH
	 0bBWDrqrznNdx8g5UYeAnUq0rU/n0IJNeUhLG0txaUOEP6tqS4Y2gYFySE3rUsprO1X2O
	 pm/eQEQBtf+kdyShrA9ducn4dG96cjYFtaMSKe2OAqezVSD9lL7YdSWTUBYPBf7Ekhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
	b=KsfTuWcUarC7LUBvYVdH/Gs8q1q0AxcXm+3bWPIXD5dsLLPQCndX02g/Z6zM7A8qVPta
	 PVsX0gVkLwt9On/fog9hVQd/dlvVHaebfDamAbhRXO40DYR/zhvJ5bttqwC9fpIhry1yH
	 /nn/FiBhyuxmVqNinQs5pHqODfSo/3TBIzErbi3zrmL+cS4dLT4wLbm6uVLUOUBfQOr+j
	 CeqHopj6+8EJZLwBXMgNNdoJ9Y++F42XC5IcBRfZ+Rxew8Qw5iEs/2cPQEONptWUiIB+L
	 IkD0MYECcwxi1f2u1fqDkg1Da6ZSK/YRQo5m+YEK4lfWEvJo8tkrjs79sI56XfVQDgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NPpHdtIw;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B9A606A33C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B9A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NPpHdtIw
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso109151615e9.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 00:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287913; x=1796892713; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
        b=NPpHdtIwMF79E0UCHWbsjMlqzptatLHYsau9vmgG37L3dMMPH+9NAsWczzpfwaEYrP
         j7Z1QU49vebeGNGcxnGFAu4AWSXJKhoqiGvnKY2mFadu2yjFJTaeR05GrFnrPb2jKDiR
         S3pPtnvc+9xBCqXIYLv218rHhLcesYcf32vrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287913; x=1796892713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XoyoSZool1xpO1TrF/dcYjfzZMQ0k3+LpZylELOvZm0=;
        b=E3fw9A60SbOl5wj0oq48tQpGwsg3u/LkbQKX0FPHsNU2LLcoIabVewlo4EsZAknBZB
         ccGrKQLxQ7KT17DzqbpW4PJoVGQDHVQEr/7N4x55rV+ExlghbXgA+DPI5m043HiGkikC
         BXSr8zirCuD0HQUzlLo+U3Y5sWIh6dRHMJnlAdnqijjCCzYBCDDQFHIqT4Y/Dj2hDhKm
         dKRepfndFr3unYB8gac8J5uVPJufdQE3eg0qAwpXEqnD0Mc+VWSoySGVJo2ukJvcYKu4
         tVQ+rPcKGUB7XAPSuKpthXfKeX200EFr4BPihjTJDAM+RXrxsS+nHLcaaRSiD64zuaSj
         CtjQ==
X-Forwarded-Encrypted: i=1; AL+hErGInAN8lDqchzNFFm1v9flcUlwgcXd5zi9RXbh2QpYzVisCL6wanoG6ZDBDPQxLeF1SaFDt8Dke9puRMg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/EA+xY0YV/Akm14PafIbILGAOtvT1IiM3/E6tyzO3GkXGtlbIQ
	FNcB7n67hacqrZt/kMm50NS1uZeJm933p0C/zW2IYBR5k13yG6APHz1sI8QP9XhYJQ4=
X-Gm-Gg: AZFdTZe+bTylXLfpiWabAkTp5hAw7RYhEGiSagC8ZqsjIhurvKZsZAtvfkm251THesB
	3OrUTrUHYJIqKN0U5EgBai6SkGhU79LATzVqO5UQTE/IXJR1ShMbeYONwE0s3P7YywnLgup3vlC
	/q8HNfOO6y5FmVlA7xAzEHoyFoqu9pPJWn1nYXWU+WHHYaY+F5+iInutSLYVWXqxKaaeoZl6CCl
	0J4emIwOlAVHsN0en5QItKNXN0D9HsmkSJTADO8y/Obr/HoWxF5Hq0pR0231Dd6s4l4Dn9a55y5
	PqT7VUSByQOTOKfCj51mE1Va9S/WMGblMdjnw//lWW593W2tsFf4LUh49XVjnG6cgu402k+xB/M
	zZR3tO+dmvN6O3qImJbs0xjX3cxSfqGCC3e4WUaXoSscuniLuWh2jd8Ec2LelwJpL44UyGMnt1K
	DCXGm0KTHKAQ24FBE/zarmOcjEZXRLa2HVooOXUAzgz+nWa6nTTip5xdFjKc2sHh2cU0fPt+ypM
	RTbIPFssFOJ98oktA4hnrW/gJOxYb+98dCoNTAHNHrR+DBxv9cdB3YAP4dGLJ8LLtQuRHEeBBE9
	LQXXEy2zvTVavZhj8EbVzQ77tEx9d9ur4BPJN8Ix8qR5hdgcNBi4Hbf/QI3mxfNl0zgWqDnKe8b
	PwOfeuXnhbQ==
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bb8880993amr791615545e9.7.1796287913063;
        Thu, 03 Dec 2026 00:51:53 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055020sm112429175e9.4.2026.12.03.00.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:52 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:29 +0100
Subject: [PATCH v3 2/5] ASoC: pcm179x: Refactor regmap value lookup
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-2-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

Use a table lookup to find values for fmt register instead of switch
statements to prepare for additional codec variants of the same family.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x.c | 60 +++++++++++++++++++++++-----------------------
 1 file changed, 30 insertions(+), 30 deletions(-)

diff --git a/sound/soc/codecs/pcm179x.c b/sound/soc/codecs/pcm179x.c
index c9c4cebf92cc..31083b438b0d 100644
--- a/sound/soc/codecs/pcm179x.c
+++ b/sound/soc/codecs/pcm179x.c
@@ -65,6 +65,31 @@ struct pcm179x_private {
 	unsigned int rate;
 };
 
+struct pcm179x_fmt_table {
+	unsigned int fmt;	/* SND_SOC_DAIFMT_* */
+	unsigned int width;	/* sample width in bits */
+	unsigned int value;	/* FMT[2:0] */
+};
+
+static const struct pcm179x_fmt_table pcm1792a_fmt[] = {
+	{ SND_SOC_DAIFMT_RIGHT_J, 16, 0 },
+	{ SND_SOC_DAIFMT_RIGHT_J, 24, 2 },
+	{ SND_SOC_DAIFMT_RIGHT_J, 32, 2 },
+	{ SND_SOC_DAIFMT_I2S,     16, 4 },
+	{ SND_SOC_DAIFMT_I2S,     24, 5 },
+	{ SND_SOC_DAIFMT_I2S,     32, 5 },
+};
+
+static int pcm179x_fmt_value(struct pcm179x_private *priv, unsigned int fmt,
+			     unsigned int width)
+{
+	for (unsigned int i = 0; i < ARRAY_SIZE(pcm1792a_fmt); i++)
+		if (pcm1792a_fmt[i].fmt == fmt && pcm1792a_fmt[i].width == width)
+			return pcm1792a_fmt[i].value;
+
+	return -EINVAL;
+}
+
 static int pcm179x_set_dai_fmt(struct snd_soc_dai *codec_dai,
                              unsigned int format)
 {
@@ -96,40 +121,15 @@ static int pcm179x_hw_params(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_component *component = dai->component;
 	struct pcm179x_private *priv = snd_soc_component_get_drvdata(component);
-	int val = 0, ret;
+	int val, ret;
 
 	priv->rate = params_rate(params);
 
-	switch (priv->format & SND_SOC_DAIFMT_FORMAT_MASK) {
-	case SND_SOC_DAIFMT_RIGHT_J:
-		switch (params_width(params)) {
-		case 24:
-		case 32:
-			val = 2;
-			break;
-		case 16:
-			val = 0;
-			break;
-		default:
-			return -EINVAL;
-		}
-		break;
-	case SND_SOC_DAIFMT_I2S:
-		switch (params_width(params)) {
-		case 24:
-		case 32:
-			val = 5;
-			break;
-		case 16:
-			val = 4;
-			break;
-		default:
-			return -EINVAL;
-		}
-		break;
-	default:
+	val = pcm179x_fmt_value(priv, priv->format & SND_SOC_DAIFMT_FORMAT_MASK,
+				params_width(params));
+	if (val < 0) {
 		dev_err(component->dev, "Invalid DAI format\n");
-		return -EINVAL;
+		return val;
 	}
 
 	val = val << PCM179X_FMT_SHIFT | PCM179X_ATLD_ENABLE;

-- 
2.56.1

