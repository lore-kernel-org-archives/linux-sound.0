Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798318196;
	b=PaT+LIj6mDH/zaGQ8W077nNOZs5lNBx/SC3Ebf7mIgqebi/WfzVckUeEHPYB+igo5lhj
	 7MiP1ZlRcRMpsRanEAcKfnHzqWqt3WkqjQPAqWhqj6UKIIhVjoA2l1HISxf0K6sFG+WyM
	 zZvyflwiZXiS9hNFVakyTbcHi2XI8wq1C/1zrd2QVetleX3Glb01QlnYiMEuvqi5hz1yl
	 h8LW7antHlwx3di8EE5syMc/u/0yoKKIMdMck0qYKH8ZJMAkqaRmO9JNBwjeeEe+rYLPX
	 rIYu/nYeQNWcQ1XsKWusClZ1PYkCYTQmKmIlAtCRzyU8stiIG3AdfVs5s1jeJFHIA5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
	b=bp43EDNoukjbsuwgqmJngzYllUlxHglUULOVOoGz1MQMeopYtquI8A/BFtuX3qft+i82
	 Fq4CwMVsPVE7vMxUyS4hjgKpNiTNcnp/u0NyyW3ldNVJcSFmXl77+dkhZdX1nxcoc+oCg
	 P2PkcqP6S2XTfIeBCFr+HVpXadqxn9a6DyYFuw77+wbqONZ/6FnLlDf1QwuS2R2vQ/TYj
	 Sj8eoaKliVvGQXeZQj8v+iAg+iLqXoG6CZ4u2zko9K3rLwiY04i+up5W08wAS1VEyONlR
	 KUywyHxjjPo/BGnEU1LqxEWd+bcysJGx/8c/zT3rWtBturlWuI1CMpdFcv+vttHVFGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueJDFCDA;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579CD606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 20:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueJDFCDA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso30324225e9.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318194; x=1798922994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=ueJDFCDAZ7UeKE0VCEJgT8K74lGSZ007NNCqTaMSX2/MNCxrdTEsByzh1M1JkmzOrd
         n7//7i3U7z8X7DvZbsFUblToLdADBHNWAJOwR432gwYQASwJo+TIDRAPBVWnGLgnU+fo
         50/mW7Sv/bXVg31ThhalgeuD40mNZNV1FewO3+W2Q/h0JqSe56t5O4uNylYAc9a/dd2r
         rJR6cUPzP3z1m7jTFYAZ0i7TPyehuHluTUr5DWtWDd22XzcWEdJ4mRgmXg4x9tpwd+Dn
         xJEU17YktSvfPm4hvkeaF1zhUkzHdV2199nydar3sNCTcdaOOHRls6VCn4BDUAEwgsXA
         iJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318194; x=1798922994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aVelGG6rIdmBgu8gb6vOQ1dOv1Q99V/A+UPHUlnhn40=;
        b=v5OFdiJNXUu0/P4uTmn77l1GDJ9JBNIlkh5FOqS8QIV5s5lb+FP2kgKrWneFaoP7Rh
         0FnYSk1NEeAy45Kh6DfrFhzEfr2XNtAE1d3sH0aKBBORzC0D0fYhqueOdY9mxsWyQ0v8
         S7th1ubL/atIy6eLrRjTPTCrfUiHZ7NDAaoJjJGgZSMLTzs5mRzKCfanYiqP98ZvIq7g
         B7/e5cA0E+dp9gbUi0v3hdI0zkOpAjSQ0+LZFMdsZS7tN0uqMU6wohmB7AIx5FFrcbMA
         knG7DDDh30PbVTQj52Vr3C/X+le4yJiivEJ7IjASzp0W8sXdye3DB3X38q/a6hRVPbUQ
         mW+g==
X-Forwarded-Encrypted: i=1; AL+hErGbV6QrGuIqMcm9ixbzbQ/+1PtV2AnBcVriIwEcuWUTNU6EKeBh0SZbn5QwTt0u6aYYSsak+G9bySERPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5KqLb9NNZjbdGGO85z0yarz6KlRNdLcDlOm/SIKhIpzyuEJTv
	CprQ6vdq5sepAfwfookGgFrO98Upa3rOIygERRJ0D0myozuszkei8PFs
