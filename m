Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336006;
	b=uS2ZXyB5K/png6m2627DRYKM25VOXdpLuLtrnwIOWQGafV1pWHIRp/wl2BUD5uRuE24s
	 7gXN5lpQdBwUIBIn/Feha9Ffa1L8yMMarD7p61Rvwc0DC7bR0YL/TzdZItNo7doMhI/Oi
	 /oImoPkCnsca2QzSigBaVlz4qhkl/mrs5G5Z8cYfGul7vGoHtI9sXxCmLPNTBAKnZ3dYX
	 uY0qgIJ7hEe0A2NTj+n806NhfFZ9J5zZ5CRWtiyRZ1B/dFBr1dQxCGxa2FpPJC683trbS
	 tL17cHaqsfZEDUhSCdBffOHIsbfFcq8pE4tKh6cObm11EQhIb0oJz1+u0uFArSLP1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2JdgzW2WWqj43c1bo2fOeAh1g8jUQlOxOp5JlTuPlt0=;
	b=slk+woy62qVNjoqCb/tQlBMM9VT3V57PsVXZvotlEZECLKnD0ftEx88qiLoFa+eGui0j
	 f6WTvIiJShIPBS+Uw5ujluSxFGHleiimABzUINZo+EElmaSRJ3l1eOv0pFqkiCKu89ybu
	 FTDzfgfskZZGyGmm9woxPdb7d/jYnSsj0eQrOrlnv2xiGmhMhBJgtsHfzUz2qJB2GRHf9
	 965zp5EDLE9FGIOuSYr8I3gc1sZZc5/po90xc+IO0vq7+NVnFt0CmNfCNRAJkJnsprthF
	 yczcfL4B7szjtpGSaBziTvyBrtcDWfaPraWTHZH/czJBMyT2kDjVuoSG5xOv9L/TAgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3BCyMhn;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AD6606A334
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AD6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3BCyMhn
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f03eeda984so4559935ad.2
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 04:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336006; x=1797940806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2JdgzW2WWqj43c1bo2fOeAh1g8jUQlOxOp5JlTuPlt0=;
        b=U3BCyMhnMORogN0BGX8JnXBbJnadXkpcrP9OXIUw4DljHwZAyZyzmtQI9XVx1yQM1h
         2chKkmsOitOMMV8Bi1WB098QL3jWVM1Pc611LUZrck3RPl4dbpEJPcRlW+5fIL3FsUCx
         glsCMvdTgnVPXLCd06sheHRi5Bw9jrUSLKnXkRwP33qXuDgxyLspDIH5LjbyEruxD2US
         WtCvtgvZ1YVJoXNsQMSfxnsqydnPPdxl1AZedFEPi6BLbCoiqrHZ9jkwMiuNL6hnAH8C
         DFAsfZqlOfTpfV79Xt7NSDZq3NIqnh8aT+L9TOgqCJtEsoSwGzStvpEBkOkM73xLdHpb
         pTSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336006; x=1797940806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JdgzW2WWqj43c1bo2fOeAh1g8jUQlOxOp5JlTuPlt0=;
        b=o5PfqQ/Tu718VQC8dd8sU5nfqkel0HbBztrp/tlJR75J0Fjc2FG/WZbbPLLwUcxUFb
         6J/scjdm7TG6k3wbLAtPzlGbxM45QjmdGxlKCZKjtFkSxioTjm/0c42DdM5rHo0iuwa8
         kLwGHgxEC3YMgiejlwg0V34ObA4gCtfBbeamEPvrOyWkbBUl+uwX50SNrrY3ju0JLzBm
         vUTpAAhdjBxH6PM6AeKmi8XplA+YUSqThpF5I0R4aijuFDUsZg1bSYuDWxyPgn0SF5ft
         GROxtMWiZFR0kZnpsXM/OjS/+RLdAOocNUMwp9Soc/VCwmWLyPhym1BVOxQs2eXkn579
         P61A==
X-Forwarded-Encrypted: i=1; AL+hErGlF0QRVzLj4Q+7n3SZWPotX4+yjKkSibxeOz99nW3YSfz0gNnak4QC7HGYgdrML4adkvj0xE2MLlgvwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFaqtGEey0gjQIS/XfDC51DALQoY/ZMpWy2dtM2mVUdfTco0pQw
	9N2D+pHG8TiZyJlNtjFFt1wpqQQtuEWgrfY84C6E4Q0cMO25MjPp7+3t
