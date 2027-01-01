Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765709;
	b=DjEhImzmDHAeQKnAZlCJarCedc6LXH7pqTA/O/TvHnB3ebXZetzjV2gblHn25enlpZsL
	 pEgh4UqtgX5od8wqVTZ7ruZpIxi2blLeVSm7YB6jUB/rzYsftoI+rSlnegrbpaTfjmZV/
	 JhP37Uo23PWz8GWuBDalJ27ffEKLkizCCYEVBKnLBSy9fUxBVBMMcFN/DEb4KGLq5tLt+
	 GTphgGryxdDm3fGy9NH4IHFy4yYdnNE9ka4yTnoDX5GXlP+of32+yf40BqQrz3AYK16dm
	 GWFicBkKpyldO62aMFLehVqBQ52m8ZRBfCR82V1GACiRdxs/0ojUbnNKaNtMXcZCdvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765709;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b5a5Y26J5NkOFoThl1gTQr22sT/p8oczV+7segF/W9o=;
	b=hMSpr8XexQZDwNMtmyqhWRCmHpiaTm5ZPrxNFSo7KpDVo3Kdb+dKTsZsJvJvCrlQdGQ0
	 tFzWda+pFYcHmveNYPvj4avkgZHtem0UyEoO1Gg1SYfTHdTB4WvavtkH3lIK+QKkArryQ
	 SxQgOIAylVG3dgHy1ORmY+x2CroWpTH7Jh7kQjUj6jqCBFrwcG1KFep/Ab63ZtDBcnmFL
	 GEpjd50rRX07YtHHYPS6MCpJVlOrKX8RnamRAWQilJZAUzwgfTzHRYIvTIN942N4mf5M9
	 07uDYbZ4wpVWaX4IQ4dKBdLtfsdX+xloa6fF9AcozoxfRFt0yP4THR9ytj0m24alF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jers.net;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7A3606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 01:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jers.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso1651893eec.0
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 17:08:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765708; x=1799370508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b5a5Y26J5NkOFoThl1gTQr22sT/p8oczV+7segF/W9o=;
        b=v6R03itQCMlsVVtRER49ABSgo+64OYJC0glppFkAsa7ppkwzPc7rI2axp+mLBdCc4p
         BbuBUqWV0t53fMuPW3EFuFleZx5FpEkhwsacPgU2u1V/59GlvTwI3azgThU9FQ8aqWr6
         8LahJyfgExK9SmOMrYvpNQO/w1+ewZYc5kyMhiGom198GYbsK2q5ba8Tq7r0kdUgzPFe
         dzvdfBDiboGwaecsVA4k6cXtAEy/3uOcZyD3vpU+9UauOGGfwKfENS0hO5HdsT/MPZLf
         zxFllnxvr3Ubosf+tIuJT2Cel36yo8x3KoKP6883bED28gS+R4eqnGZ9XZPx1vjGLrQS
         vdcQ==
X-Gm-Message-State: AB4q+uFOatUHmU5XIi/wiastP4TaLbEsHYuiLmkxB0auTspbc2vuaOg5
	pProxrLq8VrK7R0IU1rtNGoWIXC1qVMSC0yVY9Kra5YoWNoEkEy1ct+YU8CWwA==
