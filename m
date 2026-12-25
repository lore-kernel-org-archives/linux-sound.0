Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192798;
	b=XpzDyHdZd6fdYkmM2YucGHE/NlVRKeFFQFokMn/bEIaGjOHWnCWxT3jlPbSSZQrarcZ4
	 mi6ux74+MkBqAfkXf6Zq9QdUEWdjq+ZiWZ/IJaWA8VM0Gi+jPI29ay2I7mXRmWXyChv+r
	 hNiX+niLD05Y+GseRXLMWqeCwVWVVjsRudRkjzjiz6Mr6ZD1aLiEPYzkvRfAiXfuKtKLP
	 d4aMG/sGsS8lGzCkp31sLXTVOdiPOipMSExdm4hFs7LK+RZ1CqxV+5HlunLc3j9EenCIF
	 4cfDGL59Rj8QS1QjUEfjghvYL9BI1wfynBuGI2Qd3mAOs/T3bJIiI8J5oXz6D2bX8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R1iWzNdINj7YEjnW/KYm+P+uU229EOsYZzrcpbyZDuQ=;
	b=U3UxiPcjBZGOpDkSYaRM9QaedESbLgE9B1B10VXzhHSHFeC1o5Fx1rvy2iN1YwtyXbh5
	 d/B+pw9hVQdAWlN2D2UVkdF/JTnN6dzRQFtiS38tm/blGQmC73mNZAtD4ESzgac/9SUYn
	 lgqMPj8rp+JNBJJVkDjdKgmzRMtNnIkvL4ITcaGjlhbTKOxoESzgoZywvh7bvZSl0ig+1
	 vWNChwjDTNz2yzaWdo63D156KgKdCIYTdY3Aoi3iKBbuId/dGYTfBOeV7Gjq+7jIKgxrC
	 4yzFJDOji2YwDwyC/UdrsU8d24bfO/8c2d/3w0SDTZw5Nx3fWUSv81ary+e8oioUuKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastien-wald.fr;
	spf=pass smtp.mailfrom=sebastien-wald.fr;
	dkim=pass header.d=sebastien-wald-fr.20260707.gappssmtp.com header.i=@sebastien-wald-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="KBrZPO/A";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF111606A31A
	for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 09:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF111606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sebastien-wald.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastien-wald.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sebastien-wald-fr.20260707.gappssmtp.com header.i=@sebastien-wald-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KBrZPO/A
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so17581695e9.1
        for <linux-sound@vger.kernel.org>; Fri, 25 Dec 2026 01:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastien-wald-fr.20260707.gappssmtp.com; s=20260707; t=1798192796; x=1798797596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1iWzNdINj7YEjnW/KYm+P+uU229EOsYZzrcpbyZDuQ=;
        b=KBrZPO/AQ5rx2TXRGVYPo0ul66J6Tv68VfxhnJk1tzgr4rKXK9x662Ykgpiy9w5sak
         mgOHpIqHptuqhzDYh+puvZjKUgHV5DThiBIfc20Lul+p4Gfgq78JRicnmo7uaoZwH3Sj
         24pm34F+zNFkcqsTbjfgWt0m9TL2CGbTcc4Vr3p0lix/gEsHmHjMPR6fD4JqO7wVMGaD
         nhLnfj0KNHuJGzulf5FdtT/cc+QTHlr6Yl+Vagv0AQyqN3eD1kUE8rRKyzPraZM9s2vx
         BHGxlKeecNCnjVUeS+r24lHJlo7q9XuTZaYPrThyEWWp7Az+cHTn7NXgFoge5p3Q1LkG
         xwmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192796; x=1798797596;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1iWzNdINj7YEjnW/KYm+P+uU229EOsYZzrcpbyZDuQ=;
        b=CocbR8cWXHB357DJJvBB6slunxeAk7Yi56io5tAL4LVHLdIbq3UJUO7diDNPypXE6l
         HC/VDy0Jyqsc9ZICaaVOlJT/BCsQsa0lvvqEwDeWyqdAuKnlLRnRehjeFA0rd0uO+4fW
         itkxwsiTG5NDZszpfu1a1+XRiM6L5eH45YjxTOy04Qy7xzuLKtVOVVqw5IZcIPTZStAv
         k8MkYXboqC5lr1wq+7q3tq6v4eUqpYTSa51Ce3E7yov29VseYCX1H9847/5iuCREK/Sv
         CmJBs8iRhVgVCSsM5RPAQSxJvZnugcPdv3U5gD5XmxppSgJCRoFBa22Bag7gM33qQblE
         x/Sg==
X-Forwarded-Encrypted: i=1; AL+hErFCa17leqjC3o2RMMgpA29vhL/3AdcOnqSYkOpTPld68KozadaKVnBYOcbu89KiYB3r1U9C5z+oVSZbrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSTG741LLIfA7WuIpOKh285Vw9+AEvZxQ3Cghte4RV65gYw388
	xhYkxelS+CFJJpePlClJB2WUYTJLwvXNzBqVKGkesL7u0l5670i7CmaHt15fJemm6Crj
