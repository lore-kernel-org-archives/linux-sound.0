Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643665;
	b=xwXFjGp7PGlDcAtnn8AGQNbYDoLMqFxrSpODqS+3oY16kiIk8sUYpNoATmc6PKaf//b5
	 CDxTilQ9YclLlY1hZcrmEZ4VBrcVsei912OoCICcyznyAI5vbLcVuPvtGyjkuUMqdgFYk
	 HgXdEn7ATU3hCBA7WYk2xKDxmXmlekvoO11hHhcIUb+IhGE/1Dr213GUXsbjWgMSkxy3R
	 jGY1MpZcJ5gWHKvg13IYxq9s97rXy4WLoqWMCRTfA+oA/nquAMf0pSMQYJ9TmX751BuqC
	 ihYRXpna48cP8FQ8jLBMWZWeRLOE5vmx50zeaS61mp/IaRq5YixAYwNinN71vGtoOVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vwZKyFTbZTaPwzeP1wqm4ER8rNV+DgHQwIAVAXGeJSI=;
	b=4KpQy5FH+0QNeLMz2iEDIliWQVmOque4zh1hC2UzMtbveSFS6EHZ3/WlkKiq3VW1v24n
	 wwpusByJ6YAHXi3pC0i7T56xAS2W/crky256LD0ko9V7He1fJ/TWGxoS0z2brQPRMfctP
	 JEwves6qrUpDi514TLXcA3QMN7OZzsBIvNnW8vjr3pexjrIN0Hwt8QgsCNwc+DZ3US2LN
	 WrTzu80xx/DjmqOkP2U91xtj9hiTL/0dnnFPWSZCi+ZiGVFiPyqCm9VG7cRPsYJp1+KjR
	 jAFEY58KdBIWF/JREqTfx4Fk6bWHQc95D8v4qV7Z6KdFGmQ6quDpA7xl0ixEOFVXJwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHNjmZrn;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15910606A691
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 11:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15910606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHNjmZrn
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1334149a12.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 03:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643664; x=1797248464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vwZKyFTbZTaPwzeP1wqm4ER8rNV+DgHQwIAVAXGeJSI=;
        b=tHNjmZrnGfeP3pr2lWWio+CIf8D9eoMqeAsjqPZ8n5eveNjDBUTO/uhWfMQ5pP04L8
         JRTuaqOLlrecmHNLRml6pUjZWXZ3wbG9BxAfj0EVq44QvLCzViU6MVxgmLdVD80g6age
         +nKCQ4rXTPQf8f4A8TRowQt5wKlPp07wNFmyF+7k4lx18gXoM8DawZTVlLcvgyPd/+ZS
         ELUhOFTV1nt34v4pFzNGCdpmHtfSImcVKt+VrwjQOpPFvieyA/835Q9pYUq37MZ8pQDA
         TQBcl7Xb6d5ABk4AJKBOCYSOLCtCULtKkBeey2N7JIuK5u5AENKWaXhzLoTwp8EyWFTE
         A6Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643664; x=1797248464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vwZKyFTbZTaPwzeP1wqm4ER8rNV+DgHQwIAVAXGeJSI=;
        b=HX2Eyh2XptFzgIcJc1AVvTrv6mp8b/KqXjHUNh2vEykSuc0Ga3sZAHSRru97OWPh3j
         ShgUBelONgvnxEld6TgcrZyIjBJqn44OGLcVbyL/D8fFHYEiJdXHQrg0Y7TTGB1m1GGf
         pEkAfl2GJe8mU8C9JyxXJjK+C+WFBOG+tvW0/L5QZ6pfkACGiOejx0WnhQsBg8R36lZ5
         l8TfZlk4zMajDDm+Sp6ZMOO7sIp4Ot/vSVqgkgyjDpdb362nU2ExoOhCOOyEJeSgJ9DL
         tQmdkvkhj7yi6kSzdBnko17cOi6/gY/gnQymSUNROfRXEq2syGQ1vhxdDdBfw4vCekUn
         z0eQ==
