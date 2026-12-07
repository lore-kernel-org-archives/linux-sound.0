Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643681;
	b=j2zrwYU9vEXuZsZFuh/nw5w1t5cv93omTNjksuYewbRGz77VkdoLE+2eetIc4dAnaCym
	 S3poGZmwy9L6phShHnYDJOMjKNp/C1/PPhkgz8IYmvfGch2PNQgXeRBfKttiEiCgYu9qt
	 mTOlWr/gUEFMOBWRWUldwAlxfp6qeXwUDaMgU/CCpXUaN+fZMoQid3ZE+d8n+3r6WhW7M
	 NVg72Lx1/anUgpSzGXTRLVLEgAvTdbn8OuWXSpLAP/IBqifkgkIcUvC0Ak8a3sMzS2Ib+
	 MTIb1X6aYlOxrtVrVXIGhMre1QUrlv/VzJ2AfiQAFI5mVVGxv/ls2urM0VOC8DqgFaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mCvSrGZTqM8P15I9SSR9J6BgV6k+3TsFd4OtJ1SSsYs=;
	b=Oct+Q8f5kM6ijzmvxxa8BK27D2rHncvaHivvuNl27tM6MkPqOjqRUtOba2gwrKfY+n4D
	 FlFvgXBS0UaHmADxVKR66fzel02ha7+bnOS86SO8fWRFO0Qszt3zQ1W6opM/NsCY1U3vY
	 C3XYV1uSAKNjFn0UuMqxs2QNOyzS3BCtPOlTIfneNk6fYPgheQZUkjU+/kzUjmV5ztOD2
	 97QL2f16RgNto3g9w65W1n5PFG6bmRfEPN6ESkRD8l9P/f1ogXBk8hI/27zpy4HVVoBQ6
	 aIS/+lwE33SsHtC0Uv6hgnnzAMrmDqLgzTQS132tH5/coW2ilsSAeKCN/zh/IZfWV7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsVJmQNl;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9900606A33A
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9900606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsVJmQNl
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so1943217a91.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643680; x=1797248480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mCvSrGZTqM8P15I9SSR9J6BgV6k+3TsFd4OtJ1SSsYs=;
        b=nsVJmQNl3v0VxVSLb89yJyFdwzRUqRRGWtqWpKz/XBA80rQPJH6QZD4hhT/qfA9F5J
         RmLn1r84fHnG3clJYwcgHnteSsSC1nfTfWT1h4Pq0BJzbcqLQIhQtccpYzimUJjK5O09
         NZekCjkQnZ185t4mrFc/jymIWuLeFOTmn90nRzEG2hStc1dIbubrtWPfj4WxhtJxf9hU
         +C2UW9sL2EJpDU9sL1OMcARZ+mWvqJCoyGE/LcYoZs0O8rcC6HIu6svL1JWruyvD7US/
         dqzoI74byuY6lEgAxsJwMDSRU5lf/5QugEMlE68Cml7a1bxaSDIeFcHO50Cd75yCEy0g
         kdxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643680; x=1797248480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mCvSrGZTqM8P15I9SSR9J6BgV6k+3TsFd4OtJ1SSsYs=;
        b=HpNv4pmZguf4/fDzt4lxD1vq6MO3i/YG6aqb6k01oe6LwlyjuNBoRrxS/yQbXnpM04
         fgTs96gCKcvZeZM3iTVA7v2mmJ9IhlC9bpHDPsTkh7XIwRu/xK4454ApWQRjPB87dEiF
         xjHGJw+HutOmUd6WvK41ocrsz0Woi0UwNu6k3a8vwHp8QowpuViE27RO4U6GeAJe1UcX
         3m1vFRyun6UOFr3+Yl7xGbRvSJwIGic/+h/3J7FQKXuGHaeBTXqM/cZXsCyfJO6Ijvyq
         RWjH+Gxm44g6OUL1zg076sRuROuYG4gCNLCipgNuTcCgPYMqex0/BTb1kGepA7veeerM
         rJBQ==
X-Forwarded-Encrypted: i=1; AL+hErF/09HRKet1ZSxGS4FZL4kWwmOQRVRhGEU27mGxmIKk9LBrNJXW39YaUbmow968+QkXc62iCfj4CMOg+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHh0XRgeh7NdW4UqpSdyk4fH/VpGFGrqab1o/mEsd8P+STmS7z
	waXewW+M+vuan/fRea7gAMWq6Ob42/bEy77X2IVDvGljepZT4G8tUq3N