X-Gm-Gg: AZFdTZe5QY0tulBEGw5VKWhQlE8XYoe0PA/T3TUlNd44ilCp7J0H+RV2lScnwp7V5PA
	a4eyKbXL6Jl4uSBPfnKJAr41xXby0Pl6/uDthS44QYp6lmgReI3twD12lGRcXwOawVFAQUHMku4
	tF2mLNt2PiLTMFfqV+6gPlUX9KTwzV3eIrVwuXMC5I3yQklfQSbNXKAEMr4wGxF/8Cy7QA6Anwh
	dqMvCWGbZrl7AKvwN3JgOJLiwcqzAn/ZV9s1mhz7lyVfSqroOLZdkuc8xRAZkSeej5dDsNO2gqd
	/r128dICoFIQNkLvoA73wCrJOwmBP4vp0ez4DuvoYajmzdJLiHErt28bMO+LcohgDVVjV5z+umw
	1SocKfyhLWGQGw9YNvETVZwLmIHXwGfU2SNVDETaRv/GvPi1hF4vdyw98esI47tSBALf8YKif/0
	frHKAfz0GzUMyz4bw+VSXc824as4zLttrhM+5uchUOHZTTRuFB2WTk7yOKlvQoL+JIN/aXUAq3C
	SeWbIVt7E18phhwuw8H6pDrUqYw4eiGSzDWoY4vgnByQAUL+Lex/ufxKVVwmKaRNBA5AJYmhgy3
	jdhnfhKuKu2+ryDnK3T235Zu8sZcyZ+IODZglX81txy3z4c8YRKGq4ARWnYh92Iy9dQg4lPHC0j
	7ywVvKa9Sy0qYFKfPgUsH+1Qa3gUYnkWaBWiqflidSm1k
X-Received: by 2002:a17:903:3905:b0:2ef:f656:2db8 with SMTP id d9443c01a7336-2f4a92b87edmr80059225ad.30.1797336005489;
        Tue, 15 Dec 2026 04:00:05 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm17117205ad.16.2026.12.15.04.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:05 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 1/3] ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ handlers
Date: Tue, 15 Dec 2026 18:59:43 +0700
Message-ID: <20261215115945.207942-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215115945.207942-1-phucduc.bui@gmail.com>
References: <20261215115945.207942-1-phucduc.bui@gmail.com>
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

The SAI IRQ are shared, so the handlers may run while the device
is runtime suspended, when the regmap is cache-only.

Take a runtime PM reference with pm_runtime_get_if_active() in
handler and return IRQ_NONE if the device is not active. This also
prevents the device from suspending while a handler is running.

On SAI >= 2311 in slave mode, fsync lost/err detection is armed in
prepare() and only disarmed in runtime_suspend(), so it could fire
while the device is already suspending and stay asserted. Disarm it in
shutdown() once no stream is open. RK3576 (SAI 2307) has no fsync
detection and is not affected.

Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Add a Fixes tag as suggested by Sashiko.
 - Disable FSYNC detection in the shutdown callback.
 - Remove my own Tested-by tag.

 sound/soc/rockchip/rockchip_sai.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index 866b68cc706c..5ed6eabdb070 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -911,6 +911,14 @@ static void rockchip_sai_shutdown(struct snd_pcm_substream *substream,
 		return;
 
 	sai->substreams[substream->stream] = NULL;
+
+	/* fsync detection is shared by TX and RX */
+	if (sai->substreams[SNDRV_PCM_STREAM_PLAYBACK] ||
+	    sai->substreams[SNDRV_PCM_STREAM_CAPTURE])
+		return;
+
+	rockchip_sai_fsync_lost_detect(sai, 0);
+	rockchip_sai_fsync_err_detect(sai, 0);
 }
 
 static int rockchip_sai_set_tdm_slot(struct snd_soc_dai *dai,
@@ -1353,6 +1361,11 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 	struct rk_sai_dev *sai = (struct rk_sai_dev *)devid;
 	struct snd_pcm_substream *substream;
 	u32 val;
+	int pm_ret;
+
+	pm_ret = pm_runtime_get_if_active(sai->dev);
+	if (IS_ENABLED(CONFIG_PM) && pm_ret <= 0)
+		return IRQ_NONE;
 
 	regmap_read(sai->regmap, SAI_INTSR, &val);
 	if (val & SAI_INTSR_TXUI_ACT) {
@@ -1397,6 +1410,9 @@ static irqreturn_t rockchip_sai_isr(int irq, void *devid)
 				   SAI_INTCR_FSLOST(0));
 	}
 
+	if (pm_ret > 0)
+		pm_runtime_put(sai->dev);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.43.0

