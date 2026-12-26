Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305447;
	b=uCnn3NCr8X2rfOjVWq//d3HKSy3h6Ful3rufuGlPREnclkk+NvGnpfsVgdQkE7oWwUTK
	 LKsIeaZ4fg+RHsoTZyGR7HOAliAPbz4/Y8MDSHWZbVBnACqYnweofJHhULgD+bh7LRm9I
	 23yKMhNPYeSN9qnFc/MEhTDnXDnXrQm+HqiLstdr2lTgdYT1PauQVjHwTFsKcBQVwJArx
	 moiUBanXDbokK7sCl6CuyZCZt2aqk+vf0Tmwg4+16pbL14kT/i/U1jZNceeq2bw2pY+Pf
	 k03om/nzpUTcptlfImGXJ2VeywJQLMsKUJ8BDCnQtfDOQeIKHfWUq5/KT1ei0dqk4RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
	b=iNw+qByU4AwvhBo/rtA4WCz8Oarc9Aw5rcEKrZx4FPEEd8/n/ZjVKwIfsDsVluenZmg7
	 0AhDoiOktTjtTtChFlb6ktC/IPYDI5nFfebmCi1TnzV6NkzkujNmozJfF46ZquUiD6Dwl
	 v1XQcEvma7Hk9mZaoVi4BLsBSdDR0swQ9W1duuZ9JHQOKOfr2hPOKajGd5lY88q56oMmc
	 HY1wM3Bt3ER+p3SL0xdID7mVcfTwWCgtBBPq0gsimTf50i9/8nXENoEm+2Pfc27/6jofN
	 D/FhuFG3X9LcheyLNT2+aXnXyjp8OxyArlVB9MFmel2BPMmQ+dFJEQoE+n61lwXPT+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq07wTVT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B5A606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 17:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq07wTVT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so38551535e9.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 09:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305445; x=1798910245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=mq07wTVT6Ibt2kiBV/HWuYxg7kwI1GB3B2EshTNiEe9ZbRP1rTHKa8OfXg17HQgkvg
         ikZXrHGu81/FVGhQV5PIUt3DnrmM1c+iD3TOW0nIT05Vdbu4O30GDp4lj1qNmRvjKpTS
         2LKZwAPKthvGK+bKACy2rEjfV2vOmD+R3eG+GRLmoXhcG1ZVRBEt/v3lrNdOcpmtnWcL
         tzIRhV1zBHVkrKAa4jFTtTP6XcN2KAJuxrgcCPEY4KVFzXtEZuZNS0XdWXmcNLqwA0c2
         jYoD3VLjK8NZxFuE7jFvHLYIK/hLh0TwoGeunAhwwq9vNdnxb0k4idJ6s+6wNaA+YNfX
         SKSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305445; x=1798910245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3xRYfq626XF+NO5g1Egbd1bvt7kMdKtwZeBEK0h9GE=;
        b=Tmemt0oLZ15mVL98SGisc289HY8Am0U59BL2J3o+u1jumCIOm3r2LgJq4b3kpiEe2h
         /xNcGO2SBp6V3QD9Boa2AutT/SZleLp5ZFnMfUb5RRJvJSSHvY8AYogBgpT1+2o+eR/C
         u2wM81l43zHAF16v2G8cgK5AJ38wyBVwwzbXDeY0PslK7G2TOFxnGYzJjAULdUIJal6V
         XsSuWVBv4MG91qWV2cROsBfIzzAw5ievlQvtRTU17aKryM5al95JDags4f8ShI8IjSXC
         La3bZVlocgXTuan3EW7SWCci7D28pSBNmws0kdp2lyOW/TgVMbFZ6eDt177WAr8aueig
         bj5A==
X-Forwarded-Encrypted: i=1; AL+hErHyOUDIhFQmuI2glk89Y3YG4vkHfRdCUfwybOXya3g6ihEGhvu6hMwj6kBRoRyECYBmYzRKvf6r0AKuxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYj5c6u5Iioe58b12fTum0BJuWg+witYn8dCr+1PsxdNhHVTmK
	3RZ0GVTXP5T1jUQSTpfKsyZ2dcAP6YsXcglJ4Kslt/79mg62vUPFySDc
X-Gm-Gg: AZFdTZfAdI7jvBAUj2p4pKrrkhCWmwzoucNQgaKI45kZ2e1EIH/a/QCu4WFr+K7TWBR
	n6xaji96K9O6o/Xa8mJFMYx3jks/qRL6PHvWYLtJs8h5YWyRw219NTHuC7x/R12slicYkmuxHeS
	xaqYnpCr+1BPbDk/YEy0zPczgdlspwL+Z8QLVpTkD9dX4UnfADXKm/LDKtSgAMPh9PlkJQt7P+h
	4aXUTQPRmRI37dqg6NEbiajn5EDWKxJEoSx9DikWQvJmRL+55pUp7Bk/567ZLPbdjUHpxC9p0zw
	NjWfyA8TW1hZZufRmQFta5JsxHdKAgCuLtp4uyADI/Y27n0OlVBtcaCBIkBMNmI8qsgJAyyZj6N
	zO+20TcbH6X0/zLNJbzrdeasC8tTZ4gNtk1PC0I1rqvv9oqEmTPT5iDcfu/AgNMmptR8yMw8uZn
	c3aGOdRws13LOKpLpJdThjHjy5qvCcHjX0bvrjh4MomlmkGqclH6CWoQmN22YzH+kITMzQTOjtG
	oQhA+F7DP5g3jTyN37RPJSHG1lN+v4+E3pVYghe4ylPt5cAxbdMJwZCwZFO+4V15YHQFSufPxQ2
	FrgypJ1MOicDxxkMNNKfYFAcQ1jfEE/Q1Qoq/UGMe0PIfznWcFUmMEKAkmJLv0p3viuyXMM7Dz7
	FWP81tO2x55/3bmQP6ibuR3W0BNvF+o9k3w==
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr229801685e9.24.1798305445300;
        Sat, 26 Dec 2026 09:17:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8012:ea9:d9e0:b35c:f5e0:8f1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm403242095e9.1.2026.12.26.09.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:17:24 -0800 (PST)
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
Subject: [PATCH v17 01/11] ASoC: core: Allow workers to check for completed card bind
Date: Sat, 26 Dec 2026 18:17:07 +0100
Message-ID: <20261226171717.1271512-2-mauriziocasciano7@gmail.com>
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