X-Gm-Gg: AZFdTZcYNthmsHfaqkFvNGzw4Y+oYXHjMfX2t/TFWmVYLBjXa1oNSgQri2Wg64mwhh6
	yxmswRtL9pWkLfS8qSWUG8Pb/LgEoYq2rztGw9u5aP4ORdoGN2FC+SjE5OwyxKgUwvEhMaFxcw0
	QFDWQ/sioaJtBUzsjRA0xVPs573ULp0h7z00ZS0vMua/X2r8zMpW0QUGfP8dxUFyAQH32NEEIrh
	szkZ4Sy4ghHtsGpMmn0nWydL1sDw8VO10+Pl6u3ZmGkcLto+u04l7GkEGWc4oAb9J552GSYZXu2
	VZ8SzwmG7lu1ZnXkd1tmdNd4EjkamElqeH6bxpiDnff/2JvQIsdxfFs5D7Bq+wPQpbaMnEXkYBJ
	FVn3+XEv7lSH2mpRjhFdQylVIkWdXdv3N8YKQUHbMY1M5TVBie+3bur3sEIvr0DNP3MDgrBGaOb
	qqJmKL/9ymjhfrWbItYkLUxdRqkk6jb9eBqkcdddHafol9qQVCJdhitjf+8SVkRZCjVD6/BWsiu
	PR0kPwpc05RZ0FHZdXIKV4tfyYIPeyBLo4TWcpfHlkHUKjRG7+4JJYbzqgcF3zuPYtDdKdG5QYx
	n8SAGtm0dsU/11/VcXpcnINeuxw9Dh4DAyABMWxuLLes4DiB/fNiIwp3SrcuMSeMRw==
X-Received: by 2002:a05:7300:4351:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-38b1820840emr50089625eec.11.1798765707616;
        Thu, 31 Dec 2026 17:08:27 -0800 (PST)
Received: from titan.jers.net ([136.38.143.113])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm74565269eec.27.2026.12.31.17.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:08:27 -0800 (PST)
From: Jeremy Garff <jer@jers.net>
To: linux-sound@vger.kernel.org
Cc: Jeremy Garff <jer@jers.net>,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Subject: [PATCH v2] ALSA: hda/realtek: Add quirk for Alienware x17 R1
Date: Thu, 31 Dec 2026 18:07:47 -0700
Message-ID: <20270101010751.2787269-1-jer@jers.net>
X-Mailer: git-send-email 2.43.0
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

The Alienware x17 R1 (Realtek ALC289/ALC3281) has a second speaker
pair (woofers) on pin 0x17 which the BIOS leaves unconnected, so
Linux plays only the tweeters. Add the machine to the
ALC289_FIXUP_DUAL_SPK quirk table (same fix as Alienware m17 R3,
commit eb296114d5ba): pin 0x17 becomes a speaker on DAC 0x02, one
volume control covers both pairs, and the Dell4 mic-no-presence
fixup chains through so the microphone keeps working.

Subsystem ID 1028:0a8f confirmed via sysfs on an actual x17 R1
(Tiger Lake-LP 8086:43c8, 2026-12-29).

Boot-tested on the same machine with a 7.3.11-arch1 based kernel
carrying this patch: pin 0x17 now reports "Pin-ctls: 0x40: OUT" with
an active connection to DAC 0x02 (previously Pin-ctls 0x00 with no
connection), and a "Bass Speaker" playback control appears and is
enabled. Bass speakers verified producing sound.  Microphone recording
and playback verified working after boot.

Target trees: v7.3.11-arch1 and current master of archlinux/linux.

Signed-off-by: Jeremy Garff <jer@jers.net>

---
v2: the v1 diff was corrupted in the mail (indentation tabs expanded
to spaces, long lines hard-wrapped) and would not apply with git am;
this resend carries a byte-exact diff. No code changes.

---

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4c0da98..1c6e95c 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7909,6 +7909,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1028, 0x0a58, "Dell", ALC255_FIXUP_DELL_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1028, 0x0a61, "Dell XPS 15 9510", ALC289_FIXUP_DUAL_SPK),
 	SND_PCI_QUIRK(0x1028, 0x0a62, "Dell Precision 5560", ALC289_FIXUP_DUAL_SPK),
+	SND_PCI_QUIRK(0x1028, 0x0a8f, "Alienware x17 R1", ALC289_FIXUP_DUAL_SPK),
 	SND_PCI_QUIRK(0x1028, 0x0a9d, "Dell Latitude 5430", ALC269_FIXUP_DELL4_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1028, 0x0a9e, "Dell Latitude 5430", ALC269_FIXUP_DELL4_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1028, 0x0b19, "Dell XPS 15 9520", ALC289_FIXUP_DUAL_SPK),
