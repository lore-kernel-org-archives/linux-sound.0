Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573826;
	b=r6O3JIzCvGsKz0OxVdk9+H0ZU/VP3Lvwl2WX/kJvJKwupSLbrT9IXjsIgxyPlQ3skR75
	 wuyzFXtH8Ze7xSdhMcGpA3XkeR9pboHaaVXiIJXSBHmsqvO8XNsx6dZfWcpGwvu9aaXBr
	 e6VyYZKwRF2UodM+mmw2OIbiXAY7kxwJPT/7Z+dJmPc/5Pp5IlRY8wsVsnDapKaKUrDqo
	 uJa0KLFEmR26FVE5RfITCdZ6QNeNVK3mIRGaf36AUM66lPpy9l3mPw0X9KnJrwAJaHkmU
	 F5O2jaWYmuMeWXTf/axA+URRJbwa5lqBvRIeunTDaL9W3rkQSyJEM1e+NahZmmYKBqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eKJh86RWX5+1ooiCm8RCFxI6RT9/C2NnpQa1F5tjWFk=;
	b=v6vTw+BbhaC+xJ7PWIKufki0+M3QUFPXXIBa2PzZZjx9KSxoG1MJFMXwH5B708f7vpbF
	 CUkagv6oI+ZkPJLH5Y2a7D6+TBFKNhTNm27tT6ErugAMGsW2+9XzNbjijiJ6y2qoXuoPW
	 sWJjiBj1S3c7ErfEb3la0eepZUn9tiQ/jWmeng8yRkiMQCsTygD0m/eMPww3PL82opDem
	 /dJ40uDD9kW/Yxw/X29gAl4e491E81gtBIJCUulHI1LgpDPSpUulyhEn/SBHjGuN0p11q
	 xYfNxQq0cT/5qE98BcaUeXQCaLTuIYSbSD2Ik2b+x2CCterdruT4GCRV7ygemuhnW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDchtDKT;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E8A606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E8A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDchtDKT
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so5827139c88.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573825; x=1797178625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKJh86RWX5+1ooiCm8RCFxI6RT9/C2NnpQa1F5tjWFk=;
        b=fDchtDKTcBCXAWF3fvqyjlRyAgK1pRN34N/K/XcDd8cbMlJK+1+AAXqcXxqpB+VRo5
         Rh5DX59sPurWg3Y+5NCQSkMGUclBEXRxYPSqy98L4qI/2PX7/x4+ScQwS0BmtZotCXtF
         xsPKmiNybmqmJemKH5/dyGpgGWBADKCASvbdJIfltoUQZPtIAFH8hsJHk/07jksW5991
         Q3G1zRrQZiJHXW20u+AcyxMBiuzq4L9A5E2OGhw2Z2PVH5MgYKA2SLfUxoWK6JGtUA0F
         T+CvJ6GOup3BUxKwQPPFynG2qWdh09iz3HJWGueLgt96bE5NedQeluwGJhqYvXw3RWZv
         PJmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573825; x=1797178625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKJh86RWX5+1ooiCm8RCFxI6RT9/C2NnpQa1F5tjWFk=;
        b=WmDT83gBLZ2gj5uJIntCrREk25x6ZDav6BbBTH5gRFurCXFzLPMgV21u0ak77awfmm
         jkXReRSXKZSr46jeIuH5o+W97DJfZBitox7CCMCF62KhllxfCpSvAkmBg7KtzwOGgwAb
         kV0PHD7Ga4nSQDe5OZaBkLtHbC87PeZHxuHtAdTTJqsdogZQVOow0pgwU1xhUQEsqT5H
         z2Xv8B7MJu+Vr8NGjXZEElQhcInGhFMK9xdXlFdjsPl9cytg2t9A3veLSJXI6s8I93s4
         dXBD3b/Kz/tiB8hBUrOAcRmrefSw9HY2WJ4lrBK8cVtZSTfMg4BaD+2eT0QS+4kFVq+S
         HRMA==
X-Forwarded-Encrypted: i=1; AL+hErFSFdBJBRV6ESWdgOGaIMQSL19b0Fv1oeFZjnEBJ6GCywBaqTNJobhMVZdXXTnvEyXekZ4gzNBirEQV9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/jVaabempooJZLkNva6cWpmQMbBfpO6zewOpQBskjhidFQ7HtC
	EHzpbULX8jKzpVC7cK9TB4Ctte8e2Fi/B6WqAMb3mkdmnkGae/6nPT47