X-Gm-Gg: AZFdTZc49SRVXxsICg5bKujpE5AbMhrX57Qs1ue65IFGNi2SkIWaYyJ2UiuIwQAcpyv
	t6K/hq281DWaixE9QHlQI0u5Oh3qlQJgD2Sje7LDpvr6Bav3pqxRBpgssRb9vwYG2YWKnCVBYH8
	ZRj0J+HDn9v4+rChMqkaBQcYoYDM5s/Jze84gT0E04zDC31clwqWsQLNpnriTZa7/4Pf1LDnxza
	HvPT/mUKOy7/OFzXnNlgPCsC2OVyQq6nb9fjmeDVvMV1cJh8bLzRS6aeJbzv9u3iImM3dZqINqr
	jjM0y3kbZ2fleoY37cJ3K3E54GvhiKGHhW87fDcnO0i7G3d+j6jih/y3uTgW7UbfNAkA6nVEkBj
	YE14nICwIplmyNik3uVcTGo7+P/NAomTtfBU1d/bzHrcxKDcbRA8UPvdBaeCzEgPIuQh3BC7nID
	o/Ly6ovBtUwMnnjszfikCRrDwsygPNc8IHVI8wmjLWsUGydywAwBxA/QIF+tC5DUA7gAKUTVHR/
	kaRX9nkT2IT183p5rYyJuNiDowltyCa/xw4T7+ckK2y3jBAAwv3voYA2BoUwCn+QeQ7+jnq5/ZL
	KO018ywE9Q2xidEX9VBrE6HxHI2GRVry60+Rtvn5qraWz61s1GHLkPe38tsYdMxMjI2H3+sLQEj
	dgL/LJRNily+Npc61q2kVaP4lF6HE0h8HpR6tpgNDJr6luN2SSw2xpOeYssKf4o7ArMhgwRxTzi
	oddHlRXTygxO7NC9fFyp4JUHavY9LyzmFM1IQG5uiJ1lGux83bUBIPuirEdNCbXBStGlEGpw8o4
	i+VicKG633xDd0l6sdpmVDM66lUCQ2R6BpdlvWF6Z4UqHuoKZuc8ylI4qvrMjmS
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr199755435e9.13.1798192796162;
        Fri, 25 Dec 2026 01:59:56 -0800 (PST)
Received: from omarchy (2a01cb1110013700157230b043a0fdc9.ipv6.abo.wanadoo.fr. [2a01:cb11:1001:3700:1572:30b0:43a0:fdc9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm461618255e9.14.2026.12.25.01.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:59:55 -0800 (PST)
From: Sebastien WALD <contact@sebastien-wald.fr>
To: tiwai@suse.com
Cc: perex@perex.cz,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Extend ALC1316 fixup to MSI GS76 Stealth 11UH
Date: Fri, 25 Dec 2026 10:59:45 +0100
Message-ID: <20261225095945.36544-1-contact@sebastien-wald.fr>
X-Mailer: git-send-email 2.98.0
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

The MSI GS76 Stealth 11UH (PCI SSID 1462:12f8) drives its speakers through
the same ALC1316 smart amplifier as the GE66 and GE76 Raider. Nothing
configures it, so its silence detection mutes the speaker path and the
start of every sound that follows a pause is lost.

The initialization sequence shipped for 1462:12f8 in the MSI/Realtek
Windows driver is identical to the one already used by
ALC298_FIXUP_MSI_GE66_ALC1316_AMP, so reuse that fixup.

Measured on the affected machine with the internal microphone, playing
ten 150 ms bursts of a 1 kHz tone one second apart: none is audible
before the sequence is written, all ten are audible afterwards. A
continuous tone played before the sequence is written is audible.

With the fixup backported to a 7.3.9 kernel and this quirk added, all ten
bursts are audible after a reboot, without any manual write.

The driver data was analysed, and this patch and its changelog drafted,
with the help of an AI assistant (Claude Opus 5.6).

Link: https://github.com/thesofproject/sof/issues/10475
Link: https://github.com/pop-os/pop/issues/4157
Signed-off-by: Sebastien WALD <contact@sebastien-wald.fr>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4914343ea..5ac49f554 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8691,6 +8691,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x144d, 0xc1cc, "Samsung Galaxy Book3 Ultra (NT960XFH)", ALC298_FIXUP_SAMSUNG_AMP_V2_4_AMPS),
 	SND_PCI_QUIRK(0x1458, 0x900e, "Gigabyte G5 KF5 (2023)", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1458, 0xfa53, "Gigabyte BXBT-2807", ALC283_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1462, 0x12f8, "MSI GS76 Stealth 11UH", ALC298_FIXUP_MSI_GE66_ALC1316_AMP),
 	SND_PCI_QUIRK(0x1462, 0x12fb, "MSI GE66 Raider 11UE", ALC298_FIXUP_MSI_GE66_ALC1316_AMP),
 	SND_PCI_QUIRK(0x1462, 0x1305, "MSI GE76 Raider 11UG", ALC298_FIXUP_MSI_GE66_ALC1316_AMP),
 	SND_PCI_QUIRK(0x1462, 0xb120, "MSI Cubi MS-B120", ALC283_FIXUP_HEADSET_MIC),
-- 
2.98.0

