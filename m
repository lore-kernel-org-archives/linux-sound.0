Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795902975;
	b=XOTUZN/oBZAtNF9QkgHkHaCwXm+5LqEEISZiVuT+UiVtqKRVXUFDNA06CKjh8bcSaimF
	 h0CA/LmvB+UPswqO7hwrZhDtHBdz/kMRnpTwKy0Fud4s8AL9PNxVZLYl541H2QuM9dWhS
	 DepXASAKVS8GaH60/BWDHQnffvpttzrZVC2lKvHe+pN/oWtdo6tJm7TLlSK/7s4W59Hio
	 R2yZyn0j7g1EK+D3BquZ3VQEpspdci9efGhk6ZAGsaX7f4SJlfN9PAiUeLxCFZWT0C+H3
	 Z6zJC2W5NEXqyGXotBe1LhlFIYSuDa/vnerjYnNjApC06SSLuVb9R86VoeDMY6myFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795902975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ICK0Q6n7PssUfCYCO4o3o/PaHAZgezLVxBqPuIGaIVs=;
	b=LrBQh/Mhd9x8Fy/TxI0ln1jSymFMhonrki8OQ/ZXoDWAlq/r13cf8Hm6ieFfqAVan6en
	 Posipc5k1+oZUuwos5gEZZFZ4LEi3oqj4HuX/KfpV4TTJEJ3fMw/a6cX8WJz+huVMhcFW
	 cgGZ0ROKU9rUtIyedy9XgiJJQMCHn4bw9KL1MEIVSSDcBz91Q16iSQ4eTzc5JIhf4gF94
	 cTGTCw4mFYdnGLsO070Ev11uD5Wo3PTgkwwpmBFYzOaWNsTN1GighMo6GojWZsDN4tQUV
	 ZB5uLdlsJ8fGNV6wvtBVXHCIDXdn/KHNFdrSaY4KWWw7e12RKuQIRrjTYbNKLigVNLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpJdthaA;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E284606A31C
	for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 21:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E284606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpJdthaA
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so75693921fa.3
        for <linux-sound@vger.kernel.org>; Sat, 28 Nov 2026 13:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795902973; x=1796507773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ICK0Q6n7PssUfCYCO4o3o/PaHAZgezLVxBqPuIGaIVs=;
        b=XpJdthaApRw6RHivDsbhDdERALn0lWD3eAV904ZGGd5gu5wXiJfkasrSmQeYMbXVWU
         7541coD0TYWPGyzbzvraTpCVc/rWeXNB6UZzglM5PnWwKNIrZwHxBZj/LPVSCh3S8t2N
         +pXp45+3e8SXLB40xQ6mq2wG86egqsyuh0x5CeAvq7RYEpBJr1qHwJJ5lvf9e1QeRdhc
         U4kZflcWjj2hGFRhsy7Rsx6fjC/HAZ2FW1FDWFyoF2jgBjJkzuAfctpP2OORpnlwxyh4
         r/0aHF7uGX/VD5es6KibWwoWf6MiqBURNRc6kKxdF2/cu09PahLUcq8EKPeeMUau7dBa
         QImw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795902973; x=1796507773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICK0Q6n7PssUfCYCO4o3o/PaHAZgezLVxBqPuIGaIVs=;
        b=WFkaLkl5nqzMKbP0Wx95G3ySpNt10Or7Y1gmXM4xHgiXcW8Fn3U7Is9ei3CcUsJMnd
         ozfmtpNlRx2JHjhy4apP1Ff3a6xHZF0vLgEQKWkg7n2EWbhleCOrq9lMmBBtRwsUyE2X
         ngEOtyKqkFJrmegtw9yIn+VZl4VoHRJkswA37a2v+mxZ5qPjFnDXB/QOIO6sa7UY9GjV
         uojmaXHCOoloCAW3mGXpdueJ6ab6pB7i68OM4qVz/mmg+xKUSFjNC12Kyv+pM4I1rXwT
         mf1IcI7FsL3dRM7mwhAHrq5z8L+UFesd9kxiQc+UrDlwLOriSKqo97QCtXdSZu4ZrioC
         STzA==
