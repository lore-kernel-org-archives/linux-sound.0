Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286701;
	b=i/WYOIRJaR5WEXdrgm7J3qLjcapmF+J8thmnJhu4CS8E3AoeOsKlt20x+M/7vXTX6b/B
	 FXlz8aSMW2MYr9NjI//A3kzAAztn9kkewjAfRCvvn8RbUGmye2JtlDTvEeypPJoR09vHg
	 kq9GegozPpcdHS1fNUh6tAY8AA9BfxNEqsOdwLRxNxQGuJubDR0/N1hq/DZ9I4i7lr4WT
	 UlSDMwLeGv43BBqJNrBMpOySbrgrhF6h8jy8cOLOS+8M4TII+372ZVgn+qIswnyLRsaD1
	 ctOG+pb0n692jfVO1wsbAKMTTXHZWWtrGt6wobIPUg9d2YjOsY8LO6s9dTHiayCglqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=xJnhhaVMdOVqBnWjJ11A5MU44eLbtjW/Tcs598jgI2XUWM2WvrqAvVX5kIOxD8Cjz80N
	 zmWZXcUn/2wW6Kx0Luwcm5YmcbzMUJD5fJXyXWKgzHlbiJZ2b16i6xFy4QSo73/kXU3+s
	 3KtB7QYkPAVjIoVGwkOopQMrIJ4K8vDkugbMtT2XEIVZH48buwHept//Haofp7jyUpdr/
	 OWHEgu/bNUz3eWWiFFEoYL1y6GDdagk25jCuK5dyK3eNyORNvRc0oROKcxcyv8q9Z5oyq
	 gNxf/SsFrMitYHRpI8d/l5RnhWTyEGsnEcBEagt0RlOWtRIsOQqBm4Nk7ff/vOZ0HGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5Zgt3yK;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEF1606A31A
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 12:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5Zgt3yK
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so21021975e9.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 04:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798286699; x=1798891499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=N5Zgt3yKyR8f2J4Bp8S7ZgFJeMtYj1vwSWZrZ3cyeEToQRGtx3IuNFrsMnErtYhSUF
         5AfMfIltgwvkbkMVIpwd1GSN8qLWpLIXx5LlpFHxJt4BbzmSosRDTeDEVQcewxoO/Lmk
         ghGNsP6vpju35NZzUaeG3nTIMrZ45m+/ffRqMGh1st1QTrEN0hWBAnDTCAKgvE3c0OMl
         IZzwLBD5Ke9VAAdwn+eDYpNpPiNlaQHIHvFmT47w8ChNv4rJf1VktI+7wQ/aYmbOrm0W
         JJZexd1G5LKULSdN+ZR6uZCUoLy/W2Qfw0B5pvxB7syYrckBtZbk3rwODo2/P861ObYE
         oZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798286699; x=1798891499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=bToaKIkSNyY35In3h0BggWgsqWSifQVPDrbvYmQRf23M6DXGitcxVVpltTCwfuBHwM
         77OLDKY17UGE/lOO/uWrvtsyQ2uga9LBOAlU9PkV3crlggchkImW1QRlDzpUt2xM72D6
         89z44kUYSTC39acls3FsbLSNVGMix4AqDc78/TvqvRKTQQTb5PKyv5Ibw64ZozBD8aIF
         3XhDLk1XWtft3YwzXIXCQ/OvR8lkaPOKLx6CqPzZafOGsyPNwuIwPYw7/zD6eQ0GPxnw
         4wpYCacyG5HBpZBOWVzCzNJ/ytwYYN+OW784QsQyLhYydbBaGGAwgnG9DBnfBG0cKUxI
         B5tw==
X-Forwarded-Encrypted: i=1; AL+hErEYQrfibHYPluPDp9tgHu71737IBivfV6JyznODbNvRz8or1dxECdFJFy/agc78sJRp+VS2XYw3Huk4kg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFChITQ4RWtCWpS0p/pCHQgB+LJgBhTqg/uzqus8LcdjHzXjfXM
	FrAgagCs5QWliz9PgV9WJ0suQTGBLoebXY4ZMEX7a8taDRrjD0Ek71d9