X-Gm-Gg: AZFdTZdCLZIgN3dH6fRMrDSotd5cJQylteEs6M78Ou8eQ1VecZdQCMzLzeftYkyTl+1
	AiSDTWd67xNqwU6JnQR+25yi6YSmgzi4lof5Pjq1MJlxH8v+08qbVWXq45VD8KU5ha67fe7Pxq4
	cInrL3B7rQEcKj/1WTEXTDGXBRAVTBsmJiG6LVCUKQlXMlKG+JXOiK3BFW3T1y0p6qvr+SbJmuU
	K5QEiW77ho25OBbavCegSrtdVCzSabOj4kjpMY24kktpetf5oEr2oAGJ+G4wxsKPCTWyTbHzpME
	YLmS+SDShbX87ydg51EZg0rjaeKTwwInuJlN8dpkPaSqbifT0BHlF0++Pnenxdgn9JQt4zOKS5S
	1lawiUJQcE/RJ2Kz0+DkKSYuCk75Ng9wyUDcUKN1bYGyrgrKg1aESfZmhzig0zVz+R6R+GcTpdl
	AV/WieHvUsslbqAuiacbUQhyNFg8eJQ+tU1c81iak3Ye7WvvZX6ojq7vl+GTNdKrn68Iqd2uRnq
	9MHE9JKNGVOye9T6iNYUyVy8LEpRD3bj6QIgFU+mz8eU24KxglvZy/NC8Q09xrw3yy2lxM9/fVN
	eiIfNY14pUs0m841mI4JKyyTdkXVd2V4
X-Received: by 2002:a05:701a:c9db:20b0:1b5:c305:2f6d with SMTP id a92af1059eb24-1b5d70cc875mr7897253c88.7.1796573824429;
        Sun, 06 Dec 2026 08:17:04 -0800 (PST)
Received: from fedora ([103.169.241.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm24261603c88.11.2026.12.06.08.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:17:04 -0800 (PST)
From: Bharat Dev Burman <bharat.singh7924@gmail.com>
To: Takashi Iwai <tiwai@suse.de>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Damien Dagorn <damien.dagorn29@gmail.com>,
	Kailang Yang <kailang@realtek.com>,
	Eric Naim <dnaim@cachyos.org>,
	Matej Sochan <matej.sochan@gmail.com>,
	Denis Yakovlev <mfthesun@vivaldi.net>,
	Bharat Dev Burman <bharat.singh7924@gmail.com>
Cc: stable@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Fix mute LED quirk for HP Victus 16-e0xxx (103c:88eb)
Date: Sun,  6 Dec 2026 21:46:01 +0530
Message-ID: <20261206161613.84727-1-bharat.singh7924@gmail.com>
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

Commit 72919c57a055 ("ALSA: hda/realtek: add HP Victus 16-e0xxx mute LED
quirk") introduced ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT (masking only bit 3
of COEF 0x0b) for HP Victus 16-e0xxx (103c:88eb). However, on this
hardware, leaving bit 2 untouched yields 0x777c instead of the required
0x7778 when the speaker mute LED is enabled, causing improper LED drive
behavior.

Testing via hda-verb confirms that 103c:88eb requires COEF 0x0b to be
set to 0x7778 (LED on) and 0x7774 (LED off), which corresponds to
ALC245_FIXUP_HP_MUTE_LED_COEFBIT (mask = (1 << 3) | (1 << 2)).

Switch 103c:88eb to ALC245_FIXUP_HP_MUTE_LED_COEFBIT while keeping
ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT intact for other models that rely on
it.

Fixes: 72919c57a055 ("ALSA: hda/realtek: add HP Victus 16-e0xxx mute LED quirk")
Cc: stable@vger.kernel.org
Signed-off-by: Bharat Dev Burman <bharat.singh7924@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index f874eb782295..823a99ff209a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7954,7 +7954,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x88d0, "HP Pavilion 15-eh1xxx (mainboard 88D0)", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x88d1, "HP Pavilion 15-eh1xxx (mainboard 88D1)", ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88dd, "HP Pavilion 15z-ec200", ALC285_FIXUP_HP_MUTE_LED),
-	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx", ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
+	SND_PCI_QUIRK(0x103c, 0x88eb, "HP Victus 16-e0xxx (MB 88EB)",
+		      ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ed, "HP Victus 16-e0xxx (MB 88ED)",
 		      ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x88ee, "HP Victus 16-e0xxx (MB 88EE)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
-- 
2.56.1

