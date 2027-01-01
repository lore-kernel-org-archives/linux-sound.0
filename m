Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766479;
	b=Bf7R2OE6WDSIhh8rgu2uKN6119jlbRmyVFaWixu8PDdYXkMG7SxIc8TMVhuSYsN011C7
	 SDTnT+vNv/BhZdicZ2DJY7/61kioVWWBmtWhq/3Xcawf8ZfcPib5X9XarJRyz0oMZqOLK
	 c62hmBAbw/eshWduQ6KXRaMcX/wJx4TMptyA8qX4VxZYBi+sweJ77ZE19m9s4qy3OV0Zk
	 W8MTFdmMeTeqI/jfz0Is59/A5LfJKsZRADPumqlfMBbGHpFVV23cjnPVrDGrbBelphbdA
	 yM51Z4HEUnpDvmE4k81jQLsiAvHKVC1sqjEv7qKF0XszlLQiCDTk04fFu2lOC7E0a9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Hd+GX3/6597oSPjkRWLdC8ySpwGAJhDMzp58khsM1WI=;
	b=q7vIdwUmQRw7WS9Z8AF7EEZCAIUJJhLN0zqDj0g6wfAV6vZ1F3gYsM8ZvgGzE4nfOyPr
	 5993U4mHOVXnDykoCp0CAdffC0iT4jbmuij6U0gxT4KGxspGayF3ajuJW4rEO3CmYc/oL
	 G23vOtqDa+j/YTvDC1dEwhAwaF3HwKmotkU+EeFRkLYuy9VXziHAKQEkzVbbzGT/DemnM
	 JZD3QkuAhLx076ox5vDXKC8MDztFwJK4BuMmUTAxae2t6OMusR/x0qfQ5pmLL4bHns0Zr
	 ODW7swPHAypVJlPCRgDqSKMGfXs7hWP08rOiTURrZOdbeFW8rtajkBRy3niG+pfCPKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKkPZGwQ;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6D4606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 01:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKkPZGwQ
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3bf6c16c956so67425831fa.2
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 17:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766477; x=1799371277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hd+GX3/6597oSPjkRWLdC8ySpwGAJhDMzp58khsM1WI=;
        b=fKkPZGwQJgMFh7HLv7HBp3lLRYx12+S0sWVTDnJcSILRNnx6dhebKp3TA3KsPtRkwd
         wtT3xNg+t44MgVqUdQk+umSt+KHsp8XsoJ+uVV39ZIL8z/kdDSVoRvWVEbl49xCXV4E9
         6aKLXduKb3X+IT+vozYfhztzAW6ZvV5XxOB03MW8b/7pvGVIvkrxSDO1/HitFpBZtcth
         gYnv2b517r67HBkwFWNDSGy6dDW9VbU6zKjKEQ/WTau9fGwdF/19jThcP0k7B0bouZWG
         8mwpSitnBAzaYWzT8YYOnSpvOPJtBJZVGobm7cgo1NjkqdbftReD8Wkm3KLybi1qy44I
         ZnyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766477; x=1799371277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hd+GX3/6597oSPjkRWLdC8ySpwGAJhDMzp58khsM1WI=;
        b=wiyRLU1aEtRAcu7yRixT0lovbIkn/g/oFiDEeNFwv4c5kyo5HlDB6l/eoMolNtDmjY
         Jby0Rpm+em7SOILg6G3G+dpExyg+iOGC/FG+jwplzIidnXlmhccCI62lCFUy1kUscKeS
         6lV0OaiABXiojgfsOPO0VvN8mCTnGcHJb3lyA25nI5DB16rjqfPzU92O6dx4ZZakSl/n
         TPJfKu5TR96+9KDPmN+KlL8k0xi4DiN2blofdoT+nz/ZDs5QGhQ5gPQRfNkG5ZYi9cbS
         +z7WfuUdC7iH4wyvFtpHf0WZ/hwA/L45dqMq7akdNjNfqOcRNFTHxYkFqskWoQ8tUjE8
         WdnA==
