Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728430;
	b=D7dgVrZo4VKa0Sqjj6g4QwPplCLQlU+VR6e/4IQNK2PfHauoC7geO8gaw4PlWYg1Mvm8
	 G2er8eddlIhksfGFyZCYE2wJq5kJHNaKiJ6IBzNpBIzdpW7iPgNnTFdezC+ZCUpzEeFoa
	 ezMna8UdSxj1nBG8Du8+3Kb4uJcKkaYqfH3PY2p6zWC1kzKQ6G9tQUYgdmoawwlw9xIqJ
	 SC08tBat1qRTz+yKWbDNMB6LcVp4hXVJmusvdu9sE0KUnMu2p4UEw8wNyR6UqyQgtDRWZ
	 lXIb0e0FS3kImKG95UU0GTINeQ9P0qAdew6SC1jt7lBIvdo7J7PFPlmsxo/UM6KkMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
	b=KKKWopCxC57CsYPYV4d/Loe4kye61rdT+P0sqOBGPzQhXbqh4LfekPiX/rRkBVpykw3H
	 mKfTd3XxSs8TR049F/+kFczdEbo7xx4YDolTYl1NGVfGEze5zz0q2haz8ea8diC7KcXgO
	 VLQqBGSeWe7Aq+b2+2Cl2BukcqJ3ZEOoJNWQi2yy3LMGWp9QvY3HPb20luabx1P0uncz0
	 KO8FB4pG6OVoPR4+rgOJW20T5+npXfOahP4Bd2HjkDP0f/ERTNk0H9dzs6/eLoV8dwVas
	 648euj1tFOlikSPc1efuUc3T/SXlHZQH3j+NZ5NtnBgdU8XmH0R7y74e4fFarBkpRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsRouRLp;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F0B606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F0B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsRouRLp
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so791413b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728430; x=1797333230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=MsRouRLpYw2XEMjHW0uSHQFepMpT9xxzzlbU4RGRRClt9RLxlG9Eo1hDL28RAMgPYJ
         5UsRojUv4/GNvrzA25nr5FQ3FDia3KdJfLcYQzHGiKRaCegs/WBaD7sr6lePHXXyKO5h
         KBEeAy0S19insFq9tOHYwVHmEkwH0RRKr9/5kUKQCM/uoaO5vzZhllrqZh8J+sRWGvTc
         Fm5FyIneTV1ALQ6zDosp8bYV6nMDzzxLCUdkwBMak3kIzPHR1lUnMp0KlVvI6jlNRP7c
         +9QPKXPGdwF5xYzsPGv4gmZYHx2Cg3Jys4b4GjbePEqyotXKzUckKs8nVOAEKvQh7AHT
         9OdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728430; x=1797333230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=ojQjHszjNua8LBOLdrVAxmEEmu/Kda6+5JVef2/FDce4I5McynLzJlaIabDQ7bkquv
         48LL6fkILPKTptuy1HolPFZQXpVtPR5UnCrTwuo1O/r+vM9i56xLS4UIfeY4C6uVSSG1
         oj+TgxofXFr3NFBwF07N/L3vzqJJUZag6+Bq3PLhc0ZGgJ2kr3Uue+P19cqdtQHkIN0j
         hyc9koqV3KT1ZZucr13SXF20BnE4Ts+hcRWqtv9yX8jdqG849rpPZEs+Ae12cGosKPxH
         MKkJjGQrlv99sUesFtiEs/9qoG6aDOQhdOjk84c1fxdMS8jjYy4uL4ZvEJnK32Vbfu3U
         SYjw==
X-Forwarded-Encrypted: i=1; AL+hErFb6LorwiSH5FLl7YJe9JWjkRRcEiGkMlnmPNT3z4yUdpRqzSnKt5TsEhtuPhsgRTbQvZKluwJZGXwUpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z88ysJ+X7OfgFRSpIp90KgTKGRmi1y3QKKfA16MGoqluS9J2C3E
	aA9PsqDr9og/eden2d20azfEAj9oMWwsJRGwdrE3NA+g0sVmyWSkLx0F
