Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798829034;
	b=mRgGIdKCtx5eNh4QLcKjff/Pu56PZEnSxkTx6+HgJvjuQVAylvBUGDaGBalus9gX6CNS
	 cXwq0jMtacxpkeR70XFnn8jo58Pu6GGN22dZzsfHDb35b9Z5KmfDdDslxB8IYJZZOLO28
	 EUCvv54DiabyvlXpHn6W4L20M8A0GMyxbtzO5Dhzf+uiuvyxE6WqOl4wtYsNmAKTKBDNP
	 6o4V7okcCYZ6fF/oTEVlSVFlfE0lzN64y96amxqhaN5yn+pcbuzIywAuuKTGnQU5mvscL
	 s2E6LHw1PTBrMRfN2j509Fzcj7GauCB5g7gujpVJMO4N4zWqNmGVDvIoGOpeI9lq4Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829034;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7If12JcahTcRGDHd0XhUgxIIse3y7ievguT7OHm9p9I=;
	b=0++CnLeEp6YcUEJSe9JY7bBulXFN3jDqQLTmDzz+3OtTZvMfntOYRPM1AZtQpt1pwNlS
	 gaz/+FxQwr3VqAyTAuaWxtlB0gu4l+lupbY80RYTuikB9c6vGGIcOC7gJ4rO3KJOxGIaz
	 N4dg23MZX2ZHLvt4IgiqTNfJJok4TNubW7V4uvZLqNtZI9ytf9IDVbJqXJyhgO+XN6B8u
	 EVJLp633U8QLkJeKHupUtofJXvTguFaNjxeWYZP8tMfeu+T/Y43YrCCRD1Vy4lyqOxNRj
	 /31UYCX7gxbrbHIDhKSe36xwfdR3kyrNz4sqo+X1znXtuf2/wHxg26OqFRI91RKpVNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpuGqopm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723B4606A696;
	Fri,  1 Jan 2027 18:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpuGqopm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798829034;
	b=DyNDvSyAn7CpcNmCkHmSopZvBLX3l0T4pL4G0IBaEjObmw9rKJKS1dD5tUkhGvj3eU54
	 sE98m130sg8Phjo6fJHYXHArsgAlHg9DKoCQe2uT3xnYAh8X67A/rKrPW+SCYD71oQjZh
	 lfFJgoz74wv0iYPJ306ZrXvMCGP0scFfqCpC2CrsSAqBgA7PLXJRGycIuB0yKthkRCo9x
	 zF6vBqmKVqIkhh2bAa8wd8uoQmtNwv/2tA8czXG/UzzhwQsbXNhMxGFZXXlWVlBAbPFF7
	 SJO5kZ2aS234wFwycJ7BbdfTD0zSjgf7D9kEBZJK902151ltzFXVM0/Njb4ksXPkAHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798829034;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7If12JcahTcRGDHd0XhUgxIIse3y7ievguT7OHm9p9I=;
	b=dKLBhl+ic+nk+GtJuT3FVxrQ8SxPRUUXrNVxpJm4qXelYoKwMO/DMo6CsPM6UlZ695cH
	 g7sSSid44Jvm8ZFBHAU1J5ZL3Q6ehsgQWdHwR+t8x3z6tMFMuQZPRFEJT0r4ZwnDq2XJa
	 jQiVCAcZFKzDsbmWLeMOfEqtJ2e3sae2mtPu1a+wNGAP62M21IFoksSBzF79PER3DeFqd
	 53UkiOyYQyx9xxPA4eEAxQOqEjeXNszGoTvBZJbOh/m9531/cN94nmvjgZOYrlYYyLsAL
	 dEZfLT5bF31ihCUeg/yXyRWebeWa8319BMbLvUe5VRIJRjQnO3w5hwAGwkwr7yJniYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9315F1F000CA;
	Fri,  1 Jan 2027 18:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829034;
	bh=7If12JcahTcRGDHd0XhUgxIIse3y7ievguT7OHm9p9I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YpuGqopmAWc12dmowALLElWaHKqGzF/QKwX5I2BaPutWdwdJIbMN6ARJvuDMc18DK
	 MMjfvVOpwqgD1VRbi2GNfVTlJuFV1IwD4YGW4sLe5J+rm/TBvb0CZNWVKftC0gNdrE
	 HKD8yzyQOBexejwiS0IvbMGHTJzI1Hl/g6DshOpUksqf/t3iEiAhf46mEpCWqgAdRN
	 EbU4g7jedSC7txRPuGO7RUkdv3hUaWfabGdBv8XX7aVykmxcGoU/6S5Nx6QHmB4krF
	 ILyBm9JmxIf6croG4Z9qeVeLojw616ZcSxWSIcYRVJlref9k0cDdxkfkyxNiHzBB6j
	 mEj+ItgahhUJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1FB1E5517F;
	Fri,  1 Jan 2027 18:43:53 +0000 (UTC)