X-Gm-Gg: AZFdTZcLU7wdvkYHr7hib689Xzm2ZmGPdnMFnkLYaz3A7c9lNRYpfJvD++1x4WbQGmm
	wGzJUUbV0JxwfM4Mlkm5F8hGrffOHTZqSRpRFwUw5w6gvfRDd2zEFCVZ0Aef25TRpiB/GzDUdow
	t+s+a8Cs15eRjYpreA2dVDLJrVRHYKuqu4m2vFX4EXakxOrTK+P7fVyWzspgc9B060PlZXTQJqJ
	MaglwAn97UNy7X7KgoLouCrMYVgKnYrno3WlArjXLjrDKxzM+ts45JYlHW+7Wx4rKE3Jub5AD6B
	JNlgMs59tWkkq9VNMTSBt2qaGbwImT3mN5PW4+7uIYx83OUaflmyDAvQG1XznM95wsIqWIxYZgg
	48BBVlgLmrVOFVAij/SY1MBnrWQloLexCwGe9AD3k4kcGbhFVQMaG+7Fj3ZiUsN2jlyM/gB4jX6
	ZTZw3NlNbD4BXrGtcdJAvDhIZnXQM1cSQ7Bmny8BuVlKtW7vajZPVRGNsyFa0dqEiHqkzicRF4f
	WckFo/GAUrQ40ZcZa3e0bfrLB08tUweLNl6UEWIQ1HKlHjM/MAHcRtUxswRU5BcD7rkjeH/L2YJ
	Pl57XSTqggYHGz/AU7iv1444CmwaphjjyC39eLHjpbTxgycYzKyH7ueSvOBOetfeQDLdzTKCmMN
	HmZvJsoWpmxWvgXhbC8vaC1yqijL1tTd6NXE=
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr201278535e9.3.1798318193549;
        Sat, 26 Dec 2026 12:49:53 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:be8d:c8bc:b9ea:5d20:cf2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm34200606f8f.47.2026.12.26.12.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:49:53 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: broonie@kernel.org,
	linux-sound@vger.kernel.org
Cc: Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	dmitry.torokhov@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v19 12/12] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 21:49:14 +0100
Message-ID: <20261226204914.1546866-13-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
References: <20261226204914.1546866-1-mauriziocasciano7@gmail.com>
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

The codec may apply a GPIO write even when the bus reports an
error. The headphone path then leaves the amplifier enabled.
The speaker path turns off the boost but can leave the second
enable asserted.

Drive the affected enable low after an ambiguous error. Preserve
the original error and warn if cleanup fails. Always attempt to
disable the boost even if the second GPIO cannot be cleared.

Fault injection in the DAPM callbacks reproduced both cases and
checked recovery on the next power cycle. OpenAI Codex assisted
with the change, testing and description.

Fixes: 5a0c90cb911c ("ASoC: Intel: Add Cherry Trail RT5677 machine driver")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/intel/boards/cht_rt5677.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/sound/soc/intel/boards/cht_rt5677.c b/sound/soc/intel/boards/cht_rt5677.c
index 47ba0217fcddfb9ff38f87940c89a445a91e1db3..6d9735989e1bab0ce4129530a887578ec7631c82 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -128,9 +128,17 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 {
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
-
-	return gpiod_set_value_cansleep(ctx->gpio_hp_en,
-					 SND_SOC_DAPM_EVENT_ON(event));
+	bool enable = SND_SOC_DAPM_EVENT_ON(event);
+	int ret, err;
+
+	ret = gpiod_set_value_cansleep(ctx->gpio_hp_en, enable);
+	if (ret && enable) {
+		/* The failed write may have reached the codec. */
+		err = gpiod_set_value_cansleep(ctx->gpio_hp_en, 0);
+		if (err)
+			dev_warn(card->dev, "disabling headphone GPIO failed: %d\n", err);
+	}
+	return ret;
 }
 
 static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
@@ -163,8 +171,13 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 		goto disable_boost;
 
 	ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 1);
-	if (ret)
+	if (ret) {
+		rollback_ret = gpiod_set_value_cansleep(ctx->gpio_spk_en2, 0);
+		if (rollback_ret)
+			dev_warn(card->dev, "disabling speaker GPIO failed: %d\n",
+				 rollback_ret);
 		goto disable_boost;
+	}
 
 	msleep(50);
 
