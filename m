Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057124;
	b=Tg7J35t7VsaHKMy5bsm6k17P8bvtaWRoRJftq1gdP6Av06hRnn6am8n2WxYyLs9+OgKU
	 ULXqzkwh/nLZxRwEU5+1duu/048UJ7FsVWpTj7dcWJ1UJ7ZNh1XB+vG6QzDqrIjQ2plGy
	 1LgivyU0t+cIT5/fXaD+16E/kgSVGN6FS8EaC195Fc7xFbNVT7wqZEhsGH5G3gFisy3cX
	 fkKneKLeZrJNVAqFU+mSJ/GUgsHd8xRYmqTqpaxBMzOQnm0Z+NUKLaVmDN/CRKdDNznfs
	 XmM4j5VMioCAJN5eC+OgCU7tDAa8Z7FXr+AUAZGvs+FX8qQqaQgas6QLFGVviKTFpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=za7lBsAqag/F4rfW7PrbtH/1ynVPKHE6vVdtSedyLmc=;
	b=CZrlX61XuskUnER3rDatTvNN1opVGIY1QnL/bkJzc6eqca69mBJB1NcvBG6f7u8DC2dn
	 e26c0bjILwHJnCI1cFLpcwPvbR4e/gPDWuKenVqZ55ZJONIOl6LTTc+FtJKhug0muOss5
	 RLWxroJ11joUr43bJxX3AHt1v60XE04IFynyG+ckI8QvQsGk/hY3s6gAMyPqR/LhnZ7ww
	 Ox/IqGMmMNWjZ1cnRoKg0+Dv/cZHMan+bR47REl1cVKHUrYvjaP0cs0Wlz8ZGIv1oB6C2
	 cv7piAt6yaXMz75tPn93RrRRAJQYmQDP7FGz2hX7t2Z8NPdmNeUK/nR0zQuA59C5IIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv9O+AWo;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D309606A6A7
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D309606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv9O+AWo
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4877837890fso5736791fac.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057123; x=1796661923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=za7lBsAqag/F4rfW7PrbtH/1ynVPKHE6vVdtSedyLmc=;
        b=dv9O+AWorrpA+PzemcbbXrzZjn2FC3pWk6hpvXW7h2pDYD1IUULmkaJJBNaOFoE6Dt
         py3ftTn3iaNFAYWzuWhpj23XY5pN5mA734UzcjhefyalTUsnYk+NHtvwRVVq0Oc499cr
         hKWnJOH67M3Y67bQvlmtg9EM9xYvAD7LZb58EHM9Qih4nM7TQItrgGwnM7tyRMZi1Qkf
         lNCANBTp/Ga2Zz2xN3pgSGwvRAsRLHXU9mD1QmzjUGaJqg+LJEz+3z7fw9mg2hW7VaWE
         Jk2VlTn8jKtywSddz8KLJMGuE1xlFWvqkBJXd3rfyoC2jA2S9PQ3Xv+eVEHk7O3uPHNL
         0tOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057123; x=1796661923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=za7lBsAqag/F4rfW7PrbtH/1ynVPKHE6vVdtSedyLmc=;
        b=fNYNylVqjGXTGVu43RHVabCRou7ouxJTkL6QsoEGQodH63NTsbxqhr7ruDMJajZfqP
         8992xqsJXtj4y8A6ozx4FXUV0l84w/BGHfwBaaNYaQpfGLWJV+w5oL5DnsSwjCnn/MnC
         UNd0mQ5uHE7MWTXR9t0jCZLrJ7kTsEmXO8eWwYV2fduNCySDvtFRMaIPwid8Df7iYOJ4
         +DVf2Ou2mvOmLWNEr8/SPlZ4J/i1fo7JbThb2eG3FS6vY1ydMxjhDdZHlzuIDUNbetG+
         dBwR7SM0UCB8Tc5sR5hDXmKxE7q6WpKzollF2+Z51M+gMDEhwCUm4y8fh6NDj9IRVrae
         Iuww==
X-Forwarded-Encrypted: i=1; AL+hErGmu5njupSCmLuvqdBs2TDQGRShg1pguDAwttm0K/6eV4sku0dgBPPUiM5BWyQJYen9vepzuFX9ZPeMzw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8xtFcJHfLcFW3xc/GU9EnMTETWDTnhkEmPcjRqtqJU7DKIY422
	w/RCw9xMIFj51FsrMMNlcF124CPBmWn9mYbB/EGuVZoLXDceJ5/t2CwX
X-Gm-Gg: AZFdTZdj4bJs9UL92Pczy0oCUes2YEzyy/hDoNe4ILioZhAsoZmYey46lgFc+hmWzWb
	yclBsXD/TC/SsEDZaqXD0qlriqWzk17OCznkl6MCoCxkTmdCQgS/FeFN6dRDoQ0q39l6K7jx6jH
	Wpy1ezrU4TQIz2W80mL79Jo2pf4ZaQtNtQVjfVEoFC/dzWVOrdfbzmC5640wLCdWCVHDGHhhts5
	XwFocEDhBk301SEVmEgc6EgX+TMOoiMqwyNaCSD8WbQs6ko6jXgmsOeDZdsGy9KBDdWG2IYC16k
	PGDju1wMQm6OWOq7NVsI8JlDKtEEaRbQh3o4dPk9vx2IQ/UaCDr7ZIiI5keIC+AEtbHrpSvfQ6v
	6+DErEuULuT1f1WMxDfc7cGfZldR/aSLSt75aAd8byrhEVjZi31pdFd5QjWQWswn8k7cLYiDf9n
	JhlH8Tl1Pg2TA664TV3ch334R5Vg4Ru9GdBdUdoDt/UEksA0i9Vxx9VP46YbAYZNt2iIN+ILCP/
	9Nk1JWuqPElE6Jeo+4Yn+t0GNWAp63OuN1W/XhbjpoSPwVOkl98+EOZVX9YigWs34wda9EVFtyA
	RuAV/X+Gi4Yvdh0bELYT41L27XMXcn+VLZ6F+m4JjlrU/OQ=
X-Received: by 2002:a05:6870:1b89:b0:4af:e128:18dc with SMTP id 586e51a60fabf-4bc84f21344mr33229483fac.42.1796057122950;
        Mon, 30 Nov 2026 08:45:22 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:22 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 18/21] ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
Date: Mon, 30 Nov 2026 10:44:25 -0600
Message-ID: <20261130164428.2930348-19-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

The iD14 MkI (2708:0002) and MkII (2708:0008) share audient_id14_map.
Later commits add MkI vendor controls that replace some of the generic
MkI controls. The MkII keeps the generic controls. Give the MkI its own
copy of the map.

No functional change.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_maps.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index 9218ca6314ad7..31f8d02534373 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -540,6 +540,12 @@ static const struct usbmix_name_map audient_id14_map[] = {
 	{}
 };
 
+/* Audient iD14 MkI: model-specific control map. */
+static const struct usbmix_name_map audient_id14_mk1_map[] = {
+	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{}
+};
+
 /*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
@@ -652,7 +658,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Audient iD14 MkI */
 		.id = USB_ID(0x2708, 0x0002),
-		.map = audient_id14_map,
+		.map = audient_id14_mk1_map,
 	},
 	{
 		/* Audient EVO4 MkI */
-- 
2.47.3