X-Gm-Gg: AZFdTZe0FVAYVkasgp7IbYFKavnFRuoYmZdfH67nEMg44FfbrKuBHjzfzQzQqWbNnn2
	NM3xN9mVc000whg3gr8PnvOfkcu7pY0NHf6y851tM6gR38YngH1HykQaE9gvKhieCavY+Xi5Hwq
	j+yo+i3JSVRBFOR8RUd3m0rbcKY6fpU7nc4CcYPWwMkE+bVd9e3YVVXyk31My/bCcu7SIf+5g9x
	V18vuXHk6bylewfLvxSEQQk9AhDg04EutI9Nm82J11ZvMxH1H2aZMsee10zEiUwmo1RwfL3iBRb
	T4pCZP67GUf0osjBXDEbzb0LBpEyuYr6XiNXo8mAkWhBUVMTAdZc7NcSzzunGq/LbsWugn04L4e
	bIX0S9WTR0tGuHDnGQub9H180ESujq0kDzPlHXET36AU/bKvoIQQXM0mXGg+LYSfdjeHHf+TAq0
	vdwayp/PaIS4jUIdNKSSQaEcG9Cxn0x7VmXtmmU0EZy2WMl/Z6GguNbd1edRVhBy/Dg5JED0fcp
	VZpiQ6izeC8NnWEhoEzIgjUx5wJq6TeaxBSXnjZ0jy1S2epdo9oItxtJmNPKjnkaXKQluw5zG0r
	QHRr99zQHk91Shrr2o0ZCKi8hTH364loQoKG1S0FGKARM79RB7G/Q3vIDFpyPPX5Ljj0iuzfpNf
	kiMPrYZaoKbgtXE7BJHy/Rn0XC3d9pzkG/uZXFvHvTJ8L+qJDYGioqEMZf92zob9O0A==
X-Received: by 2002:aa7:9306:0:b0:8a0:2580:c43f with SMTP id d2e1a72fcca58-8de2cb4d62dmr12648315b3a.20.1796728429607;
        Tue, 08 Dec 2026 03:13:49 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e861dsm7614011b3a.9.2026.12.08.03.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:49 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 2/4] ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
Date: Tue,  8 Dec 2026 18:13:13 +0700
Message-ID: <20261208111315.58981-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111315.58981-1-phucduc.bui@gmail.com>
References: <20261208111315.58981-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() instead of pm_runtime_enable() and drop the
now-redundant cx2072x_i2c_remove() callback. Also enable runtime PM
before registering the ASoC component.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/cx2072x.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/cx2072x.c b/sound/soc/codecs/cx2072x.c
index ee6abe6eddca..0ad205dbcce4 100644
--- a/sound/soc/codecs/cx2072x.c
+++ b/sound/soc/codecs/cx2072x.c
@@ -1672,22 +1672,15 @@ static int cx2072x_i2c_probe(struct i2c_client *i2c)
 
 	dev_info(cx2072x->dev, "codec version: %08x,%08x\n", ven_id, rev_id);
 
-	ret = devm_snd_soc_register_component(cx2072x->dev,
-					      &soc_codec_driver_cx2072x,
-					      soc_codec_cx2072x_dai,
-					      ARRAY_SIZE(soc_codec_cx2072x_dai));
-	if (ret < 0)
-		return ret;
-
 	pm_runtime_use_autosuspend(cx2072x->dev);
-	pm_runtime_enable(cx2072x->dev);
+	ret = devm_pm_runtime_enable(cx2072x->dev);
+	if (ret)
+		return ret;
 
-	return 0;
-}
-
-static void cx2072x_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(cx2072x->dev,
+					       &soc_codec_driver_cx2072x,
+					       soc_codec_cx2072x_dai,
+					       ARRAY_SIZE(soc_codec_cx2072x_dai));
 }
 
 static const struct i2c_device_id cx2072x_i2c_id[] = {
@@ -1717,7 +1710,6 @@ static struct i2c_driver cx2072x_i2c_driver = {
 		.pm = pm_ptr(&cx2072x_runtime_pm),
 	},
 	.probe = cx2072x_i2c_probe,
-	.remove = cx2072x_i2c_remove,
 	.id_table = cx2072x_i2c_id,
 };
 
-- 
2.43.0

