Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913581;
	b=pzF6RsSjKXrTjJlIs3PXB82k6h/WnL5bH3AvntOV7yI2sNE0CdRw4CL7wgpwjzx2KFS3
	 HJcuLWWHc6zHgLSbxV3hz8hFSvMAonn2prAzjZsb8MguGVoyLOMgZOsyFbFNvRcfM6PZ5
	 Nn6DKLLR+so4h4SyWmSIK95EtE0tyNjR4XSfRPSlPnLJ0lmKrdkfBxGD71LWNZWe5R4cB
	 upYvRUEfNhwaNcZGQeiwE3ip96CbuKNso3WxMJ1w6XjMC2VUgplKO9wHLHYBr99uFITdP
	 TWkrwufFsQ0nmUK/lBpwiUtZjRKEqvZdsteCEUSDplxei4GbsaSgz/XOfFaZrxe6+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=pCuyFUXjdKSCEM4WXtuLmg/zBszXyY6rqlkpRt8F680=;
	b=AWDeMJezpiM57y5UpELESDG0CENs+7eIAptkqTCKSWbNNBM1bJigGxG77SZ0GlGZro68
	 O8dc72LJBqv1KHVMAmlcUG/3aFGvDBhIWcfuWtpDA68eCdqPD7RluKsJi5KDF4sqKFk1Z
	 B6ZZBg5ZL49uMOryhauIiG6y8bhqEn5DBQrmvvby+zfMx5cZTtKuFjnN/53AWp6yLrRRI
	 uf/SU3+F8CiKq0AxS6mdjn434ImJUSNk7fkb+S+k1b61Pwhe+UHryQrAhKNbvDZvCREJO
	 kW4wtW8MaDOd/UBHOCvm1weltOp5tlXJJkOzTznoiOpylBeQB7sDJbBvvXXPSVCEkDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pJHPy+K3;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F757606A32E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F757606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pJHPy+K3
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so16684835e9.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913579; x=1797518379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCuyFUXjdKSCEM4WXtuLmg/zBszXyY6rqlkpRt8F680=;
        b=pJHPy+K3Q1QiIq8hyPwNDacCvno0BsbcL6773kXUpSwgeVN7C3MpJHcK4Gp8OwBk8f
         VQoFG6mIGPs2p8K3j3kwfcyFkfnTPqfhnKIP84DW58D2T+ACiLC0xvEXwddw6tFyZDnR
         n7pMrDzrL73ZH4AyuhmlEHNL6TbJwfdmX4JvIF2DXd/8wyG6U8RBlF4+ImqXIUB3uUFj
         iHXFajGE+yakjyzZwzmzpewrbarn6hTAdiCvWraGM41NV+kGUvgiklg9OdHawlG15q2X
         rbNZmrtb8RnaOzVj9BzDwSX6xcIGWnX9ZFcla/3jYkRnK0LKr9UpWoVEj8A4ReZaL+4q
         PZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913579; x=1797518379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCuyFUXjdKSCEM4WXtuLmg/zBszXyY6rqlkpRt8F680=;
        b=zSweOL/hMscVwU/qdhuFUuQQ5pEx+9BDPcdCmHn6BJmrbid34Mt1/LT25J7gsbtZsY
         VBERNrgSHx2iAnBj3NidXdR00YA01R6AtRBcSkFIeEboz7kyjWQupLxgJCZ9GpTWAXhA
         r8RzqkDmOcnk1gfI8Bz6UV7Vm1XhUIMzEyH13BK2ThOU0ZoZzTXhfdEYAgjPhhqTnf2H
         yc9+if9OdoxGBL7Ros/XqkGOzuXtEi52dOn823+BcRABO5EGVjUJBqyHKwTW/92Ygv7G
         zsgHPu8l6qNE+YnL8HGcDxSLdbYcq0w85jx1JQuKTUWdr3CeqwD6OjIkj5SKqlNm7RYk
         0vIQ==
X-Gm-Message-State: APuU4Z81MWk0L9dprV3l/hAYfKA+yZ3uTc1mqrb0eDMIUwTW5pEAb68d
	ay8ZU1/gPIRQYw3lwzKJd8vCjxlD1Xn12ffQfp91w7P7t6OpCX9KtbZHA653i8c4FH0=
X-Gm-Gg: AZFdTZfmqCOBQA8WYJu8Y9dOuxnMkhouONfIFaPymXJgM28zSJ+AfHWgd+5OfUFJt1z
	tn9apF3Hm2K9pTNrC1MHaFyMUMhitOTMz3lq9PkSM5GCYDDmEFUFsiBP0RYQFNWgZPZyAOFYOv8
	qGct9gNp74V+s4l3rH7o2MUs5t6yRzODWpBESHRkWnpZCxZU4uPcZUu9ZdI+S/KRrl/yN4fjIvs
	nhPJWRiKrWnTzwigy2ysj7RAMHeA/USZCWo7tIbDgkUdmwwBb5Gsw0pHYVGGSntO+kWbNWcmoM+
	Mlec5QdykKRFkrsutp4hv5AQHfsEXuZNELapLwOS6WqfJzSRuV3Sgldr+TNVwXNJTAVjFr4/xjg
	VoVdDlwUdQMDjhMwSlawuNl7xRmSK7Pl5IpaAjrr9FyRvAsjIQeAYRaQcb0eOO6AlZyiUNhlHCl
	0UziNSiEtp0C/RAObP0w/oAzeBBtvbYyqkyeSCH8Mii/oWIgQw6JJKyF1KVZHgZljC4f2YhUESK
	HttNvwxHVxO8KwIX9mVLKO/pplRi4WWH+WjBRsTlu04LquhWo+HCtWdw+VsoUFPR3I28Lg52Xm5
	W6GIaBfrRBKpEScqOH5Xqw7jZCveAeM+GaxKEIRp04Uj/VtK4A==
