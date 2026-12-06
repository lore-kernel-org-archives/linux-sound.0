Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575004;
	b=2g9oiC78dnwj1TQP3MaWSoym4SkmQxeXm7+G99m3T2W6Hm07Z40zDhHnPcdt+pub4Kpq
	 3VLuUNMHnMWke2Kgk3PPTEkTjfioMnc8HwbZiTGUBlSEBA6GbJ1Sz1p/lBCGs9FuBj1HK
	 Rw1Ahxxn7wQHVPliu8bB/rKS8pCG+mR1NvGtSthAlekuJyEMokbbs66QhnI377qJ8SzkH
	 TVR+o1jM8rNcZXzTXqmHLsZoMmP9XIngKld/m65heYX/jnvRWwJ0/T4wOujN5UHezBHT+
	 inFaUG8TW1NENS0w22QveKt8yL7l7h4/iB4l8TnEABOymncPoKHrtgv0Ypb7kBesNXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gjhy9FW3XStjtvTZrBimKDYPiuWrOtKJzNHm4I8DCbQ=;
	b=It9Mg63gW6SPd4n+x2EcljeCuij7/lPIUPDvUwKl+aS6SpnbLFxNCKNFzJXf/ZkfLXgG
	 VYQap19b5NlZM5mvxk5SS2nmWhH7BtdskcPTPXhGBw7ZkkdsLwcmGFpbkZwlIrovi6aCn
	 hwvFBPTrOGngehb6QszvJREwuj1pfxISGQYvumB1Io7X5oudb6wZq+a50ngfwftZDUOee
	 y6G06PtBAiSgLrg40S7Tf3l6wk2RD1dnqfN18kykkCp2LIIWK3qXvDZN5bw1iiGUCih9y
	 tOR82Tl5BxOozORIZkLcjrREznTAbkAtxzNM70diX2iJU2NEjzsdkHAcUgRTS4A3/tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TicLu5iI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D63606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D63606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TicLu5iI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38190551625so3134947eec.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575003; x=1797179803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gjhy9FW3XStjtvTZrBimKDYPiuWrOtKJzNHm4I8DCbQ=;
        b=TicLu5iIeUSnBVkXv9MqkOdQ0AdkQrxDgU96aCMCVnWE2i/tjwxY3KqIQ2xozsxBq0
         brQjRNmTRZc1MXQa8yPt/5qQN2k3+lfn0dQs/WJbaYW7Ntf+N6F9ME1dC2JQo8jK3XOn
         LExz+vJXR8j40RDA7Q8nAFyfXgrymHIaPbgZexr1JBG91CN488J0ymPXrv7/7aQ8A/sg
         /Yoy0i/RZ+9Q0GMQ+GJhAR0+OJYEKPVG6Kmdwuo8rh6opf0Uyo6GrFbgHq9kspziOXbF
         xVIftGxeziDIVbWozMxV1zFmox6hTcpAXwDWQ28+4hF2SEKvYiWmVleDQoJXY8sNpUE7
         I4Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575003; x=1797179803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gjhy9FW3XStjtvTZrBimKDYPiuWrOtKJzNHm4I8DCbQ=;
        b=lZGPwMspa41UWj60bE4i3oLYnFwDr8TJEj1V6Qb6pMVju1oORuqFpBD5qvhFu82p+e
         JCVaBZpnLV+WK5BKSoLv0EqST0mExTpWz87v2s0t8d6n3Pq7lBEyTirvFQ3U9W2KqfJs
         GpIzA12e7x8s6H/wnp5iS2PAIk9ddBcprw7gOUM69csfHI3LbgA5NyDBSSIBIVHn5/Xl
         kYQA0az7muEepvgxwdNDNKI5M7HOFWAxP5p/p1j+IvAmJDHzqqwJMTIIGFihEMiDLn7p
         lF1OTUbTpP9sOGBqFhHnOkXOWm53fmDR7wlCP68yjAHSC1a1k1k4jeF2gBAGD0YLa/tu
         NILA==
X-Forwarded-Encrypted: i=1; AL+hErGkkBiTqKLALezcr2psLrO25eiuiLVxgr5g3fR514TImRR98OyerVDcTge29LBF0FXsHEshMyS8xFcOaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzmo4/i+xAXv2YmBPBJ0o1lwnT864w50z+bTrg3QWrizUlb30+
	7jcBuKDPKobLFqp7vGBS7UFceLG1EK0WMsYoIUYR8rIAmNE++lyFFUX5
X-Gm-Gg: AZFdTZf6v9aoED+zUnesvZUvZG6EtsjRqITKlDFkSbx93ptOXMICoqVioSw5XEPpovT
	1DMw+Ubj0iasoYBntXmeuGscjHszTMYdOzuR9F5vdNoGvznCjZ76597T81a2bqvCYvm9d5sipzC
	ONy8olZ3hTNmC2s9W2y6UeJkAGJurxg+yED1oTKbE+7r8WHEVpU1V1QLkbCYw06CGyGylWP8X7i
	e2aoAx77wM1GC5BzGbK2XBRCXkoR/2ms2RefJak0ZGcBvzN43QqGB9F9gS0LM6G3szRixMijlnk
	d7H8tudgSvx4nGznvIk8E27oINgVP4u2coiwyXq31fjEMyz+ZUF1JuSqS2ZGmDphz0nb9qhGZXb
	WPyjdaYNqSu0LI2S6peWrhXzxltAYB6lJOT1B/DsUxHBTPwfMfr3OI5tZIjFVqcBeFQiLfRdrda
	Jh6dF/7xom8Q1pneKWAgA/GDwFqa1JbR77RL50+VCvuAH7xi+faBM3qJDCyNlMOHbMEAQ/KrN/0
	Gmxg3xlXvO3GV5V3u3fy5rXKdN1zH0HwpNrylJ0rQUDSb/hGJLcui7nenabqlElxdvk/LSNXBpp
	FF1xUt/uBvfnaqmLUYxdCUZYMd5RWfJD3w==
X-Received: by 2002:a05:7300:802:b0:386:b745:ac60 with SMTP id 5a478bee46e88-3875218d975mr9280434eec.18.1796575003027;
        Sun, 06 Dec 2026 08:36:43 -0800 (PST)
Received: from fedora ([103.169.241.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm33310278eec.8.2026.12.06.08.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:36:42 -0800 (PST)
From: Bharat Dev Burman <bharat.singh7924@gmail.com>
To: Takashi Iwai <tiwai@suse.de>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
Cc: stable@vger.kernel.org,
	Bharat Dev Burman <bharat.singh7924@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Enable mute LED on HP Pavilion Gaming 15 dk-2xxx
Date: Sun,  6 Dec 2026 22:06:16 +0530
Message-ID: <20261206163627.87681-1-bharat.singh7924@gmail.com>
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

The mute LED on the HP Pavilion Gaming 15 dk-2xxx (PCI SSID 103c:88e5)
does not work out of the box.

Add a quirk entry to map this device to ALC245_FIXUP_HP_MUTE_LED_COEFBIT,
which was verified to control the mute LED properly by a laptop owner
via hda-verb testing.

Signed-off-by: Bharat Dev Burman <bharat.singh7924@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a0fbcae31971..40442c19ccaf 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7977,6 +7977,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x88e5, "HP Pavilion Gaming 15 dk-2xxx",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx (MB 88EB)",
 		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ed, "HP Victus 16-e0xxx (MB 88ED)",
-- 
2.56.1

