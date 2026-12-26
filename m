Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305458;
	b=iOF0L+awunhO/AAryhOUWrdODZWM3WROuVvfKKo5m927MUrYbt3SUh9ELC0/SHnfGu/a
	 Az8us6odkLFjL+/5vpTH7cJoICiN+NUzKEfQQVo90dCuqHd6nsDkYPsIHNKL4gfpi8KvD
	 rvwdzoD5MLw1DUipdZZ2FnnOv/dWPdNlfm3W/hTr9tcLbEox0qSuqWxhv0JDE0iZd7KmD
	 HeHuncPkc8vncNPWkv91VEhHVPujd0HHUroJGJhKGQM6vjjVQZ3ue7C6+IS6hjs3C8EFg
	 +/EooNZOTWv62h14oxX36owfNXynK5iI5DlggZX2Wv3zBBaLjYZMb7GhL106tP/mQ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
	b=A+nSW4dD3+L9bQxlnF4BIPGOm9maBy+oL+LzVv2pwuhnM19AaIsM5JZDLdgY083Ifu8n
	 mtAEXlgHbX0t2x18MKF328kCL3HegvfePnHZbd2Bch0NoEf+hmYiLIpa2yyt2xWawJZEp
	 L/TisvDy1Ww70aejoJhBvTJ855n/2umeFKjkfn0wwfv6nmYLjCU+PXtiClCHOGg8vwK8Q
	 1jJyA10kcOJqz5Byjar6taq40q6Tp+unCvW/sg0O0YgFgZ13Wh92yFj0UUoxlQQxMOBD5
	 +YWaoAfF4vzoaN6TOHB8j0u0Cfc0uU4aDoERQ0teFBAM/xtTAy3Gw168xw7BRFl9d6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpqEupES;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DFE606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 17:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9DFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpqEupES
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso35794105e9.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 09:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305456; x=1798910256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=vpqEupESkpAsyBqngkVhEUFv1SjD7XikQKApPPBYeNexs1UwxfZSjrZl9lyNZ1WgOF
         o8XAFvjW5F+dLsd3o5ftLLNF6GAgcC/mCxYb77GjeF9k1pS75MN2otxQ4BwpsGQBC7Fj
         5AuzNLFmPh8Pa7Rlyl/qfgdlgusYR7EjyD8DOrVXGs7XkBl/08YmGRfYbkBIa4tIpGPL
         JhufePp5l0RJOIuxObUQgx1GyCd3voCc5SLzsG68hBLlph12R5SzXFSGA3tdxbn5uDES
         oMtasl3QylJbB10819fPgUtgMiW7/9OtXhSpY+Lb36gUDonXsIpaqLmpesTpF2GVpMtd
         Au0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305456; x=1798910256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU0yxe8SFFRSu9cFzMcF89FP6AjgWaWP0PtBk82SuB8=;
        b=PdvfgvFHjLUxVFwN4furXc2pDx4cOUTdwarax0p6YYYE6S2LxP5ehglI7pbPkM8n9O
         OU8sMp9/uXd8XkqB5ZNzwdcC9Ks7juFZ04Zbo9Mk/EZngEzZlfMlJahseZC1hEhMTTVq
         t0Rwl6UmtKfbtVDF+1nHGfD35uT4WYxjrEOqMeTpw3fKfBmekxlJG7FGH+FF8USlQCr2
         AghEa3ItZV9ygsbmEjZNm5N2mpi0C6xNLILV3E2rHNQlAVeEVBPV61fT6EPZHOkH7UPH
         XDRXD6bxEkzZ9+8y4TC7pu1IRpHf4H/SK5wBl5Bw7K/cpoct2m/jrFV3yVNQKcw0gtFS
         xWbw==
X-Forwarded-Encrypted: i=1; AL+hErG2ADmY/RxKlXDXe99xA8AQ/4mIBBBWWONEdZw2hxajZg1unR06XMGnc0ZgZwyDYY8+bIzEpXDh9oheng==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5kstv6f6AYNiVayLPzD0/8oXudjEKDpt4/HlUKY8RouvkLeJT
	DhlYvOUDH4DO9fDmcDFzc5JaRcATmQQSnDVtSC9Roru1kq7hep6j1uI5
X-Gm-Gg: AZFdTZdmvYLb0Sf7/ek8O942nhuLAbu2ljloEk/or/czGS3it0zJjKzbFdcbqQEhYDN
	golRspnMMYzCeeFsNbSWUlZbbkfmk8QOGDwMkXP0YfAN/nIl9xOemci0rQEE0W32Lrpg9fJ//gO
	vX4Rp5+UgcwZeTGGTUZ0eyU/n1xoGfpqHk4ShhEg30fn3mKIq8Y78CKBD7vcajP+97Lq+XoAvIG
	UIPFnaPuLCDwk/5vvJmaX3iVknKDwGX/tokk22s05ZwMMM8a/5wJB5L+PB1YOyRdr94Y24Nunyz
	vb4x8VEQ7hhZq/9MRlEm1sikBg1ioRyxYtnFMuELX2/IoetadlbCiDFkhHKQrMRquE14Xz+VND7
	qsz1nTfaqrVaFifIccQFUT+dxIR/l2OFzZ8m5YC/ZnOz16FcST8f34xPF5hz9u4/9PoQrYinl2s
	+leXbcSzoxb5KJ6vd39YcgS1cAKVCZsW0423hnFRVgsrRVDdgp+mYBW4ubd6HpRtIYPW8vscxgG
	w3jO1X0//naBEF550llotRaE/jTmV1+whYhQsD5TFKI7jfZ1D1JbOPcWY1TBK6TPHaz1un+wsXD
	fzWk9HGKSlbp6dFAV9iUfVQveff8ViymSLMeSMv+FAFsAJJF2UIJTZumJeO9ZElVF/e/PqEOVw0
	qziSpvrC/Q7V5hUUwAbCaCNF8MOosbDUvCA==
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr261650295e9.12.1798305455761;
        Sat, 26 Dec 2026 09:17:35 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:35 -0800 (PST)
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
Subject: [PATCH v17 06/11] ASoC: rt5677: Propagate register transfer errors in DSP mode
Date: Sat, 26 Dec 2026 18:17:12 +0100
Message-ID: <20261226171717.1271512-7-mauriziocasciano7@gmail.com>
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

