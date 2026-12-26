Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305470;
	b=mbbvF6ZozX4+lZYye3tKctBCIDvfwv3QHtdQUoYpCQJIx51YUNR4kK+1cDqoe4uYHYHA
	 aTZVoJ6bcevFKAyL43dHTyUBizWaSXxV6fHgks8jJxXiB2pbjQXrLJrL0LbDqEHNDYpgx
	 cuWGirQcu/32zUwKBX4Z0xKkidXBIUlt3n7CYT+id7ClfrCfNtroZ07MHyISK8XcgC2lw
	 lITQZLEQCrzeKMCKhJRHubA85OPLjhpkNkREW1LPTbF2n/fYe+lc6Cu6OnQcCbUoMjOG7
	 HlIZRetb8XRLoaEbErHZsu7NDgPjVESNzSvG0p56rfqmlviYoNYES3gKnT7gofZwEtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xqsVdyGr+X8DepOk7u5MdO8HJ1SHxEdBy7seT6zqgaE=;
	b=eLYFUTFkDds//Tj/jXQBUxNiQyhAOLtCmwoT90TEWX/0hCVi5eOiBgVOy47pW45BNLDZ
	 5SVa4uLRT++Chx6tbAs9sb0eFeG+S6MSjb4FM8WTZtBtI3FkrALxTqtmetTW32MwihXxA
	 qGx3mJDEXZEtg9x7peq5I4aEvt7jr4pYdhey4pRJ761hPoL7IgZFXpo/Pz/SqjRexcgyd
	 Y8Ju21rWN7Kk/lZkS9ZM81R/v1/NwZQjcEaGs5xU/ma35a2UZVhWgZBex4k+zo9eJZ/pA
	 dteq3/4Knd5V3sADYmsoGluAUt7X64YTAC4B1aY6z1MUIRmnKSkJdszRusAlL1ThrBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLRd+h7a;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD219606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 17:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD219606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLRd+h7a
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so37856985e9.3
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 09:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305468; x=1798910268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xqsVdyGr+X8DepOk7u5MdO8HJ1SHxEdBy7seT6zqgaE=;
        b=rLRd+h7awgoR8XT26+q/A6QZjxtXXhcPbN7H04rLKCWEDaEFfH8jUVqdAoN5gdYvLN
         X0S+ONZrC9TMpusq606h78FYdiie4azIftJjv3rm9R3RPr8XU6UJtXFHEZ4iodHwDkRR
         R3DSHhhE3I3IJLsZM0dHTvqXhVtMHrfstZCgIaMTJcDZo7vUWLG0jiNPwn+yvjI4OCen
         /Ym+3XMtf84dssYqOS2TOAG78NA9TgD3Wh7QDmM9esYnAL3wY3NTM0wr4n+mFPEKdtDV
         F39E/90C99RxPN6JrwUikTUIef5IfMjxGuXPEEPjG97uUod/8vbKcvfxvWZxy+MWTu+8
         mtZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305468; x=1798910268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xqsVdyGr+X8DepOk7u5MdO8HJ1SHxEdBy7seT6zqgaE=;
        b=UQXOqTpb/+d+98JWOd4DEFbnSZLq4NT98P8OFT6Ud5wwxYbVe9sf0mmgYs8Gr2sb3/
         mDSdub8bqX6qhsXUl6kb0ThghWaWCrA5+/L3S5pxyyg5xQCKekAETuEz1UHpKk9mEKXN
         ESPDZ5kPOBN40SMJyBvVYf9ZKdvyjr0c0iWEcpffqUJ3cyg9gjyvubDaA9BaVeWHqhfQ
         PA20/FJ6H1KDUFq2R7MZJsZwQRdO9OGP1bSrTrGzoCcWoE+fz0Yg3noLQm4wRlRQvjHG
         uJZ/j/6IXvbB+ue4x09ZFIb3pg/f1gWuvPggFbDwMtIE1o45PXQ81I3ukaCBG56fQxW7
         r17Q==
X-Forwarded-Encrypted: i=1; AL+hErEV7storN26cEgojJgdUyNcqsO+/UdeTeasSiwGet/SuqMRZXL+WkKm3D4I1na4F2BN/cddOt6smjen0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uExBaAhyhaNFi+MHyOxVgwIaooGVEsJ5s3PP1RlCN1OgsHcTmDe
	JGXO4ImuHhgeDiWP5Q+ExNRi80ct7MHeA8lKlIeRZYyAvRmSK6NFpRlx
