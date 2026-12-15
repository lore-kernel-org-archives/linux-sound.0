Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339336;
	b=cdi7jsnZt2jKd7mARvWyYMgHYJ411mZAeMTPpxhRMWRYx3L/lcGCFvz2WEF2nb7T4mLj
	 fTMzpWPgst5a6dd4kN6qWlMHGFq+pGd+ToVdIxYOqmgWIBE6RTmLxVtuvz9nfKjmqitIX
	 +7KDkORUQ04x5iHGn5KLrAc+5MlNbRBIeID3W6UpPja++RvbAJVg6awlrRND84uzUzl5I
	 8eO4YzweMKquQlbYjB+ZMuoB9uoTeX3g90hgGj8oowNRmKL9uv008xNSg3NZttGmAIj30
	 j+c8E/ika4te5SPsQxQZlMeC+P2AN6j3Pu9uYXzdEDiemSDO1mwllE2II8Vv7XR7N9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339336;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+nLyOv8siixc+US6J9UY1FA54qc314uCc/xzSVdCFHE=;
	b=XC33FoOlKLRvCZBt1Ei/VGFxrR6yvOSY1PH0jSiWCGHeVHvQqbF5XPC1yzwBQmTQMv7D
	 UEgVDT2lQPWo6Z8Q+0H/nqfOu1Okmk9LznVRyL3MFOJoVK+JT9M8ZtGwn5VE8FiZYOIqk
	 8kTKX71gle5dNj1KEWjR8rU4jBpJAUFjCzerbRZC/6NvMyPLRcaqEw9+6rb5YQ5r1fHFy
	 pDmaKLYSAGBENHdfYLHSwP+pT6v2rf+5npOhSTj9KCgimDQniDfbgcBEnMPNUolE2L3Ft
	 5ZVP+/PK/ivAQnzzOP0t4mPOr1bbUgmotyv4Q731hWdY4VUOJpJkqWzXvxkf86ooCQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=BNji4eLm;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC42606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 12:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=BNji4eLm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797339332; x=1797598532;
	bh=+nLyOv8siixc+US6J9UY1FA54qc314uCc/xzSVdCFHE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=BNji4eLmkpz/7/egIfAbFX2sIttJyv2X2RuHR/DGMJFpTOQoqVOfN6WuiOP9o4DB1
	 opbi1R5hEteaPrOdZuopxUHt/c/+IDCP8s4Wv/0gv7XZy8ZFqRSJIT6exDwkgRyDSU
	 I50cZRrIkokGOqpulJguRkvimRL69vrO/B0HgthnftC8+EKNIRDbIPAnpkN0+yL6Ev
	 Yw+4rRDvx2JnwhuePmq2gStplQxDcVkDbxWY3lfzOl/phkpe77Sbeihsb+xFSKfx8v
	 STb9ZeqgmN2Ucl9uJf6T4Uet+zXILo6Ow65pYYWUWh8e1FyoEvh9fYBswJFEiQWVs6
	 2yCXANBWAfDHQ==
Date: Tue, 15 Dec 2026 12:55:29 +0000
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
From: Ilia Chachanidze <ilobilo0@proton.me>
Cc: linux-sound@vger.kernel.org, Ilia Chachanidze <ilobilo0@proton.me>
Subject: [PATCH v2] ALSA: usb-audio: Add quirk flags for JLab JBuds Lux ANC
Message-ID: <20261215-jlab-jbuds-lux-anc-v2-1-7587e0d816f0@proton.me>
Feedback-ID: 131802977:user:proton
X-Pm-Message-ID: 4afa6add86b13bebcbaaf8ea262905f2638eecdd
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The JLab JBuds Lux ANC (3654:4a55) fails the sample rate query on
connection, which logs the following errors:

  usb 1-5: 1:1: cannot get freq at ep 0x3
  usb 1-5: 1:2: cannot get freq at ep 0x3

The device also produces a short burst of static when the USB
connection is established.

Set QUIRK_FLAG_GET_SAMPLE_RATE to skip the sample rate query, which
removes the errors, and QUIRK_FLAG_IFACE_DELAY to add a delay after
interface setup, which removes the static.

Tested on real hardware by setting the quirk_flags module parameter
of snd-usb-audio to 3654:4a55:get_sample_rate|iface_delay and
reconnecting the device. The errors no longer appear in dmesg and the
static burst is gone.

Signed-off-by: Ilia Chachanidze <ilobilo0@proton.me>
---
Changes in v2:
- Use full legal name in From and Signed-off-by.
- No code changes. Fix v1 hunk header that was corrupted in transit.
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index a0976c6c8..af0b18897 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2883,6 +2883,8 @@ static const struct usb_audio_quirk_flags_table quirk=
_flags_table[] =3D {
 =09=09   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 =09DEVICE_FLG(0x35d8, 0x011d, /* MOONDROP DAWN PRO2 */
 =09=09   QUIRK_FLAG_DSD_RAW),
+=09DEVICE_FLG(0x3654, 0x4a55, /* JLab JBuds Lux ANC */
+=09=09   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_IFACE_DELAY),
 =09DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */
 =09=09   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 =09DEVICE_FLG(0x3703, 0x2000, /* NUX NAI-24 */

---
base-commit: e6dbeaf573d11043052c0ea0dbfeb47885263aef
change-id: 20261215-jlab-jbuds-lux-anc-83d99584811f

Best regards,
--=20
Ilia Chachanidze <ilobilo0@proton.me>