X-Received: by 2002:a05:600c:3b86:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bc0ed408abmr125070405e9.8.1796913578944;
        Thu, 10 Dec 2026 06:39:38 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:38 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:27 +0100
Subject: [PATCH 04/14] ASoC: qcom: sc8280xp: fix the lpass-cpu links
 handling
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-4-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3975;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=ptQycRLh0+LlZ7iir3UiJ19aIt68vo8GbwoALcmYZbA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmhiB+b9lk6lW04UuI66aiZ9GRISaA5Rm5l5/OE
 glZeIEeJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oQAKCRB33NvayMhJ0Ts9D/
 4qM4zRU2KAG2ucp8KK2FKwl7/k//nkSfPM9fA6du9Q9nKaEnFYzvFyIFCyW3sB02exK16f+1FJcrPn
 fMycgZhDZOq10EAyrr85qFlZ8yvveaWncxvBZU5wVosStUt02ps4uHXCPoHtYjPjpsirjDUpGrRMrn
 dWmna/IjsybkwNRZYMuJguphgja9UaJrwvUlj1jyUaCyA7a4frpKXOujus1Gk5LsvaQpj6FymiaRx3
 CshPgRY8BIM1/jzBnuutKrIgSg7Uu/NI/UWlBVoPHFtP2VYJM+IoYEAfTbGaEv52ewt9zkVPd8mXyN
 XpGIPY1/aJRFhT8nH8WXwB5IRUs567mSsb4VD1BVphC7veq//LErRZ7IHg74GQ+DAvrfT46ZDaSetE
 YZID56WTFC8PAMrQ2zPWz7feyWkX9ZVYycuxpwnqbzYB1mkaKz3zgjQzCQIdz7gOjGvN8//CYoxG78
 koLvbpL3fKFfKG36Uy4Gqzf/crG8FQi8VM9zXEKCZJ2NEHS6gb0QyIrN3eJe2iWAnwq46Fwhtph+xx
 3AJp44x3RIoomCb1jQJkADdASjUeDsksV6HU6WlnV7VFXKabglyroKTva5mu3OKbTdfhBNR+VhxxQ7
 BYi7/YnwCJIKU3Vsoe520s0e+Br9/jQh/NAKvil42HpASP7tRaFVyBVsCRjQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The lpass-cpu init, exit and ops are never attached since the preceding
condition in sc8280xp_add_be_ops() already matches all the non dynamic
links, so lpass-cpu links use the DSP init and hw_params callbacks
which match the overlapping DSP dai ids.

The lpass-cpu links can't be told apart from the other plain CPU <->
codec links like the Shikra QAIF ones from the dai link flags, so add
qcom_snd_is_lpass_cpu_dai_link() which looks up the lpass-cpu component
of the link cpu dai device, which is registered since qcom_snd_parse_of()
only succeeds once the cpu dai components are registered, and use it to
attach the lpass-cpu callbacks before the DSP ones.

Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   | 17 +++++++++++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 17 ++++++++++++-----
 3 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 5a4c4dd1cb1c..243660c17e97 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -5,6 +5,7 @@
 #include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/of_platform.h>
 #include <sound/jack.h>
 #include <linux/input-event-codes.h>
 #include <sound/pcm.h>
@@ -366,6 +367,22 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(qcom_snd_parse_of);
 
+bool qcom_snd_is_lpass_cpu_dai_link(struct snd_soc_dai_link *link)
+{
+	struct platform_device *pdev;
+	bool ret;
+
+	pdev = of_find_device_by_node(link->cpus->of_node);
+	if (!pdev)
+		return false;
+
+	ret = !!snd_soc_component_lookup(&pdev->dev, "lpass-cpu");
+	put_device(&pdev->dev);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_is_lpass_cpu_dai_link);
+
 int qcom_snd_chmap_to_q6(unsigned int pos)
 {
 	switch (pos) {
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 6ce8aeeb9ab8..45c938113987 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -33,6 +33,7 @@ void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
 int qcom_snd_chmap_to_q6(unsigned int pos);
+bool qcom_snd_is_lpass_cpu_dai_link(struct snd_soc_dai_link *link);
 
 /*
  * lpass-cpu links drive the LPASS interfaces without the DSP, their cpu dai
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index ac3a807562c7..ac211f01caec 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -660,6 +660,18 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 	int i;
 
 	for_each_card_prelinks(card, i, link) {
+		/*
+		 * lpass-cpu links are plain CPU <-> codec links like the
+		 * Shikra QAIF ones, but their cpu dai ids overlap with the
+		 * DSP ones.
+		 */
+		if (qcom_snd_is_lpass_cpu_dai_link(link)) {
+			link->init = sc8280xp_lpass_snd_init;
+			link->exit = sc8280xp_lpass_snd_exit;
+			link->ops = &sc8280xp_lpass_ops;
+			continue;
+		}
+
 		/*
 		 * Attach the ops to DPCM backends and to plain CPU <-> codec
 		 * links, which boards that do not route audio through the DSP
@@ -675,11 +687,6 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 			link->exit = sc8280xp_snd_exit;
 			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
 			link->ops = &sc8280xp_be_ops;
-		} else if (!link->dynamic) {
-			/* DSP Bypass link, neither a DPCM frontend nor a backend */
-			link->init = sc8280xp_lpass_snd_init;
-			link->exit = sc8280xp_lpass_snd_exit;
-			link->ops = &sc8280xp_lpass_ops;
 		}
 	}
 }

-- 
2.34.1

