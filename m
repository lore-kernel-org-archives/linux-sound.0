Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753575;
	b=oEXZnqcRTY+U/3svYcg60jbABn/RdDTXPntOtuVTN5Br2esblwV1t8FLZCy0J8+wFUC3
	 nhg4N7b8JF0LQEqIzXl1sFRBPl3zmr/m5QMSIv14GP/w+qApSspI3fjC3ntvaFDrWga/m
	 +hl60Z872cUIYF/4D+A+36x5Cbz0ED3saED6ZMbj+7Bz+3Uhzz8ZokJPzQbcqqFQEJ+G5
	 dX0MiRB+gLQbFGYWLRikKbEQmUEVFWpG9DzH9BUZSEsc/XQU4A9Gpy3rtbIKW7q8/UmXh
	 buFytrcuDnAxFQIe2FpIkFTZDsKZ1wAaiNfiO+o0GbHEcxIgPUSxkyZaLfCuPHp6r/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753575;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UNV3c8xTdSjHzHzC67F6mR6flLGeqNtIR4EYcHeeHf8=;
	b=N1mhsuspCQTNxvtWpFipxAKRhqSF+FAaKJEc6aet+gDTbqeNJ+BChzh+NOlBI7aEpPRq
	 zp2CTjGiTlcZqJGF0dAboSOaNLIy3n3cO7JX4QnbsgoCxF18NXFWbJ9A/HDUHY2snZ+eS
	 agPS0PbwJI3DJURJithtHdThGNMUUJLbO8ziAHjnwkRnmFm8/TB8nyXNq4mlYEJIpS6G0
	 O7+AVMXUG4VlNOJc0T1iY+//plZETzTbwYvfzMKNY1wsaYhfNknK2fxhv8iyXjuYgvvpU
	 uKmrE84oKO48hZDVfmSaqE/dejofunrL1EnW73+v93qlaYqbHWMd8J9UyLGqZjoFqNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoMc6puW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E36606A31D;
	Tue,  8 Dec 2026 18:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoMc6puW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796753575;
	b=dLKl0+HxCwLKkfkuWiAKoo/uK/9yl6ldPEVG53Wb62tIrvFR9xhsAWek2JlG2pbQ1Ipk
	 6Nvpn3qChoVs9AokXWN+mVgW3fu6DcXAvCI+AbOWIFUY9OtsMEoqCdcmSMKyIdB4gD/y6
	 l54mXnlitK54qszJiw2yGtIibMo5mex/W27bg4Qx+jqHPZtqE2s8SBBKWEbY+WC/6J+Je
	 4VFD9xMv51sm7rIN+P585H++Rmt0gvW7EIhQ3eVR7StnttCIBKT6HMVyRR9zOoLanmo8b
	 4/1I3RAdjBNu6lSdjEkHXZDC6jDAJv1JDvtAqMBeAp3uYN3I6U20XHU/OQWId4Kg9kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796753575;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UNV3c8xTdSjHzHzC67F6mR6flLGeqNtIR4EYcHeeHf8=;
	b=bqMw5FndOdUcpXyuCotswIQQHLaI9AiHjDDza8AlYErBZR4uyiiRFyoBEqQVwk9LD4qd
	 hegrddrSbfutz2ZkdO9A/85mbbTUEod/w14PWlcHa4KGJEsROHnWW7PjIlbNxX1j67iIi
	 C//IXGSYq9izAd+79+Tlz3qvGQJf4Aoef3YWdBdT+sZN3S8Xxp35NL/SgM+UVkIIJ0Qyv
	 iIuLGYFe+wocVA3y7TlqCnXJ8uZ+54iQ4RoSBIdEmU/EgZ9SVuCzKPekfuhIYMw3eBNPc
	 v0GisX4DGr//QYzyif1fp3LF1FKtG4syAu1quegRslAHGKuf6qFt8LwlP5rRvlvnZUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9833D1F0092B;
	Tue,  8 Dec 2026 18:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753575;
	bh=UNV3c8xTdSjHzHzC67F6mR6flLGeqNtIR4EYcHeeHf8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XoMc6puWi+QcA45p+sZ/Nt/nN72Dz+Oh8KC6eJ/qYaseznytxU/8pfG/3qUx1x7QR
	 qX0aMQn1++9nJvyG3Vx0AM/l8IXMCRdT42ZtZxJZLHo6aIgI4RFb18Kam7EegWKKL7
	 zC1szNoBt2U3i96iv7c/3IoYRJiWzjPgqm/FY5iGHkBoN1c4oY/fjnrYz/bP6LbmWO
	 NR+JkVyGyE1mrMoVUKLbLYPK3lG692rosHcKxY8mbN+LI8bx7Xsoi3chn8kBWA3cUG
	 m65KoYGMqdkdTB1AkJogpoi6wuGn3tQe6cMweoLYveltbDfLhvz5OqfHNDkY/oXJcU
	 Z4sFiIGV1lYMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 254C451467;
	Tue,  8 Dec 2026 18:12:54 +0000 (UTC)