X-Forwarded-Encrypted: i=1; AL+hErFiE7gawfAnDXAEYXf6hzTfOuex8ihQcGdm1rDIOufTyl/ptHHPq/mYa23mQ6D977OYqgcqU92xpvqX9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/MrL5J3v9JaLgWSb89Y/dQP7g9+c9HjrT2EoiNyVU33NrXjmaT
	sjVnWZJbGwM5/FPv8JIMe5jQ7BOOZTpJhHa9fQiJhx1o19CYOFoP3uvS
X-Gm-Gg: AZFdTZdclB0eUcEx4qJ1gSKCvGXJq78e6+BLQXa5ivU9z1vWL7WTVW+Pmy9zKAYfNuz
	1Bi4IVcKv4SbPeuoEinLdnTMRrUPqfastDecsQcrXOyypiDo2qhrYLwh6Tt1WdON9stCF7LWkGB
	lGCaLTGla/579awrdLbH1vE8hS/s86PnyPEJTwzKxZQndXe2z+u3B+2ui+fQv//hmZNVqu/YVRZ
	SdNUBJLbb2KZ0r/bYLiLs5395YHs9TAThMop8Ppsph+sZ0QyDJOm3Km8uIVVwRsjvzl4KZzhjgx
	8oz92XjKjkv/5xQD7L/ETowqhmm4ulKWEIImx9HExSsBMZNsNhul/INscqZERDcaWE4YsUlq+NJ
	xGDJWmTgLg60cQhASzRbDN+WJtvThs1ZktTUovrCoOf1RGtcatBxvJA7GYZ+WN6U1cFaXZP8Jxk
	KdCGN26wZXfk4/0xxltweXsL+lgezICejQ34L0CPz8K6jOqw+JebJYt5Uwcjl3mg1qRbIUppJ9T
	OgRBYbiMixZiKkQioB2gmjBzkiNaGOZoWF+L/faayf1NGVxW5ofdkrv0jW9+vZZbOdeGsUL18p4
	IuJbnwgoqb7anw6qn+3fIJDj6Qp3xfeODulTxsYKk4TvaG7+CtAsryFhJKjn4WrxGlY=
X-Received: by 2002:a2e:b8c3:0:b0:3a6:70bf:622e with SMTP id 38308e7fff4ca-3ae7f9d5b56mr84330651fa.4.1795902972930;
        Sat, 28 Nov 2026 13:56:12 -0800 (PST)
Received: from alexanders-laptop ([46.32.81.58])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae80525647sm74681391fa.23.2026.11.28.13.56.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:56:11 -0800 (PST)
From: Alexander Selishchev <alexanderselishchev@gmail.com>
To: tiwai@suse.de
Cc: alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	Alexander Selishchev <alexanderselishchev@gmail.com>
Subject: [PATCH v2] ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 14-dv0xxx
Date: Sun, 29 Nov 2026 00:55:44 +0300
Message-ID: <20261128215544.7127-1-alexanderselishchev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add a SND_PCI_QUIRK entry for HP Pavilion 14-dv0xxx (PCI SSID 103c:87c9) with ALC287_FIXUP_HP_GPIO_LED to enable the mute LED.

Signed-off-by: Alexander Selishchev <alexanderselishchev@gmail.com>
---
Changes in v2:
 - Added missing Signed-off-by tag as requested by Sashiko AI review.
 - Link to v1: https://lore.kernel.org/all/20261128211455.6085-1-alexanderselishchev@gmail.com/

Tested on HP Pavilion Laptop 14-dv0087ur: mute LED toggles correctly with the F5/mute key.
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 5c3b383bb..f58cdfd04 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7837,6 +7837,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x87b2, "HP Pavilion Gaming Laptop 15-ec1xxx", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x87b7, "HP Laptop 14-fq0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87c8, "HP", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x87c9, "HP Pavilion 14-dv0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cb, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cc, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87d3, "HP Laptop 15-gw0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
-- 
2.56.1