X-Gm-Gg: AZFdTZdnHohcn2vXvw4BNifnFMCpygXb18VhaaP34V1kwvVW9pNRphdaRAB7Dj+3Pxg
	DaeTxG8XSUBASbQCL787V8rl2iXWEpS+zcLqPmwbRjs4xOparjJmoheRglRYRWMmFXlfRa2wGK1
	9NCAgcLuT/JKO274dzEohunsbfC5nd2Hrvg5MG5FNN1KOLeSNgV1twBeCd8BC1J6mZsJy6S8vL8
	IpsH5eC1mWm95YTQ83D14KZo07GA5YH9B2mWnf6dbmG6+vaM5XNsLJ0vUYvNjsx/FGINM4J6dEm
	uvwuUGl9FOVWioePfMz1H/miltV/t+PGLkPdHywqKN+s3LcGXk78l0hKC2IyNY2jF8e2mSCjRov
	oZpkflfzkDXeI54TjCE/0Pr8KYLFrIuZMsztvEBZCG12VYdBEgmkNKDFlRdHiLPnDdiEPi9YfTk
	0NIsjFJkgtIpogDVtmKIHa4iUw7201NnYAQLgYKKy2GdukW7lk+50wAjM/0pGnQHVKypCVYEv8b
	QZCFYWbBugJQlUgEHCTY2c8u3eqGxgYBGPJv02fAqDG9ptxS11ysObXZoxouViM5G3PsSLTMtzB
	pHpIQ70XDW5QqDdZPA38+Ac1IskRMqwp6KahOr5pdMHgDTqwQNDt+pAVquoOMhrdOvISXMhfUnT
	eLkRQ6JRmyNvmHydoBRltL85J5LQxcps6vb2+SD63WGoiv1QirwZ4au2Cbiwo9pC5wA==
X-Received: by 2002:a17:90b:58c5:b0:3a7:3474:b1ee with SMTP id 98e67ed59e1d1-3b5e06a4e51mr9386031a91.60.1796643679825;
        Mon, 07 Dec 2026 03:41:19 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:19 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 6/9] ASoC: codecs: rt715-sdca: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:36 +0700
Message-ID: <20261207114039.491528-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114039.491528-1-phucduc.bui@gmail.com>
References: <20261207114039.491528-1-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt715-sdca-sdw.c | 6 ------
 sound/soc/codecs/rt715-sdca.c     | 5 ++---
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/rt715-sdca-sdw.c b/sound/soc/codecs/rt715-sdca-sdw.c
index 49926c6d420d..7394e8eaaebe 100644
--- a/sound/soc/codecs/rt715-sdca-sdw.c
+++ b/sound/soc/codecs/rt715-sdca-sdw.c
@@ -189,11 +189,6 @@ static int rt715_sdca_sdw_probe(struct sdw_slave *slave,
 	return rt715_sdca_init(&slave->dev, mbq_regmap, regmap, slave);
 }
 
-static void rt715_sdca_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt715_sdca_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x715, 0x3, 0x1, 0),
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x714, 0x3, 0x1, 0),
@@ -261,7 +256,6 @@ static struct sdw_driver rt715_sdw_driver = {
 		.pm = pm_ptr(&rt715_pm),
 	},
 	.probe = rt715_sdca_sdw_probe,
-	.remove = rt715_sdca_sdw_remove,
 	.ops = &rt715_sdca_slave_ops,
 	.id_table = rt715_sdca_id,
 };
diff --git a/sound/soc/codecs/rt715-sdca.c b/sound/soc/codecs/rt715-sdca.c
index 15f6a97044d9..503c7715843e 100644
--- a/sound/soc/codecs/rt715-sdca.c
+++ b/sound/soc/codecs/rt715-sdca.c
@@ -995,17 +995,16 @@ int rt715_sdca_init(struct device *dev, struct regmap *mbq_regmap,
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
 
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
 	dev_dbg(dev, "%s\n", __func__);
 
-	return ret;
+	return devm_pm_runtime_enable(dev);
 }
 
 int rt715_sdca_io_init(struct device *dev, struct sdw_slave *slave)
-- 
2.43.0