X-Gm-Gg: AZFdTZcJ0age76YHZHJ8VtdKeZ+0Mak+7GOeMTlvv/P8Dh4F2vx/vHciQueheRcGkLM
	JaFM0ZgRBkS3qfZdOPhl0G1yVmOTLgzgAW1KIL5jdZbVhuzMSXX4jtV15jnPRDIKW7KlAwfoO49
	EiX8iKd95+VD1onVPB1JJluP5LlW95G5ZNXGOp3IGb0ntMglon5aEpupbQBI98y3Vh29RNUatm7
	ZFK/pY7plvBfuZz/VsOVwSK4PRdAD1CZaaKP7nK/qtlztxDoq8qKhQ5I6+8ByyAmilw4A2ZhLby
	9mJxU62sVctOULW2vpqn6zWyU60EyvFjCb/BMoevRs5KPZ/XS9quL6qeNXUuRex34+AhFVvgFgs
	da1RpQkbTrDBwwoPSV0qyPFv49PnTg1a7CFD8t/4dgxB7HR8t9s/oAxSko9pM6xxhha4gpbOSiq
	bw/KfHGoi64th+9Pn4V0FnJmgWL63WRlOWrNtmvQ1ATS7cHBzjefzrfDVYhwF9T+NNHa4DiLMWG
	4dsPHi4B9h1zXXajtuAGJZtGRmjV0mTd+OMwhZy+rJZDefg6d0HI24V4lRNUXSFMak+xdv3XK2w
	BQvF1huaYPNQMp5XjV7QEIkqtSA8ekXe1iXA2T1cvjzz+1PeVY8ILZ9Yti292cAvBTtkrTm52VP
	5YY6a1jtBptGU42mtGlpA91u/JbruL/f+0A==
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr240519875e9.34.1798286699297;
        Sat, 26 Dec 2026 04:04:59 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:bb0:fa3f:683c:dd55:aa6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm235401805e9.4.2026.12.26.04.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:04:58 -0800 (PST)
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
Subject: [PATCH v14 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 13:04:00 +0100
Message-ID: <20261226120410.773986-2-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
References: <20261226120410.773986-1-mauriziocasciano7@gmail.com>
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

A jack worker started during ALSA registration can see an instantiated
card before the last bind-time DAPM sync. Waiting for the registration
lock while holding the jack driver's lock can block disconnect.
Trying the global lock also delays jack detection during activity
on an unrelated card.

Publish completion on the card after the last bind-time DAPM sync.
Pair the release with an acquire in the worker and clear the flag
when unbinding. Callers must still serialize with disconnect and
keep the card alive while checking it.

Sashiko flagged direct use of the card mutex by a codec driver.
OpenAI Codex assisted with the implementation and tests.

Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 include/sound/soc-card.h |  1 +
 include/sound/soc.h      |  3 +++
 sound/soc/soc-card.c     | 24 ++++++++++++++++++++++++
 3 files changed, 28 insertions(+)

diff --git a/include/sound/soc-card.h b/include/sound/soc-card.h
index c8d0cacbee731952f4d2f9d76d06a2b351c2b358..cabab99c4208f803ff2a02b9a69cc69e4656733e 100644
--- a/include/sound/soc-card.h
+++ b/include/sound/soc-card.h
@@ -91,6 +91,7 @@ void snd_soc_card_dapm_mutex_unlock(struct snd_soc_card *card);
 void snd_soc_card_dapm_mutex_assert_held(struct snd_soc_card *card);
 
 int snd_soc_card_is_instantiated(struct snd_soc_card *card);
+bool snd_soc_card_is_bound(struct snd_soc_card *card);
 struct snd_soc_dapm_context *snd_soc_card_to_dapm(struct snd_soc_card *card);
 void *snd_soc_card_to_priv(struct snd_soc_card *card);
 void snd_soc_card_set_priv(struct snd_soc_card *card, void *data);
diff --git a/include/sound/soc.h b/include/sound/soc.h
index b8703e4ee66bfe283f95b2a7446e4650cbc27813..c4ea38e4727f63f6aaacec31363208615c2d3599 100644
--- a/include/sound/soc.h
+++ b/include/sound/soc.h
@@ -1049,6 +1049,9 @@ struct snd_soc_card {
 #ifdef CONFIG_PM_SLEEP
 	struct work_struct deferred_resume_work;
 #endif
+	/* Published after the last bind-time DAPM sync. */
+	bool bind_complete;
+
 	/* bit field */
 	unsigned int instantiated:1;
 	unsigned int fully_routed:1;
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60ca8ecf3ba202ade4b403ac2e721a3..ec79e51b6641db4feedbe17c2de1b299b52dce6d 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -924,6 +924,7 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
 	if (snd_soc_card_is_instantiated(card)) {
+		WRITE_ONCE(card->bind_complete, false);
 		card->instantiated = false;
 
 		snd_soc_remove_device_links(card);
@@ -1107,6 +1108,9 @@ static int snd_soc_card_bind(struct snd_soc_card *card)
 		if (!snd_soc_component_active(component))
 			pinctrl_pm_select_sleep_state(component->dev);
 
+	/* Publish bind-time setup to workers in snd_soc_card_is_bound(). */
+	smp_store_release(&card->bind_complete, true);
+
 probe_end:
 	if (ret < 0) {
 		snd_soc_remove_device_links(card);
@@ -1225,6 +1229,25 @@ int snd_soc_card_is_instantiated(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(snd_soc_card_is_instantiated);
 
+/**
+ * snd_soc_card_is_bound - Try to observe a completed card bind
+ * @card: Card whose registration triggered asynchronous work
+ *
+ * Registration callbacks run before the final DAPM sync. Workers
+ * scheduled there cannot wait for the registration lock if disconnect
+ * needs a lock held by the worker. The caller must protect the card
+ * lifetime and serialize with disconnect independently.
+ *
+ * Return: true once bind has completed, false otherwise. This does
+ * not pin the registration.
+ */
+bool snd_soc_card_is_bound(struct snd_soc_card *card)
+{
+	/* Pair with the release after the final DAPM sync in snd_soc_card_bind(). */
+	return smp_load_acquire(&card->bind_complete);
+}
+EXPORT_SYMBOL_GPL(snd_soc_card_is_bound);
+
 #ifdef CONFIG_PCI
 void snd_soc_card_set_pci_ssid(struct snd_soc_card *card,
 			       unsigned short vendor,
@@ -1299,6 +1322,7 @@ int snd_soc_register_card(struct snd_soc_card *card)
 	INIT_LIST_HEAD(&card->unbound_list);
 	INIT_LIST_HEAD(&card->rtd_list_head);
 
+	WRITE_ONCE(card->bind_complete, false);
 	card->instantiated = 0;
 	mutex_init(&card->mutex);
 	mutex_init(&card->dapm_mutex);
