Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728657;
	b=m6ymcGB6CZgxlrAixN5qfr7/lQDhc2yqsQO/GM8BcL0A6FzYVSNHEzWJ7q68Y9WJmzrv
	 rvtAdHChAxLsXP5T+yoV7nXekeh9nrg+CreoR19BJRVgLXdFkQxOU/EWtsI9Ob/usOLK8
	 gtUL08aMshC17tF53m+MVvHMIy0Q/Po7fEVEuZhMKAKy6HX6EYJpgK/UDnqEFqTPIXeKB
	 bIAsAc+x2dbWAC2UvJxeFi4HutURM2UVazfXdKTB3S7CdQdSkCBHNqnQpOjEUd1Oy2rl9
	 oQeHZwcGHP6DUNBIPL8HAfWExLR8kRfCp8bKrtc5YR87sbbZjzqgh9Oql4rP+AxUpqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLXPiTSp0ySkvuQO+w+duq9HM6N6zc/5KJ7CTO8E994=;
	b=MEEn8wMFll153+vvjxvIR91LCkAoFUb+fyNreUSkkm1Amvv3gQQ6wkAMnNMjWZBszeOF
	 0XOHR/m2pDh8ToVuM7Et7+LDvIutx7lNvGzBalK4SAa+SzpFUtFpwgo+vavobiS1+IHMm
	 tEeBr3aXpAcCz19z7ItimLmF6QySNEW/N1Kp0a6NY31u3wt1dOGffAXe0v8OGCNi0uY/h
	 J1DnT/5jq8Tqvubg5oyMwTxoioqZXSxlVtpLVO7Vj1tXJh+jrrV47UcK6A5KSbeGRBsly
	 CqqX8iUFvw6A8NKlQijMTwZDj+qCqvfX3ctkJCzOQw71Ckd2CgAmH2GXfVruM/+mFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLTmztOq;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B476606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B476606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLTmztOq
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2f59de176so3452137b3a.2
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728657; x=1797333457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLXPiTSp0ySkvuQO+w+duq9HM6N6zc/5KJ7CTO8E994=;
        b=RLTmztOqrzhpK0bx0Q+yna3XbOXslUVgz/phsrlJ1rUSoNGAVYQfxDb7DAHKP0sppE
         s3zU9TKo9k1udnuB1VHHn9W67TLT1bFIW70cIeAPHQCoaIFPwk+XfdVX+Ev2gK4eGxCG
         19WFgPmAh94dH7YHA8iHmxbsxyCqAtN5YyaW995nbUF1j9cmRqYvLSsq7JIyep9HzV1X
         44o9h5SkTS69BQntw+XDpI1DoV6O8hKA5dlIcaY8+RlqyAUCeDQrs2D17MGHg1vkuLwD
         J8UffxImd9eAdAAe/yO/AU0lwBMFHneeyxTTDorkRPJUVzUwioTeuCm2rXi7W0dN2u3V
         52MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728657; x=1797333457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLXPiTSp0ySkvuQO+w+duq9HM6N6zc/5KJ7CTO8E994=;
        b=stC3wt7dyrAvqgq9ZYVzwjNV8H+bncKauBsnJMkEHEXwX13KTRlXCHDNHh9M6PAtCC
         05B8TMwn9zcxdQdPG3sxis96AS1K1xxhpYAmn4uzeqRNQpd6U73vbUfys6cAEWuyirLm
         q2+ZphcuTckpqnL7eSX9q+jwAS4CzZumSZrg7YlAu9qpEDulIjUyPrgmjOK4+klJMAC5
         vZ1oPiAK/+cvboW1jzLiSX1vrTLjfT3kMPyiyqvO2NYm7tak4zNT/QSkcdGu6yGNj1ju
         h6y24RWlJRVoRCEvQMigAGN7O4iIDjgwPEPEEjtchAvatY7Ja2GhY3dlTm3naTURYnce
         tEiw==
X-Forwarded-Encrypted: i=1; AL+hErFdCJIl8zHNOXOEgO9/yZkH4r8GYPaFDPMcCrKY4jSgMiz94nJ6WdSi19Oeuo1aGzICGp/fJf5ObbNcSA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/YoQHzEIhyFHWe74AjXDhx/0UUcNJ/kFvuYkw/ypsjgdBzCqjy
	G79kU2zFnDEzrka1SJqEgpcKYLKZikR1QDUfSt+DbtPyrFFISGTaV+Co