X-Gm-Gg: AZFdTZeKF4uph0n9+t+sV86pHZCtdh6pxP8MPKeJuqxoaRmTiqYGuOuHK4xwc8xKT7W
	XUEvzB9oCzG6p16npUHAwO3cBfUcg8Dwwtz8xsX7cXnK1shsnoW4Pd23o/cdMxz4q1KiljmhgL9
	zTK9IrUtjCfnMHyUahX28nwWshFv3IwQ3aT7MRFhIjXtOwbpd4BBEBmD6h6gv3DJE+690RDfC7W
	XpWFTyLBoAjCVkn0DiEpTDpBXHhqCl6t6WKnB1V2V/8+2vpiCfJe2BAoZFPKa324uhoEmR6zaxx
	n50/MDWQnia+PL6jQw39406cjjFPNuzefK7zy6yh2MUUG0p8/FdzlnIfNObcJFVnRIRM4+jFkFN
	KnQ6ghsKAsK/wojTi2bApTeoyLrivLrnqQ1J028u4SYAMYGIPzLVF3+rINV338xK+6BPXgh6Xkq
	sJD5kkyGGbE9XUrjMJOAen1xo+zhkq2CtMVhzuvkvQdplyha95oCmVN3cYWExnLhBPJU4zsqTbW
	82XbKkKjucV5jBUvNULEWRcqXprPhZWe9AbFrlb+p2DtBG/9BmxHrINSMdhzh8a4BiExWbeXQkn
	RYNzXfG1yqotxjUZbMD5sjkw+1WKTtqr29DWIPmAQRuh1KliKA7jtjVrFjZms4VMrSRCGeNVLGd
	3jQkn5KkuQGBh8LwduJr31FrEKoAb3hd/Jw==
X-Received: by 2002:a05:600c:468e:b0:4bd:c852:6e2e with SMTP id 5b1f17b1804b1-4bdcf8ce5eamr249510035e9.21.1798305468085;
        Sat, 26 Dec 2026 09:17:48 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:47 -0800 (PST)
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
Subject: [PATCH v17 11/11] ASoC: Intel: cht_rt5677: Undo failed amplifier enables
Date: Sat, 26 Dec 2026 18:17:17 +0100
Message-ID: <20261226171717.1271512-12-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
References: <20261226171717.1271512-1-mauriziocasciano7@gmail.com>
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
index 7257c7bdcd31bbf062c07c7bc251e6ed8846ee5a..a14561c1c06356cf446cd4e0ff96643cf8113e4d 100644
--- a/sound/soc/intel/boards/cht_rt5677.c
+++ b/sound/soc/intel/boards/cht_rt5677.c
@@ -128,9 +128,17 @@ static int cht_rt5677_hp_event(struct snd_soc_dapm_widget *w,
 {
 	struct snd_soc_card *card = snd_soc_dapm_to_card(w->dapm);
 	struct cht_rt5677_private *ctx = snd_soc_card_get_drvdata(card);
-
-	return gpiod_direction_output(ctx->gpio_hp_en,
-					 SND_SOC_DAPM_EVENT_ON(event));
+	bool enable = SND_SOC_DAPM_EVENT_ON(event);
+	int ret, err;
+
+	ret = gpiod_direction_output(ctx->gpio_hp_en, enable);
+	if (ret && enable) {
+		/* The failed write may have reached the codec. */
+		err = gpiod_direction_output(ctx->gpio_hp_en, 0);
+		if (err)
+			dev_warn(card->dev, "disabling headphone GPIO failed: %d\n", err);
+	}
+	return ret;
 }
 
 static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
@@ -163,8 +171,13 @@ static int cht_rt5677_spk_event(struct snd_soc_dapm_widget *w,
 		goto disable_boost;
 
 	ret = gpiod_direction_output(ctx->gpio_spk_en2, 1);
-	if (ret)
+	if (ret) {
+		rollback_ret = gpiod_direction_output(ctx->gpio_spk_en2, 0);
+		if (rollback_ret)
+			dev_warn(card->dev, "disabling speaker GPIO failed: %d\n",
+				 rollback_ret);
 		goto disable_boost;
+	}
 
 	msleep(50);
 
