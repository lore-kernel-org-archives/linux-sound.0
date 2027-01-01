Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821166;
	b=mFLsgdm7WFFhv2kgcEniedJftR0a219vqQqaH3D9CsmQHXeu2RPJt+vIHCxeAmYW0Tjf
	 HfYSYzo26ASWkzqI8kgiuqmgFiS5oyt4RDoWclTGxvostJBJrNKllyoMo1F5nvojn7C/d
	 t0eT+hQ+0aqPX7TeOm+pzOZYwfU7f0KAIgYuAPxyVTOSqNioTc2F9oIhTxmXC5LkLCzDP
	 XWHK6jb05TaqH8tQEcSBSz5P8ki8lEiU2fABtT6LNP1yTp77C+5dAVO0ImICvBfK57Hi6
	 RUwp+Pi8f5M1TUBp3KGpKOaQKW4ehqUjdCn6tZyUpEWnDn4xPcayKKhU6AyLpvXa0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=bQcvqauFjBHV7Wn3Bg8NFenDwbfrTWr16aLnYwmP/WI=;
	b=DRcfFBwauSN3KJ2eWp1tKS6evLyU7pHRtXLzXJ9mmWTGeK/n0FskTbuLONTjoLAeA+By
	 hpbryJRp3ciOxtZJq3nA3+VUpLkrQx8ebAoKfvfZo06st3CJ8Rv1LWFZ89JSk+kcPfWRd
	 E79BIELhyYbj9RBjyHIoR5PCfANEAzNxJPeg73JZhRpHv0mH3jVBXPB68zkPy1yRPf3pm
	 8omkOGRmzRJdPCQNRtaZD7EC9UqGDbxQw9ZgmnutBj7+21k5Nln9HSjN7m0a6tzi9ZWM8
	 UpUk9OLjmHMab36ocZd/0mHiFFbgCL2dzThaS9Zqd37KuDWgX9VM6m0O9eozR8/uNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9slegv8;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9489606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 16:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9489606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9slegv8
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so54877285e9.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 08:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821164; x=1799425964; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQcvqauFjBHV7Wn3Bg8NFenDwbfrTWr16aLnYwmP/WI=;
        b=c9slegv8w3wu6Bo5JQMXAkwivrTc+s1ACsMlwhqtdR8VuuvXVMDM/QeMNB8JXjw+nq
         jfZV0SRKf2d2GPFp0443jp0JNuQcyi6cNig6gkuUMGBW2VhD4MSbuOfsCU5g1T98MCY5
         JEiCDBbbvdPqk82ekeQ64+Zbl9e+9cVLME1Mb1noPjKTXZBkbpMbMS8txNZRwQj6aCco
         FJi5Nossca3xgpyve83b6zNf49UjFHYo1HbFhNl2Kt9OUUSNLblb1raHLV+bsZuD2b5F
         /PuCplDmEQjdJNKz2CXDq30L9VmdoBbBtqaWAdrwYJGv4swp8ajK+a2wZrSH1ixw2S+X
         XTHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821164; x=1799425964;
        h=content-type:content-transfer-encoding:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQcvqauFjBHV7Wn3Bg8NFenDwbfrTWr16aLnYwmP/WI=;
        b=El6kDWTRRSEBBAOgHMp4gcFE6BQnZh4fKDTOBv8DRBWXS1S1eXsq0hMI8AyX8D5o20
         SUtt0lGx8KBCUE+cqb/CWhxmfuMEzHhur1ClMCnahkvN6TyKo2jmTbliURkjsWWO25rZ
         1f8fRtf1BE3s9vX9yKaqsSFhM2tGOv+WrWz+NYkOC8p/LmDEFOsVpurVYKwt9nCkbczn
         6QzwfntBN5rKhEB0j8OoF/BaNVN0Zwrljuu0mWAJ8FgdFZ+BDAOP5x4JrHX+qgybSvEV
         QjWf5eFvhnyxoKQP0RmmWU4KaPrfhZpDWEJLQ57yCEAX1hg9qvTSXjkfUmXSkyelf3ny
         0sxw==