X-Gm-Gg: AZFdTZc21oi1uG/gAEUy0lYAKz4bVwAiXM/79w7LTz9aF0o+49pl7VK+1ZRgK+ZAc83
	32ll4GORnOahR9gD+9y6RZHwciTofhYPAqSO3MTQG/GoWGLbhsMiaVOtJPyAwwZU3WSVwcGIggo
	ucEHB8ck2oclm97Gte9x+0iiVjh4JNYV+N2lFfn6OFeHMLl9M8XHE0hwfDAGrJQWItaqJpgWhbL
	DeRTr2yf3g3oBZ9Rcon5Sxz32pODEgSUNvJ8sSa3RdTtMFXKodrowPzl5DcTGvf3BRE49lp4hC8
	SIKv8piv/AFfZrzyAwtsMcKrxR05H9kcYd9QVV6C0q+7YkZZV6THxz4Iq4IJXq83sR1mUQuyIPP
	hFzyC4bkJBUDN8ackxd6n5DQsML/NVtWSgWpX6JkuFshZDeNgtZe+a4vv3lsalEOH3hMUUa0oZe
	DRGO/5tKTLzRJvg1hAqwUbbMEZnQDNz+AC8iCdeUXUiwMcwA/9ncDCBnMV5tD3jHlnE5OF96G8u
	JpZ2Iqp8hrXYc8fj9yc3KQ7V783frY4HXM4LPbb8wYBiQw971Uvf58iSXnzIcK5QRDjZo6OD8tq
	Ha8MUio+h7nCpdziG8/x5J8Jg4gl3iesy+o9oDQMhBUkW1erj5QDol++Nb66nH8wVMlDUFsiWoL
	lRfEuytpXmEq8nwnFIHBUrsxAV7ub7+qXDfvsoByN4Xap+xVPuclvLmuxEPiKDA==
X-Received: by 2002:a05:6a00:4199:b0:8e3:dbd2:2b54 with SMTP id d2e1a72fcca58-8e3dbd22d0cmr1601159b3a.3.1796728656810;
        Tue, 08 Dec 2026 03:17:36 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:36 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] ASoC: Intel: bytcht_cx2072x: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:17:14 +0800
Message-ID: <20261208111717.1433-2-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111717.1433-1-shyckless@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

byt_cht_cx2072x_init() enables jack detection on the codec with
snd_soc_component_set_jack(), but nothing disables it again. The ASoC
core used to call set_jack(NULL) when removing a component, until
commit 7db53c21b1c3 ("ASoC: core: Remove invalid
snd_soc_component_set_jack call"). Since then the machine driver has to
do it.

The snd_jack behind byt_cht_cx2072x_headset is freed when the card is
unbound, but the codec keeps raising jack interrupts, and the jack GPIO
that cx2072x_set_jack() added keeps reporting them to the jack.

Add an exit callback to the dai_link that clears the jack again, like
the init callback sets it.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcht_cx2072x.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/soc/intel/boards/bytcht_cx2072x.c b/sound/soc/intel/boards/bytcht_cx2072x.c
index 0a7e6d2e37cb..ca7442fa5cfe 100644
--- a/sound/soc/intel/boards/bytcht_cx2072x.c
+++ b/sound/soc/intel/boards/bytcht_cx2072x.c
@@ -103,6 +103,13 @@ static int byt_cht_cx2072x_init(struct snd_soc_pcm_runtime *rtd)
 	return 0;
 }
 
+static void byt_cht_cx2072x_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(rtd, 0)->component;
+
+	snd_soc_component_set_jack(codec, NULL, NULL);
+}
+
 static int byt_cht_cx2072x_fixup(struct snd_soc_pcm_runtime *rtd,
 				 struct snd_pcm_hw_params *params)
 {
@@ -196,6 +203,7 @@ static struct snd_soc_dai_link byt_cht_cx2072x_dais[] = {
 		.dai_fmt = SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_NB_NF
 					      | SND_SOC_DAIFMT_CBC_CFC,
 		.init = byt_cht_cx2072x_init,
+		.exit = byt_cht_cx2072x_exit,
 		.be_hw_params_fixup = byt_cht_cx2072x_fixup,
 		SND_SOC_DAILINK_REG(ssp2, cx2072x, platform),
 	},
-- 
2.55.0.windows.5

