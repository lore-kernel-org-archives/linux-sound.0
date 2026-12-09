Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823667;
	b=icr84kJUz9qltXz5T6psh1LPQDR9MQpm80WABhH3shRPOQLaDabWnxAjtF8w25la4oyd
	 h1WuAk+VwZPLpQVLxRznu9WggtRqJ2SAewGoeTaW9jlq/jSgrJ/2gIS9uc2kyLQPOLPBJ
	 q39nSkiGthkVWsUdVtz7cLvt9O3A7uuQABZlsHrLO5DUc9QqccbPTPYkhy3f3QJYz/xiN
	 a+ORV9TvGnZPbuiFVuNQAYeDkVhZnvAkLO2TiSgZJOz8djN5QYBMZ3vEh7ICrlyDUM+qe
	 K+RtTDBL93z24ePWVd1Zeo0uC88hnN0NpwiI0lTIujRutqc7k1qAVNDM9xHJRpIWYiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
	b=n0y8J3XJq9hwCK299/CTpZrVL1zQIsrVz9ol8JtXhEpy4sps/M+SqhnvZUgGTuP7vrrA
	 no0qpttP+1fSdFkf8gmr8QVISk2n3+6jDaB5KB82zMfIKzV+0RK5qsAgC8RhiCg8WmB45
	 AeeHDh7pbGRriDyDi783yUvpC139ptpw2eXFu9xCfv40fsh2X9jEwWIqnWXwXbhYqiGam
	 YNOJO32unbX/gxXJ5nTKN9dBlXqMnZGujETtxSV7F3AE8TQBnhnMG0wYPR1HMm4b7fTaU
	 lzi04xWCERkRz4ARTNyxL7QrHiNXc7gO6MrLtzpT7izWQp+Kz3UExsyMpq6coAlLi9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkbhhlR5;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A8860A3810
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A8860A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkbhhlR5
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1059071c88.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823666; x=1797428466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=HkbhhlR570Ij1Fj0K/dyQA/mXdUaFHTJcmnbYm+PfvBKFeWX466YvzoKyMeU1bPjrW
         ZiBQXmmlxv8VKcHD5XRmL8bDYtP71nYf7OSW+5zMQL1AcjDrmnO24NcwxPTlN6NUAbyC
         c7kEyLj1g6D62afr8j79VJad6TLkGP7J88mN5MuuuG/TIfuY2lYk3gSvCr9Bd/vg1n5r
         bUppdNolkKNhK3RbzmW01r6/5wnbvT3Zb1/F4g3Q+wwZZFB13nzdeKNzxg0R2H+Y9580
         jqTY/Up8K1B0CzIcASUS0pTX1KoI/RS9PigbicxcVZMv069UkhfKh7OXiO3Dc6kH8rUv
         jFwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823666; x=1797428466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zqe82R11yQMRH888cs2+dvvz+kiVwQJDMwiAVCgqnIM=;
        b=QRbUyTX2kZk003E0Wcj1QA55ujSP2Y273K15mJZ6oGyKGFSxCT5PsFXv3WXvRtr3Rn
         s9ER73KEpeX0w19/fHj4V8l1nVqSPModSVCf63dE75uHzHncsHj0OBsQFXuw3ExbVTs2
         8P3enHofaxWT+LZApFt70ZgfJLFabo5YieUJJCE9H/qqlAocsf3LUJ6OZZe132qxtN3q
         PjCqCTYnDjVeycCYDVR7sVAG542XiQqpCiVJe5GTELdVzzlvpvvsyDCus1CCTtM9ObNJ
         AHgse1DQN+r0AVpzXLgAAQ9QHIHbnpiJZ3HPm4jbA9NGwvx7ePzYyHQW6w77jl8Hx7ND
         x5vA==
X-Forwarded-Encrypted: i=1; AL+hErHS/kujHSEOJNi2hPGpCN6lPuMjeYBIN0VmZL/BjtwOqMDL8ejMrE0dep0I+/xda2seuY2dN0jeZm7aPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/eJCldj0spKujoW8lUaBj9759Q8mBdVtXXcEXDjAVM/tA5imG
	C4yhJpbIo0r0aXeQ7qzfo2C39h4kngfQiVd0HsQORygoZKL4HSyAlMQ7
X-Gm-Gg: AZFdTZfPMxTBDmgoZJ7rJHcL9feKr0VwH9ckN6/znWj/mVyshxOEPgsyr7WHo1A8g9O
	nslMf8f20S+tuTuL4x27B/lKBENDR0Ijrcf70hj+r6SdKbHkkIWsGQp1A27mc7x0pgLB5RCFe7Z
	nG4dMOFSc9KcmXre2RtDmO6LWYzZFgdC+7siR3syhavATFB9RExVzOPYMyN929z3DAA+lKAHlkq
	kuXvmL5AHzYwB/Sx7Ia10WuTU1BalL8C5PFfv9rYIOdV9xsGqwicF6/sBufXf+gaYU/dlifdAgS
	rciQ/Fz2FOcH3kRDtVIY2rMHGQLUG64Q0BWBMLx1BUt/INGjp0DZT+bACYRFjsB1ZbgA7Eqe4K/
	CE4Qs2d+Yjc/iULArX6xxt1cAH1nk3yWZn8qOFeguxvyWb+mk9XVkpjJzZrVGKdMn7ezzeysYxn
	uldDZEzetfqO9XHC8gPNyEHNoZ9jtdI/kX8SEPtU1nAaIRje/TXWRevNVI2pgXjJDcE1ajZHwqc
	UlHFiDq7UgsqfoHQfWmiITuS0JX0FdWBMZIX6t6e8HRdAM7T/CXuQVyibbrZOQ8EUoRPZl4WHiv
	o9cPXYlVhEsZybIwiXIrExTvyra5P+tYw3ShLpJCqPktPJQgLJK5q/9v7/qd6FcO1Rb82b47XPE
	MNhK8D2CxI5QgQa5vI+AAony0qZAv6+xV13oSOUDVZsL2MMPWxxeluQNhLPS4YQ8J15RlRQfDd0
	MiSJNznLsBhEDWSwBdwVE+4w==
X-Received: by 2002:a05:7301:908:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389bc63d25fmr2549630eec.33.1796823666155;
        Wed, 09 Dec 2026 05:41:06 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.40.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:05 -0800 (PST)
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
Subject: [PATCH v3 2/4] ASoC: codecs: cx2072x: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:40:23 +0700
Message-Id: <20261209134025.1269-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209134025.1269-1-phucduc.bui@gmail.com>
References: <20261209134025.1269-1-phucduc.bui@gmail.com>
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