X-Gm-Message-State: AB4q+uE3RZiS0L+KOcvnf4zLSW8xfTbMDfa1G92Nqh1y2eTvFYX6Uojl
	uHujQp0uIR26HIsc7e0MJfxC65FRlYoEqWlxHO6ZDXEwmzp5+26AQfCxt5OPglv7YiY=
X-Gm-Gg: AZFdTZesrQVzn1uJI33d0dcEo2J9ZGXae5Os+lzL4n78WC4m2Gk8p4xzr1pkQmhFj0b
	G9zCm8n1pk1swRo2wv0T4uY9dUiMpJO1ZwKEw5bLmUr5BjRvTh7QD7wRmdnG9Ipej+g4f9xCKCM
	s2DHWNtsJUopnZ2iJ3kHeNORcJK4iESANls7Yr2lnJDDzJbjXGzbaLGYPuJm0AdXgx8/Ack2vlV
	BiMuE+wFKP8LoImd9AMleOHbg31w5Hue2hG97Ld+4yVeQSEODvXbvXLerzsjBDWpGetfBiCw52+
	QhbXf4t7+bIaoP0myNO8oN39q0z5g1mJQQXIK9Kf6RQqsQH9wHeQzSKzsP858YSDNH+K7lD1Igp
	DO6z6JrS9VFcfGIg4qb3xoUnEPkkCwoqAxSKRAUVJpPPHHBWpdh7hqZ0JQg9rHTo7AohM0RLcSb
	RxB4rD0BDsPFCJg3VxDAv0hp9aZFco6bDmKz3vKupuk9oEL2XlWl5Hq6BfQOiqJb9sxI43v1ukW
	rY5n5K9MOknrHSzN1A8lAox1SCVR9zJJT3bGoxVdK6DJSIHCW49PdP3tfs5pveE7lQPGmKDvldh
	WP/YgX798K3crpMNkN7dmuMEUGVby1htPs//IWmYI/bxwramH5dZTQozRqL47XysqpEr+10RrKY
	/MeAL3Gog98TmzDulDcS1/zF8VBStxAriNxiNPMbG8APSYAE=
X-Received: by 2002:a2e:be0e:0:b0:3b0:2017:411f with SMTP id 38308e7fff4ca-3c253b5d5d9mr75610931fa.9.1798766476974;
        Thu, 31 Dec 2026 17:21:16 -0800 (PST)
Received: from localhost.localdomain (213-67-75-141-no2330.tbcn.telia.com. [213.67.75.141])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm89124471fa.22.2026.12.31.17.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:21:16 -0800 (PST)
From: David Widerberg <davidwideo@gmail.com>
To: perex@perex.cz,
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Add headset mic quirk for Acer PH317-56
Date: Fri,  1 Jan 2027 02:21:14 +0100
Message-ID: <20270101012114.404123-1-davidwideo@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Acer Predator Helios 300 PH317-56 uses the Realtek ALC287
codec. Without the ALC2XX_FIXUP_HEADSET_MIC fixup, the headset
microphone is not properly configured.

Add the Acer subsystem ID 0x1025159a to the quirk table, using
the same fixup as other Acer models with similar hardware.

Tested on an Acer Predator Helios 300 PH317-56 with a 3.5 mm
headset. The headset microphone works with this fixup.

Signed-off-by: David Widerberg <davidwideo@gmail.com>
Tested-by: David Widerberg <davidwideo@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4c0da98cfe42..e154dd60c28a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7826,6 +7826,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1025, 0x1540, "Acer Predator PT315-53", ALC295_FIXUP_ACER_HEADSET_JACK),
 	SND_PCI_QUIRK(0x1025, 0x159c, "Acer Nitro 5 AN515-58", ALC287_FIXUP_ACER_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1025, 0x1597, "Acer Nitro 5 AN517-55", ALC2XX_FIXUP_HEADSET_MIC),
+	SND_PCI_QUIRK(0x1025, 0x159a, "Acer Predator PH317-56", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x159e, "Acer Nitro 5 AN515-46", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x160e, "Acer PT316-51S", ALC2XX_FIXUP_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1025, 0x1616, "Acer Aspire A515-57", ALC256_FIXUP_ACER_COLDBOOT),
-- 
2.47.3