From: Vitaly Babiy via B4 Relay <devnull+vbabiy86.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:43:51 -0500
Subject: [PATCH v2 1/3] ALSA: usb-audio: keep the last accepted rate on
 implausible feedback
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
Message-Id: <20270101-d90-feedback-v2-1-72a424a36c8a@gmail.com>
References: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
In-Reply-To: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Dimitri Wegner <d@zerovolt.org>, 
 linux-kernel@vger.kernel.org, Vitaly Babiy <vbabiy86@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798829032; l=2392;
 i=vbabiy86@gmail.com; s=d90; h=from:subject:message-id;
 bh=MRKjgNoWxBIc/aUlWp9BciqQizSbMDKXfkbQ25Q9UWA=;
 b=KTmHaCMqXwy/p25Lhvrqi1WxNr9GEiduq1IDoAMpOaD0WJ+sNv5NQtf2Sy/PWNu8GfMBgMawd
 xJcf8r0TJgsCaByS7G3ADgH/tBr3WSAnwsjTea0XkwU0rmZ6P75xyMl
X-Developer-Key: i=vbabiy86@gmail.com; a=ed25519;
 pk=C5vwS2dqUOSYoYcu+sm5CIMKNJCGxzm+SJ9z8Y/Ecno=
X-Endpoint-Received: by B4 Relay for vbabiy86@gmail.com/d90 with
 auth_id=2050
X-Original-From: Vitaly Babiy <vbabiy86@gmail.com>
Reply-To: vbabiy86@gmail.com
Content-Transfer-Encoding: 7bit

From: Vitaly Babiy <vbabiy86@gmail.com>

snap_fb_quirk replaces implausible feedback with the nominal rate.  A
device whose real clock differs slightly from nominal then plays at the
wrong rate for as long as the bogus values last, and with frequent or
long bursts of them the device's buffer drifts until it glitches.

Return early instead, like the f == 0 case does: ep->freqm keeps the
last accepted value.  It is initialised to the nominal rate when the
endpoint is set up, so a device that sends bogus feedback before any
valid value still gets nominal.

Fixes: 0572664718e2 ("ALSA: usb-audio: Add feedback snap quirk for Mayflower ARC AMP")
Signed-off-by: Vitaly Babiy <vbabiy86@gmail.com>
---
 sound/usb/endpoint.c | 5 +++--
 sound/usb/quirks.c   | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 02f0049ca..db052dcf5 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -1918,13 +1918,14 @@ static void snd_usb_handle_sync_urb(struct snd_usb_endpoint *ep,
 		 * Feedback deviates from nominal far beyond what real
 		 * clock differences can explain.  This firmware can get
 		 * stuck at nominal+1 sample per frame, causing audible
-		 * pops.  Trust the nominal rate instead.
+		 * pops.  Ignore the value and keep the last accepted rate
+		 * (nominal until one is accepted).
 		 */
 		dev_warn_ratelimited(&ep->chip->dev->dev,
 				     "EP 0x%x: ignoring implausible feedback 0x%x.%04x (nominal 0x%x.%04x)\n",
 				     ep->ep_num, f >> 16, f & 0xffff,
 				     ep->freqn >> 16, ep->freqn & 0xffff);
-		f = ep->freqn;
+		return;
 	}
 
 	if (likely(f >= ep->freqn - ep->freqn / 8 && f <= ep->freqmax)) {
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 0b325ea56..580db7c9f 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2209,8 +2209,8 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep)
 	/*
 	 * Mayflower ARC AMP DAC (MAG Technology USB front-end): the
 	 * feedback can get stuck at nominal+1 sample per frame, causing
-	 * pops every 1-2 sec until stream restart.  Snap implausible
-	 * feedback to nominal.
+	 * pops every 1-2 sec until stream restart.  Ignore implausible
+	 * feedback and keep the last accepted rate.
 	 */
 	if (ep->chip->usb_id == USB_ID(0x0493, 0x4170) &&
 	    ep->type == SND_USB_ENDPOINT_TYPE_SYNC)

-- 
2.98.0