The GPIO callbacks rely on the volatile GPIO_CTRL2 register to
read the pin direction and output level. A failed transfer can
currently look like a successful read, so a consumer can inherit
an incorrect state or a subsequent write can modify other pins.

Check both DSP data words before assembling the result. Return
errors from direct access, private register selection and data
transfers. Also propagate reads on the physical map outside DSP
mode, as the write path already does.

Sashiko identified the DSP path. OpenAI Codex assisted with the
implementation, fault tests and commit message.

Fixes: af48f1d08a54 ("ASoC: rt5677: Support DSP function for VAD application")
Fixes: 19ba484d7b15 ("ASoC: rt5677: Use specific r/w function for DSP mode")
Fixes: 6fe17da00ba7 ("ASoC: rt5677: Fix the issue that the regmap_range "rt5677_ranges" cannot be accessed")
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 sound/soc/codecs/rt5677.c | 64 ++++++++++++++++++++-------------------
 1 file changed, 33 insertions(+), 31 deletions(-)

diff --git a/sound/soc/codecs/rt5677.c b/sound/soc/codecs/rt5677.c
index 847d2f4c23a8203ea0e717a29226e01ebfce2cc1..4f13f401f506e2c501af708f7f0d6d6986f4d5b9 100644
--- a/sound/soc/codecs/rt5677.c
+++ b/sound/soc/codecs/rt5677.c
@@ -644,8 +644,14 @@ static int rt5677_dsp_mode_i2c_read_addr(
 		return ret;
 	}
 
-	regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_MSB, &msb);
-	regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_LSB, &lsb);
+	ret = regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_MSB, &msb);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(rt5677->regmap_physical, RT5677_DSP_I2C_DATA_LSB, &lsb);
+	if (ret)
+		return ret;
+
 	*value = (msb << 16) | lsb;
 
 	return ret;
@@ -682,7 +688,8 @@ static int rt5677_dsp_mode_i2c_read(
 	int ret = rt5677_dsp_mode_i2c_read_addr(rt5677, 0x18020000 + reg * 2,
 		value);
 
-	*value &= 0xffff;
+	if (!ret)
+		*value &= 0xffff;
 
 	return ret;
 }
@@ -5002,45 +5009,40 @@ static int rt5677_read(void *context, unsigned int reg, unsigned int *val)
 {
 	struct i2c_client *client = context;
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(client);
+	int ret;
 
-	if (rt5677->is_dsp_mode) {
-		if (reg > 0xff) {
-			scoped_guard(mutex, &rt5677->dsp_pri_lock) {
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX,
-							  reg & 0xff);
-				rt5677_dsp_mode_i2c_read(rt5677, RT5677_PRIV_DATA, val);
-			}
-		} else {
-			rt5677_dsp_mode_i2c_read(rt5677, reg, val);
-		}
-	} else {
-		regmap_read(rt5677->regmap_physical, reg, val);
-	}
+	if (!rt5677->is_dsp_mode)
+		return regmap_read(rt5677->regmap_physical, reg, val);
 
-	return 0;
+	if (reg <= 0xff)
+		return rt5677_dsp_mode_i2c_read(rt5677, reg, val);
+
+	guard(mutex)(&rt5677->dsp_pri_lock);
+	ret = rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX, reg & 0xff);
+	if (ret)
+		return ret;
+
+	return rt5677_dsp_mode_i2c_read(rt5677, RT5677_PRIV_DATA, val);
 }
 
 static int rt5677_write(void *context, unsigned int reg, unsigned int val)
 {
 	struct i2c_client *client = context;
 	struct rt5677_priv *rt5677 = i2c_get_clientdata(client);
+	int ret;
 
-	if (rt5677->is_dsp_mode) {
-		if (reg > 0xff) {
-			scoped_guard(mutex, &rt5677->dsp_pri_lock) {
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX,
-							  reg & 0xff);
-				rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_DATA,
-							  val);
-			}
-		} else {
-			rt5677_dsp_mode_i2c_write(rt5677, reg, val);
-		}
-	} else {
+	if (!rt5677->is_dsp_mode)
 		return regmap_write(rt5677->regmap_physical, reg, val);
-	}
 
-	return 0;
+	if (reg <= 0xff)
+		return rt5677_dsp_mode_i2c_write(rt5677, reg, val);
+
+	guard(mutex)(&rt5677->dsp_pri_lock);
+	ret = rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_INDEX, reg & 0xff);
+	if (ret)
+		return ret;
+
+	return rt5677_dsp_mode_i2c_write(rt5677, RT5677_PRIV_DATA, val);
 }
 
 #define RT5677_STEREO_RATES SNDRV_PCM_RATE_8000_96000