X-Forwarded-Encrypted: i=1; AL+hErFBM7T6IQ/r4vrP89HymPy1wB7chbVbTk7BpQAmGpPlE/jbCyPuFQp+sKWouXXqeXHQrHBljFAOWzoX4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/P43Gy/jJPXvnOWP4hVuxBFAXjAHbGUKCfwkwVQ77DyXpi+1i
	cGL+CyVKldZq4dgcZ/k10VYk8nErQGcpW2YnRlwDdVUA+TvX60JX10hr
X-Gm-Gg: AZFdTZfHgqlDcfYkoZ4VozmKGnKN/bq4Z1q6WZwgJ+3DyvjSGhTerzz4pbc+kTO6lSi
	+QbDt/w0iAianriyrRkFug4oU9DnrtnzGt9mb0UeP7dvHLfcCH3LNR4aMeY6iSk7WeWfmwa61m3
	As5bKQoWbdnAXnqSfN8rb77vaD+t2JhcJmHjMOJAzs4bubAP1YUJuaeQ8gCxSoAKKuFYY/SNNin
	VUeX0AQtqZgqz6M2s782p/gYI8/wCTR2bGyKKbbg/mYUU5WuVmgInTVM36+09B8dvwI7DPt6zuZ
	qqLMROyYHrWhj/IDTNQ2oXq5atgM0V0WrPr+gm3nJxvEOJ+RLgL7XDJr5uEhe09vskOP2d8orvg
	hcOEQMYzWmiOMBBwhQPSO7HTVJKGRnv1vtUAMtVXDyxTaoXfXdh9lpdfG0h+WfvDzMzNxa1ea1h
	iA9GFNKm1ihqaD4PA64hlE5HUlqClCr/JuXNBOyla7KNrZ8dZTQoT/qbxcK6IXJqAST585Nde4Y
	50ZDveWDzrxZbB/yYx5OHaePXNWlJcHdMGAe4+nu7AELytvkc84T+ol/lrjvqbckh9bfqrtFFvF
	7a9L3t0aRbN2klPVXeOj/cXEwDXB2eiD4ZKKkYKp4iTpR0+7qD3dBsIbgspuqRDDD86OAUkAh56
	SmMslRk2GqXqAD2SEel+Ri8ymazl320h7/PDcVh9kYT6m
X-Received: by 2002:a17:90b:570d:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b5e0636a23mr9272223a91.29.1796643664220;
        Mon, 07 Dec 2026 03:41:04 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:03 -0800 (PST)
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
Subject: [PATCH 2/9] ASoC: codecs: rt1308-sdw: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:32 +0700
Message-ID: <20261207114039.491528-3-phucduc.bui@gmail.com>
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
 sound/soc/codecs/rt1308-sdw.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/sound/soc/codecs/rt1308-sdw.c b/sound/soc/codecs/rt1308-sdw.c
index e8c85877b25d..a33466e76d8b 100644
--- a/sound/soc/codecs/rt1308-sdw.c
+++ b/sound/soc/codecs/rt1308-sdw.c
@@ -711,17 +711,15 @@ static int rt1308_sdw_init(struct device *dev, struct regmap *regmap,
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
-
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
 	dev_dbg(dev, "%s\n", __func__);
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 static int rt1308_sdw_probe(struct sdw_slave *slave,
@@ -737,11 +735,6 @@ static int rt1308_sdw_probe(struct sdw_slave *slave,
 	return rt1308_sdw_init(&slave->dev, regmap, slave);
 }
 
-static void rt1308_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static const struct sdw_device_id rt1308_id[] = {
 	SDW_SLAVE_ENTRY_EXT(0x025d, 0x1308, 0x2, 0, 0),
 	{},
@@ -794,7 +787,6 @@ static struct sdw_driver rt1308_sdw_driver = {
 		.pm = pm_ptr(&rt1308_pm),
 	},
 	.probe = rt1308_sdw_probe,
-	.remove = rt1308_sdw_remove,
 	.ops = &rt1308_slave_ops,
 	.id_table = rt1308_id,
 };
-- 
2.43.0

