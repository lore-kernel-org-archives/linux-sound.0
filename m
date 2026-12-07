Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643633;
	b=K2k0lXQcRcb63alY9b6uZyA5r6rtAkbuYKmqnfKG9rRgKVO+NZ6LOB6IyvXs5JATu/8I
	 l7GHdrMGaC6MECbv5kkNIrBgLV9XPgA9b9ZvCsqnTswtwPF9Gzoz7fOl5g+LNEVa4Ohc+
	 rXARxE7VzOSQuXU3usMahYhgfTUKwPasUxQoUI12xZ69y5UJazX1FhWhhmdTnNAVttooh
	 42CweTb3XU8jLpnXBqYVHioUdCPTLnCyJ4cHaIzSkElc6k2SNsdTR4t+ATeHjV9HzHFTR
	 tt4LnUi1lF4MCii4ZxCSKny9E78/uTObxvLJCFBaJjwc2HFJva4HgcRhBRb/JzyHKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
	b=mb8OcpavTgMa1pKzR3SWKF7mGPA9+kFVBG7f9USgzVSu4wqKDlNkKIxxta2qp0JZy3q5
	 F8MButLPDNIttFubwIh30vjBHFaQv8+Sj+pMOYoZpVErL7atMKqab1X8fe9gPLeXuwUQI
	 cw1PWWLdmK3Cm2vETBk7URGWlOvuujS1U01j//xsbaL8GwuIA21wYKXpRGeI4HVxBYZiq
	 B2RrmiXuLaqYlvU4psMsMTR8cE/MdnMjN4A2YcnuusdvRkIbobMAijMINhAyQ4F7w11MI
	 6eX6F+KH60Pa+3f9I/Y9CmDfYICfogqbjvmTqYK7U17v1LmadQjtSb+uzsKYbUriSww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbV3Y3kD;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269C360A262F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269C360A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbV3Y3kD
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1965900a91.2
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643632; x=1797248432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=BbV3Y3kDkc4R+pXnfCYCC09MEFdRmyozuSAMxT5WSy+ZUmlTJlQiR9t4LpPhk9FOFe
         SxVBf0SAk25HJ398EwtqesTQDL42cVkrmgYC9TpOYmlBhsv62OvPtaU6D6slnDIgv0GY
         RsBZL2DhRgrks5DXr2AdvJ2PAEup4oWylalyAymNWKbGa8QEfQotiumV+6YdhSobYS7l
         4GS3D+hoI4BVo3KX47NJcllYzfi/YpP5I0W0vmAWuV5dauHxltJmyUqwI0b/h8/Wl/Bb
         L4gU+3kqreM2dkE+irCOgCb2IVBPM3o6XaeI6r4hrX1waADHP68qIytL56XQZ2UtaY0H
         oYUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643632; x=1797248432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=zW7LBI1VoDQFwgDQnMVmcAuiwdNjBMJKYWED+QFrR67omKy4iRoBqNFRWYzIaqHUjk
         wWg3IO3jGhSurmFZueyuTTLld3c2kW3I6UlvYo+ijrowoaiW6353bobsiCG6n0ATbsA9
         +hV20agx58Y5Tiqmr0M3Iue/yxKTzOBXUVjctz8IFaJj3z0pfsrE5F6DEIuHknuVU2cg
         wl1r+5jB4WY8N8MCxCrD3pUwn4lRcU7fsYOCrQ+ypYlLFRkNJxaH4su6IagqQwfnY9iS
         KovZvb0yFBhsrHyMWPMEj//NrgVNrr88Pan/8LohgMVqmBQSzqzg55mvu2m7atc415Xo
         SJsQ==
