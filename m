Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805490;
	b=Kwh4CfR6ay2PH0howy4JNjfZMrJVUeMG6KbM7jhhdPBBhJy6wO9mnLsYapgIjCOt4mpJ
	 t8BBV1w1EXxPEylpSv+HMr5eKjnnZaEch/hY2W7w2tag051lbMQsEsuLTxCSZIWkgStX2
	 zvPibQVNbTntl/sUTwMvaKqIG4rf4bTNqcXTF+2fgcKfxgfavpza27uBc2GmvzeZt01ln
	 gJmFe+nBnzv4xBsUeMZDKWGh+AkO2q9tQGFawWKmC1RUbVcI2fxO7NQTkzAi++j3bcTZI
	 Vn4bmFcvBauvoG42Kz9ft/TXgflhB8GAiV7QGZTe21Ba8NGH8cq/8AcTNUE721E3Zlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=;
	b=EFfKbYwXQUUNV/fN5z/te2Ej/0/hfLQp6vJ8HhQPmUYOic1RLf9U3B+JER/Iv/aulfmO
	 iT6HFzgcvwjL/uaC2bN572kqajbST7IffGo+rKTfxRsagfJBlqJRWtJQuRGWnKcdmzWYq
	 Z5YSfAqdWPl0PXJtybw6Qao3sAHy+rx0VQnVhsoB0UbBpZ5PPyA4f7EqGtMPXrERm8e0h
	 qj8YmDrdwDQ/2t1RZo3vDtukxrp44ThPK+gd7T0GvuBhQHPdMV80VbjsPUY/xc44F/tRS
	 1rGrhXjzzDdm4vAhuMnEFjmNQl/eHHM0genaeTgde/KVXD/TeXW/5EoiUPlkUrAF2KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8FhQuSp;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E18606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 08:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E18606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8FhQuSp
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so259243c88.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 00:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805488; x=1797410288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=;
        b=f8FhQuSpy0MG1/lRpGyZaTvAza5j8/7hT2HNgBEO2DEnrkYwimd/iwMBrN18Dcp/os
         4qJGRFv/4R4Cv+3xYi18sicrWOZl4lYARMYorQJV6wj9XTXimah8gICKAVDbeX+GrT5n
         z22Vdu28D9Die4A17opnJtQs2CB8mgKsfDgw6fn0E3VsAdCjk4E+ldy4cdPQk2Nx5g85
         kU0glZf+JhUiqzo+uMk5bN67Qza/heilteSODrrhAi77cqow9mZASdlXI4q2vbxSAZB3
         3eiT1YUp3+Ai9P/1KdT/JvwEEDDo6wgp+zOlp8yMECPHM+pfEGQ3OGAm60GgK5P/wOL+
         gyFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805488; x=1797410288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=;
        b=IFcWk/oHa/NIIkyMu3oTzkhOmO0/afH/j4bMUCVco9AR/7vZZBoktG9pKzt6omTLKZ
         ozJyuGs02ORW4m0Bz+DLDKg40K3GiN7Kuq2NPPF2vI6pg1+ExcZAY3kkJO3BOYtI2dhn
         V0FScDtGtkm5xx0X0SueM3Rax0BAvYMtjMgBN9FbUkP7pmlFncWEBE51cjqovrDwwddI
         mdoXKoiB90VdXMiM0CIsX8FwMVwA7ZbiCQrgY2D03RbiJMcIDs5T5XLxPM2bOArcTrG8
         ahRBCvK4y815Uy0TW1kW975qswZWvQOiTxzFrEBbFASvWwwvMmfPxTpR79EiwxGSUgPK
         PzbA==
X-Forwarded-Encrypted: i=1; AL+hErHwwWVt6U4eGfGad7e67s1zwpCxTXW3z9HCeiF294EW2sYIOs+FxPJIj36FfS+4V8CQAXn70jaOCq5K3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8A7vH2PWtu0nNoSafGHQDEq/eE4YUyTqmrcc6aRlciVhh2wa1S
	B/nyCLSSE0NlNKDfcnF9sgtzUQrxpsjzOtNTvNssPjkhkL/VUXQZIERr
