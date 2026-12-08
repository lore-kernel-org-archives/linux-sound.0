Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728609;
	b=kf1pMhp1ZrPRsam9sCAPx6oOnREiEjjkXOdh6wuCx5nVovOAITCeZl986mwgMuMyxwrS
	 8nFjLIvFf20RhG0um3X1WiXlnu82dx45ztblt3bDkBeS6n5itB+Tgpkn2bIweO+O80VS5
	 xlPzwO3Gx+D0Sj2V34s/taC3mrV/dbDdwGg1hPVJ+KnxgLwqN++cwIZlUwRkozX/GEelt
	 tBFILhj99U5GzIkb2NOX21FwPBclTg/UrsLqd+fIU5efDxMVZrpPu+f2LF2n7tOpg5Tpl
	 0FqhnMVMPxo6HpmLbvezIEhHMfqSsoscsc1uIpKPEoTPDOaViQ1eIqLOt7q7axgRELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVmBphjQTu73+HfmXuJP2xhlLh9lyG+U8333/8I0/+0=;
	b=AVBNkwG9cfbZ36CRkl5M0xdkF4U+cxuQzdKu9XvVfM7YN5jYLAt2QFfQm/QwWCLzpiNE
	 wdnRQD+Q4mazsE1fGGjUKWLOMxXOsk+ZocY57shCeXP7S0snR4ApzidxBSo/iShJnIJx/
	 PeuQFk+TXKJFD1OzwGahNSBRF8WsQ03JF98b1N1w+SrRWHGw1DC8lZ4kxXYc5qPOIXeTY
	 H89wT5heAX6RQLwAILnZEkgPiU46YOv/JcPX3eEZ6THACLbzGdDTJ6Ic3DRQcWuclKvHG
	 ydUeVCwMsbbTb+NMZ0ye3nv1+eul8ke4uBLZ2bxvz+3Uvk0w8q+g9TBHy5w2M6FiJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuvADYlk;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF390606A330
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF390606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuvADYlk
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0918f9e6cso18085345ad.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728608; x=1797333408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVmBphjQTu73+HfmXuJP2xhlLh9lyG+U8333/8I0/+0=;
        b=cuvADYlkr6AAhohpBkdAnkid8aq34gWzTa5lUI4hnjocHD6aNO2PbirkfJ2UHtK38i
         NA/HhLBEBVAr+7nK1ITAalg1MKC4FrxL184rY1TKK5sRi8S+0+t1Bk7rsEblmOv0rSDQ
         dpAnuZVuQ/i8541QDtmeGSzWgG3wqBVfNmDNKljH6NEDazSbTMeWJX0q/SK44pMSw+xn
         pIP1SX+3YDKrRYwpjMzwtspOTOAMGk93dVYHpDN5PSf/DD2QHHDae1vORejm8GdpROLq
         U2n5kz84Aor8OMy+MZ1gzzr3wcJzcF5bL/x1mz4ZGaQAuCV00yC61TpzQm+mqLPs13Gu
         poIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728608; x=1797333408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVmBphjQTu73+HfmXuJP2xhlLh9lyG+U8333/8I0/+0=;
        b=2DMfJvucSJ/+Y3+8LDte3TILh3OhAnwR/BMMSecspRtzr4BUF2b5sSAYypoqrTDuep
         mKSpcClYcclIP1bJgqgbz/V3dvk2dx76L71/ugZuD68NQLTIsevffDLDN2BxbMwE5xRR
         SvAMml1jG6ymc6+CyPSzu5cKUUj8R+5KvmjLIp4bzvtrVBE5F+kdjzaJjxIAvCRV018p
         +Op7UDrRjclkxAEqWD/r5Oh1pb4XGCBcaZzf2Kxemj5ZQs78kDWPk+JpI/klAYG/uXyM
         yhedz2nJt9neB7vMfh9L8HxfxVVwStBz75cte4jI8jO61I8JJnShyp17uED6PfaPkNvg
         DZrA==
X-Forwarded-Encrypted: i=1; AL+hErGz2dWsHwGLQMU5AEemyfnuep3wMSacTgLhxOJvX3jFHj7tdzsBZtTaPsMeeBiF3QmPZeVHgn65LQekOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHovogX6XPbXxEDygdBSPMJ8wqYyWydWbvEUHkeiNTZJmBtl1Ks
	mhH0oEcb+YglWlNI+/g/M0SflqMvLB4OVfJkhcJQTuLyr/8LZlRM+6A/