X-Forwarded-Encrypted: i=1; AL+hErGO7vulc3W51yihoQeYKRkyy7gdWtbLZ7eaPXZg2RxTTEEt5Zr6m0tQ9n5VhYRz/Jt3q+dw/J2HkE8y+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4tG8F9wsCksRPYa3XIRNYbvRLCorWQzHDZDT4qTdUAvJPNunZ
	ZVIgq0lgavEGIQB5ko+2yD2MjaNl4YS9xlhvgjr9kaNqTJvzL0Jdm4Go
X-Gm-Gg: AZFdTZdHrNs7CgGKmkQSJJOxdSLuh6kkszw7h4QgtWpihYEfb6w30Q7mvlDaAPJpbt8
	NoiZjhStIGW7ax/+GhIDjwGMuCWCRtthOicnsMvqtKPDu+/zgc9f+GHKkOklVK8QtRjpjnEd+3S
	phYFxIlasBLOeUiVUsQYDTzbptwgBxxWsoSk+5dZVZfzmdNxaEJFbtDA5Gzj7qcqaovpJ7pg+FX
	9GRFZ7b+eT7ZccTl1xu3l5qRIfGcHbw5z3dmlV2rl54ylf9pSGYR7FLp2ARIQI79gQNJwG7IX/y
	+D9xMJW5CMMdA0V7iPs+xyx2VHK2Pv0sd5okRbRZGY2TVDaxy65DocrpHXh7VZ2EaEKfhOoJz27
	cl+vnQDdbYrXbecaIuOX8d4bhpf8HfKnG2m8RB+5bzmNX9IlTdo4R4aFHUu8bS+eVYADaIJXHQG
	u3lbjOOt53wxPc4j93ui759urWzpg+wvfqR17NhvSSU6uY645mnr2OmzvDmy5mfOCC8eiYaoLxT
	KscLb0lVSPSKq6DQzCJtBS/pjmyldlUgY62ZruvHjyYonih9bKFCsRkNRmJmlqt/VQ8BTx59pIM
	6WJohokTcdiYjgQkVPX4hRD/LRCNf3TMsGGJWVTYG1l2HaslJTYzYEeNheFwLNo/rfO4NCJ/9M4
	/X5o4k6J8HaL55O6/qXLbYKd1PnFy7CjZhNk7eWa7ggcp
X-Received: by 2002:a17:90b:2c88:b0:3b4:d22:8600 with SMTP id 98e67ed59e1d1-3b5e063ec52mr8750349a91.18.1796643632342;
        Mon, 07 Dec 2026 03:40:32 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm17178836a91.0.2026.12.07.03.40.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:40:32 -0800 (PST)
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
Subject: [PATCH 5/5] ASoC: codecs: rt5670: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:39:26 +0700
Message-ID: <20261207113926.491450-6-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207113926.491450-1-phucduc.bui@gmail.com>
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt5670.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
index c34e7c590c85..98fb43f04a3f 100644
--- a/sound/soc/codecs/rt5670.c
+++ b/sound/soc/codecs/rt5670.c
@@ -3315,25 +3315,13 @@ static int rt5670_i2c_probe(struct i2c_client *i2c)
 
 	}
 
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
 	pm_request_idle(&i2c->dev);
 
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_component_dev_rt5670,
-			rt5670_dai, ARRAY_SIZE(rt5670_dai));
-	if (ret < 0)
-		goto err;
-
-	return 0;
-err:
-	pm_runtime_disable(&i2c->dev);
-
-	return ret;
-}
-
-static void rt5670_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(&i2c->dev, &soc_component_dev_rt5670,
+					       rt5670_dai, ARRAY_SIZE(rt5670_dai));
 }
 
 static struct i2c_driver rt5670_i2c_driver = {
@@ -3342,7 +3330,6 @@ static struct i2c_driver rt5670_i2c_driver = {
 		.acpi_match_table = ACPI_PTR(rt5670_acpi_match),
 	},
 	.probe    = rt5670_i2c_probe,
-	.remove   = rt5670_i2c_remove,
 	.id_table = rt5670_i2c_id,
 };
 
-- 
2.43.0