X-Gm-Gg: AZFdTZekcxqD91sUz5YfGHpFMNY/NG7jPwDxbtKPlVsQbUavLZnlffj7wvmznXJZpn7
	B+PQatSfwu9yRgWeIN0L9Zb0j+/u1j0/k0tohye0KITgEN2wJythGF++8wq2V41onnJdmCDQy7Y
	VUMYmBwDQZ024sDHr7ceXNY02tre99Q9eDLQTVaql3cM6ffyS52dW3PpioWGm/LHAPfTJni6EnT
	S6GSr0H0Y6qciRtRRRqBDTspdKNYPQkjqx5ZshX28VKKxXsfv5ZdNFGHwAPD6iMqvsE8WKXdl8j
	NyfISl3bTQe9uK14WnsNlxxye6kfWrUOx6WY4oy2oYS9+/EpXGNzxsNyRHdQJ0Xq8sjvGr0BI9h
	LzF0atzKAT31pEIFXxxU0fnOlLH8NTHYRMailWSVyh+LSY+w0CHgHYdbx79BWbVXmaWSDbNRKEX
	VIDTF4CByTnGC2pqhR8lWZ3d/9pSo6vVnC12QhpRFtTZW35QWE81076Zx4JRCeGt37h77xD8FrZ
	tRSD4WkIN6Z0Xq/Twn5GuBWD6mZHaEHBN2Ybw7UuFw1COXkIocLBxZjI+XfrCI3m9EeAv9KDZKa
	TFqTRiV6Rsqv3i4kUXJNzwUy/Q==
X-Received: by 2002:a05:701b:4582:20b0:15b:afce:62c2 with SMTP id a92af1059eb24-1b5fe8d9535mr1476062c88.41.1796805488358;
        Wed, 09 Dec 2026 00:38:08 -0800 (PST)
Received: from MS-A2.. ([38.103.200.64])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm6233113c88.7.2026.12.09.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:07 -0800 (PST)
From: liruijian <li.richking@gmail.com>
To: ansuelsmth@gmail.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com
Cc: liruijian <li.richking@gmail.com>,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	phucduc.bui@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] ASoC: airoha: fix DAI node reference leak on an7581-wm8960 probe
Date: Wed,  9 Dec 2026 16:38:01 +0800
Message-ID: <20261209083801.73985-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The AN7581 machine driver takes references to the platform and codec
DAI nodes during probe. It drops them on probe failure, but keeps both
after a successful probe and never drops them on detach.

Register a devres action after each successful phandle lookup, before
registering the card. The references then remain valid across deferred
binding, and devres drops them after it unregisters the card.

Claude and Codex helped identify the leak, draft the change and its
description, and review the error paths.

Fixes: 272d6e51bc1f ("ASoC: airoha: Add machine driver for Airoha AN7581")
Signed-off-by: liruijian <li.richking@gmail.com>
---
Build-tested the driver object on arm64 with GCC 13.3.0 and W=1
(next-20261207). No hardware test was run.

 sound/soc/mediatek/an7581/an7581-wm8960.c | 30 ++++++++++++++---------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/sound/soc/mediatek/an7581/an7581-wm8960.c b/sound/soc/mediatek/an7581/an7581-wm8960.c
index 03ea5732563c..3037a70d122c 100644
--- a/sound/soc/mediatek/an7581/an7581-wm8960.c
+++ b/sound/soc/mediatek/an7581/an7581-wm8960.c
@@ -63,6 +63,11 @@ static struct snd_soc_card an7581_wm8960_card = {
 	.num_links = ARRAY_SIZE(an7581_wm8960_dai_links),
 };
 
+static void an7581_wm8960_of_node_put(void *np)
+{
+	of_node_put(np);
+}
+
 static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 {
 	struct device_node *platform_dai_node, *codec_dai_node;
@@ -83,6 +88,12 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev, "Failed to parse platform/sound-dai property\n");
 			return -EINVAL;
 		}
+
+		ret = devm_add_action_or_reset(&pdev->dev,
+					       an7581_wm8960_of_node_put,
+					       platform_dai_node);
+		if (ret)
+			return ret;
 	} else {
 		dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 		return -EINVAL;
@@ -106,12 +117,16 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 		of_node_put(codec);
 
 		if (!codec_dai_node) {
-			of_node_put(platform_dai_node);
 			dev_err(&pdev->dev, "Failed to parse codec/sound-dai property\n");
 			return -EINVAL;
 		}
+
+		ret = devm_add_action_or_reset(&pdev->dev,
+					       an7581_wm8960_of_node_put,
+					       codec_dai_node);
+		if (ret)
+			return ret;
 	} else {
-		of_node_put(platform_dai_node);
 		dev_err(&pdev->dev, "Property 'codec' missing or invalid\n");
 		return -EINVAL;
 	}
@@ -125,20 +140,13 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 	ret = snd_soc_of_parse_audio_routing(card, "audio-routing");
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to parse audio-routing: %d\n", ret);
-		goto err_of_node_put;
+		return ret;
 	}
 
 	ret = devm_snd_soc_register_card(&pdev->dev, card);
-	if (ret) {
+	if (ret)
 		dev_err_probe(&pdev->dev, ret, "%s snd_soc_register_card fail\n", __func__);
-		goto err_of_node_put;
-	}
-
-	return 0;
 
-err_of_node_put:
-	of_node_put(platform_dai_node);
-	of_node_put(codec_dai_node);
 	return ret;
 }
 
-- 
2.43.0