X-Gm-Gg: AZFdTZdpPQo84bQ5+t0peCy/8wFGlvLfhpsybKIl1C7FC+vYBLjdzXVc9DkRII4cOzm
	/vstc/R2pfS/fJLqc9qQjAzJYdwkBSvwmqG1TouMTnX5MF+/rcpUiqmMQ+HSDSK+L7IC1HnnI0M
	F7yuIoAMMb7Md0mKZ0pMvl6VvWuGh2+NCyOJ4fqLRPJQP6ylPuBktXrpZkNkMf9buxxA94EWROx
	+gS8y6505mJShSA365yZGMfbu21g0FUsueWDeGI6ZPYrRyM14ubULglgcsXUfLWITU273Crtc3M
	0ahoPks7LINw3WEtLGOywGRfv7JSpyJM7ixgIyq7QSec+kyHh+UodetQVAVKaLQFWoPvUvqL5MB
	q/m0yotaChZEz6JR0i5Gio+JjbVwnZGyxWfONS4flar+MPjA0sic1VY/bQ7lkHpxty1OjlJ3J00
	kigmSWoz71piPACdKR97IIBAIr5Jx4RcomrG6MfwInZMckJFW22sEiXXJHVbLUcDEYYNPyATnO0
	bzr+hEKdOlj4UOEbIz0Ug5J6yTKKpdhdfuJTF2cOVS2CjsMXzCNxCUr3lp1l2OvxVLbizUkhTJD
	6DP3iVhK78+P7ePG5tXzIvFMwsVSS4KXqXOXNPq8n4EeEWNgwRAXhR6cAplf2pqeoyIijrvEeyO
	MeyMVNsPUe86cImOcKPhC5ZmYkL7F7vhf3fDX6HRbol0BtZU4t4fjWjtxhW2r3w==
X-Received: by 2002:a17:902:d986:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f1ba1a3e57mr109090315ad.64.1796728608080;
        Tue, 08 Dec 2026 03:16:48 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm66621545ad.13.2026.12.08.03.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:16:46 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	ckeepax@opensource.cirrus.com,
	patches@opensource.cirrus.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/5] ASoC: arizona-jack: Keep the device resumed while disabling jack detection
Date: Tue,  8 Dec 2026 19:16:19 +0800
Message-ID: <20261208111622.1453-3-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111622.1453-1-shyckless@gmail.com>
References: <20261208111622.1453-1-shyckless@gmail.com>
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

arizona_jack_enable_jack_detect() holds a runtime PM reference on
arizona->dev while it sets up jack detection, but
arizona_jack_disable_jack_detect() takes none. When jack detection is
disabled while the chip is idle, arizona->dev is runtime suspended and
its regmap is cache-only, so clearing the IRQ wakes, masking the freed
interrupts and clearing ARIZONA_JD1_ENA and the MICD clamp only update
the register cache. Jack detection and the AoD wake-ups stay enabled in
the hardware, and the MICD reference is also dropped before the last
writes.

Take a runtime PM reference for the whole function, as the enable path
does. If runtime PM is already disabled because the MFD is going away,
pm_runtime_get_sync() fails without resuming and the reference is still
balanced by pm_runtime_put(). arizona_dev_exit() powers the chip down in
that case anyway.

Sashiko pointed this out while reviewing v2.

Fixes: ffcc84b9e814 ("ASoC: arizona-jack: convert into a helper library for codec drivers")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/codecs/arizona-jack.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona-jack.c
index e549d2eb2897..5e888c40c6e4 100644
--- a/sound/soc/codecs/arizona-jack.c
+++ b/sound/soc/codecs/arizona-jack.c
@@ -1407,6 +1407,9 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 		jack_irq_fall = ARIZONA_IRQ_JD_FALL;
 	}
 
+	/* Make sure the writes below reach the hardware, not just the cache */
+	pm_runtime_get_sync(arizona->dev);
+
 	arizona_set_irq_wake(arizona, jack_irq_rise, 0);
 	arizona_set_irq_wake(arizona, jack_irq_fall, 0);
 	arizona_free_irq(arizona, ARIZONA_IRQ_MICDET, info);
@@ -1451,6 +1454,9 @@ static int arizona_jack_disable_jack_detect(struct arizona_priv *info)
 	regmap_update_bits(arizona->regmap, ARIZONA_JACK_DETECT_ANALOGUE,
 			   ARIZONA_JD1_ENA, 0);
 	arizona_clk32k_disable(arizona);
+
+	pm_runtime_put(arizona->dev);
+
 	info->jack = NULL;
 
 	/* Start from scratch if jack detection is enabled again */
-- 
2.55.0.windows.5