From: mostan via B4 Relay <devnull+ping.mostan.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 21:12:30 +0300
Subject: [PATCH] ALSA: hda/realtek: Add quirk for HP EliteBook x360 1040 G7
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-alc269-hp-1040g7-v1-1-8c74c7f61b9c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQCZLUXkW60DhJphSVREtBv
 LtRl2/x/waZk3CGV7VB4p9kmcYCelTgYjcGRhmKQSttSKsndl+nTYNxRlK1ChaN9bX1ZJgagpL
 Nib38r2X7vp3X/sNuOT+w7weJvPUedAAAAA==
X-Change-ID: 20261208-alc269-hp-1040g7-67f47f16e191
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mostan <ping.mostan@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796753573; l=1646;
 i=ping.mostan@gmail.com; s=20261208; h=from:subject:message-id;
 bh=5YBbB9fI9UK8eegSYG3RGygHKge4wfKKCi3ahd0dlEw=;
 b=r5lh2U1GFWkIKcQAWXGfrfjlnGr0kBl5uTH0fBWVSliUxifHz1UdgDG6yu/Ruto0wdK7YZHlQ
 rpxy2Xh1w3dDs7iHEqYwJjef9YwMYZLP9y6GB/KaxflQTWENPyQW84s
X-Developer-Key: i=ping.mostan@gmail.com; a=ed25519;
 pk=/T051kk2k6QV6YY+aYNn4yBzsLDiZh7ftQfWcUhVi8c=
X-Endpoint-Received: by B4 Relay for ping.mostan@gmail.com/20261208 with
 auth_id=1806
X-Original-From: mostan <ping.mostan@gmail.com>
Reply-To: ping.mostan@gmail.com
Content-Transfer-Encoding: 7bit

From: mostan <ping.mostan@gmail.com>

The HP EliteBook x360 1040 G7 (subsystem ID 103c:876d) has an ALC285
codec with mute and mic-mute LEDs driven via GPIO, but it is missing
from the quirk table, so neither LED works.

Apply ALC285_FIXUP_HP_GPIO_LED, the same fixup used by the HP EliteBook
850 G7 (103c:8724). Tested by forcing hda_model=103c:8724 on the
affected machine: both LEDs follow the playback and capture mute state.

Signed-off-by: mostan <ping.mostan@gmail.com>
---
The codec is a Realtek ALC285 with subsystem ID 0x103c876d (SOF,
sof-hda-dsp).
---
 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index d067f5b07..ec61f0f3a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8034,6 +8034,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8736, "HP", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x8756, "HP ENVY Laptop 13-ba0xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8760, "HP EliteBook 8{4,5}5 G7", ALC285_FIXUP_HP_BEEP_MICMUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x876d, "HP EliteBook x360 1040 G7", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x876e, "HP ENVY x360 Convertible 13-ay0xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x877a, "HP", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x877d, "HP", ALC236_FIXUP_HP_MUTE_LED),

---
base-commit: e5f6eae012fbc6139c1919eaa0451c12347597ee
change-id: 20261208-alc269-hp-1040g7-67f47f16e191

Best regards,
--  
mostan <ping.mostan@gmail.com>