X-Forwarded-Encrypted: i=1; AL+hErFypaeB2qEJriYUPVjPfS+CNcKOHQLm0dGO9fWFPqnlPAi5O4EhB4nF/xwYi5UuXvV8tVoD7thVK3Fcog==@vger.kernel.org
X-Gm-Message-State: AB4q+uFm0w2njYeZXcgqki0zRZnp7+FPaJ30QDxWkgL0mabM4HQMmVmd
	yuP/z4lk+jjR2lHbP5DyYXJE4IL2QjoCuKHr0jha3rruA0ymnPoFN18j
X-Gm-Gg: AZFdTZcGQOaSesHq9Y01qRpp49C0OMyBUcwMK/GWY+0fNMEiJkXHHyv1D+xcsCCXgB+
	VU12OMzH4PhX0s0fQS+NAg2xvK3TFKsGMThei5WV6mlvhOU+Z2EIH6ZYk9rTzC3HaAEOeyVY3j4
	WPZm+H3HG1HNSEFyqB7qhESyXx4xxajdGJ+hvvikalRRseuanTkkNndYiRcXsLuvXs0iaaNu+8k
	sutEY7T/SkyJUdFCt6VYr/KcJi4AGplxMOv/Ib1tmXdhBTe3ylYULy48mzAM4cZoO4l/RhDPTpS
	atWiOReLvpBdKsPQFTRXTdir07rFe5deTu0aTWQ10UFo1fh5oB4aK67GzVXkXnKp3juwtF+UpvU
	KNj+M8LDP/9CMIkHgllegMElrGBkeNYNbbYoPxYzkyLumEk1fWgUHXGo8ERP1TNmUl93ADRKoF9
	IHenRzKOKmIcDiF+tQmyNdiAqdPInE13YydsTm7mjH2nycvIQ6+Koph5Bnce4STJyshNnl3h0Sz
	H+irSmQM9qzzvYEMSJx7eyR2dOvx0KTPV3RqvUNmqyBhV9JlMaEv9UbyGR08wUPDNc7VhzC0p0S
	Kmd8maLKEB9PiJpciMcdVL/jb5kRKYCKczrx2hlMEFtTaLt1omb5N8LmlaIHetSqM632FgT4PD2
	XOe4=
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bdcf8d7c60mr502734885e9.25.1798821163984;
        Fri, 01 Jan 2027 08:32:43 -0800 (PST)
Received: from nikihp.localnet ([2a0e:416:8d:0:15fb:1a66:a5b0:caca])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm81251594f8f.50.2027.01.01.08.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:32:43 -0800 (PST)
From: Nicola Mattia <nicolamattia57@gmail.com>
To: tiwai@suse.com, perex@perex.cz, linux-sound@vger.kernel.org
Subject:
 [PATCH] ALSA: hda/realtek: Enable mute and micmute LEDs on HP  OmniBook 7 UMA
 (103c:8d9b)
Date: Fri, 01 Jan 2027 17:32:41 +0100
Message-ID: <vZvXuOtVTN6_kqF2gDAXpw@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

The HP 17 Turbine OmniBook 7 UMA (PCI SSID 103c:8d9b) currently uses
ALC287_FIXUP_CS35L41_I2C_2, which initializes the amplifiers but leaves
both the speaker mute and mic-mute keyboard LEDs non-functional.

Switch the quirk to ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED so that
both mute and mic-mute LEDs work properly. Tested on HP OmniBook 7
with Intel Core Ultra 7 258V and Realtek ALC245.

Signed-off-by: Nicola Mattia <nicolamattia57@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251..8b313f7d5 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8090,7 +8090,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8d91, "HP ZBook Firefly 14 G12", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8d92, "HP ZBook Firefly 16 G12", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8dcd, "HP Victus 15-fa2xxx", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
-	SND_PCI_QUIRK(0x103c, 0x8d9b, "HP 17 Turbine OmniBook 7 UMA", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8d9b, "HP 17 Turbine OmniBook 7 UMA", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8d9c, "HP 17 Turbine OmniBook 7 DIS", ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8d9d, "HP 17 Turbine OmniBook X UMA", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8d9e, "HP 17 Turbine OmniBook X DIS", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.98.0




