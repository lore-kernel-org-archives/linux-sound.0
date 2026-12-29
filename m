Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798547560;
	b=zHduPvxu4IpfMOmQpFGW2cO+RTFZ0A1H6DWL17gkmqMuxTwf59B1Ea1/4MWe91IXbFWP
	 wzoRCUd49LzGZuH5rhJ/UgVgZUCsWDntT9a/WzYQSVsshN0mOw+JUDsFILib17hAcdCdU
	 TSTmweKraDr0Ly2PZ53SBBGowDK9EO4cwvmuDZkodneoLWZzxE7nCZotNPsJ1bl0dbqJe
	 73sG3FtRLMjDnIowTV0XkJeZfMLKFMDp5V4oIHjRL7s43ktYDF6f8mqR+Cb2jVeI01bLC
	 Am8mBq7guABhNUK8hl0Hp8YxQGiBpWkMv5HXeydORGfgJLKlRm11imbfXpZe3M0xpsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ddd28qg08TGQSWbT2k7Do4EPHT46fCEM3WmGi2KOZ2s=;
	b=V+MnEYQ4NCOKBaMgMfTjZatWkoz0wfZ4Zg5ynd8XC07EoQVecw4rdgydBN4ablSkUk+m
	 ju7ud3Iz9hHENCc8l96pqqZChTSVw5SzfgVr9h2rFKyPu5+V9zBr8IR6KbwNL3Lec6sNk
	 JT0jTv1opLKbVNGVIV41H6ZJyrxV9RNIWRHO8vZL/kWmDCcMTjMADAaAC7WKWb3fYqQ5E
	 tKnw+ZLmq8LjbJr0vYf9iqkS99P/QP7MUYPVHB0WnvYpoRJMBKsAPLWlYjyHYZCdTvc9i
	 aJ0L30tTvFj/MkWnLk025Q3IjMd96omqF5+PQ1wvL1OsM3ruXwPoJCTd0sfn0g9lJoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QkH6FO+2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFC6606A683
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 12:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFC6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QkH6FO+2
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 68F14202303;
	Tue, 29 Dec 2026 13:32:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798547550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ddd28qg08TGQSWbT2k7Do4EPHT46fCEM3WmGi2KOZ2s=;
	b=QkH6FO+2eVTQAJExAngXbF8dkIjYXMkFUedE2usExs+NFi77aES8b7JNP7b5H22oIaQK6c
	eq7e9Y44Z6q9M7TvSs1lTzfwH3ui1/B1oQ3wbeDjfYmUAfuTFurTnSLbfWuZkHB4MOoypt
	5aVTbhA5cm2F6feyCEhOh1dXmaPPQlGrzoVbApSpsCzPW9QJttgcp+kRznM+iLAEXITd6G
	KaHfuYJIQRZf+sLTcD4q4t1mf52U4tC0TRKdlb3ZAb01sek2shWHXxAiNJbf5v6dy9iaa0
	kslY+NNSUy9YitLpXSBrmVm1DkaxO/RdGVbiQZIbIFzwJ3LKvLQMFfx23G4q5Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1798547550; a=rsa-sha256;
	cv=none;
	b=MWFOgWoZ6+/GQ2EKDg/hvdc/HGs9p2QTVa4kaYrL0ZQEyiLy6VwAI5ef79mlVn7S5Q0pu5
	xbS/sgdGX9+2zwSAXyGRvHkXXkWFOXPcJLFpcOdErqnWq+EGhEjNyi5TzFF/t/NAg3u535
	XI5Ye8Gq2EwcmNSXsXh3aVv61YscB9uagmJmIcD7DO9CYwTVe9HD2M3FCpln2o6PN5GLb3
	qqOGgx5IBySNrhEbuNiAy+0etcydSwpU4XSFmZNc/3GPlHPVYk1TL0uOaTqN6FwmlghZAn
	WjCly0bbZ45Fvs12Xi2A3/ukHPEvJuQJLjjOLudeqKbmUYaUkDe9Wu9mNTn6QQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1798547550;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ddd28qg08TGQSWbT2k7Do4EPHT46fCEM3WmGi2KOZ2s=;
	b=YIucBj6ZqNq5ct7nvNmnbDclmF5kSp1kkvJ8lc8GFPKqk3gb7hAfFybfxqf/t/ABGNw1p1
	bQAsK0A6Ot6pgNIN0oGedNniYV28pVtME7hazkWJqKtaCijxqr9EbTpaOmHirVbR/5DL+K
	PF6hSv5VO92Ns6yV04wBPidy5NbxwUzhkI5/2OmWQZ5p67DUng80ggjL1oYG1KQ8LHZrT8
	UgbfugAI8+w5h0rudETFGVeJjEv++/56MdDsQzG073TjIRk2eEMiyc4xontoPYrKi+D4uQ
	jyu38ItZeqvXaCIqLqyYvFInknmMZXqwQ9qD2bz4P18PrrsslvR264ep+NMyVQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 431193811AE; Tue, 29 Dec 2026 13:32:30 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 29 Dec 2026 13:32:27 +0100
Subject: [PATCH 2/3] ALSA: usb-audio: Move the Sennheiser PC 8 onto the
 shared PC 8 map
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-pc8-db-range-and-names-v1-2-b26e6309ad32@pengutronix.de>
References: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
In-Reply-To: <20261229-pc8-db-range-and-names-v1-0-b26e6309ad32@pengutronix.de>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Timo Gurr <timo.gurr@gmail.com>, linux-sound@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Point the Sennheiser PC 8 (1395:0025) at pc8_map and drop its own. It is
the same headset as the EPOS PC 8 USB, and feature unit 9 answers GET_MIN
and GET_MAX with the same values on both.

Its own map declares -95 dB to 0 dB for unit 9. It was added by
commit ab2165e2e6ed ("ALSA: usb-audio: Add dB range mapping for Sennheiser
Communications Headset PC 8") to stop the negative maximum from making
userspace discard the dB scale. The bug report it links says the -9500
came from the product sheet's 95 dB - the headphones' sound pressure
level, not a range of the volume control.

The lowest setting is silent here too, measured beside the EPOS on one
bench with the same reference microphone, so the shared map's min_mute
flag fits: the declared range becomes -33 dB to 0 dB with setting 0
marked mute.

Userspace that picks a level by percentage lands lower than before. At 28%
of the control's travel it now reaches the muted setting, where the old
range put it at setting 25; a level saved under the old range converts
once, and alsactl then records the new description.

Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 sound/usb/mixer_maps.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index 643a1b81cbd2b9dedc45d7ee5caa0cc3bd3a62c3..01f97007b7a0b0a1f3673eda847d53de573883ae 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -354,13 +354,6 @@ static const struct usbmix_name_map razer_barracuda_x_2_4_map[] = {
 	{ 0 }   /* terminator */
 };
 
-/* Sennheiser Communications Headset [PC 8], the dB value is reported as -6 negative maximum  */
-static const struct usbmix_dB_map sennheiser_pc8_dB = {-9500, 0};
-static const struct usbmix_name_map sennheiser_pc8_map[] = {
-	{ 9, NULL, .dB = &sennheiser_pc8_dB },
-	{ 0 }   /* terminator */
-};
-
 /*
  * The PC 8 is sold under two brands on one vendor id. The driver reads
  * val = -7264/-16/192 for feature unit 9 and turns it into -28.37 dB to
@@ -855,7 +848,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Sennheiser Communications Headset [PC 8] */
 		.id = USB_ID(0x1395, 0x0025),
-		.map = sennheiser_pc8_map,
+		.map = pc8_map,
 	},
 	{
 		/* Weltrend XiiSound (Redragon H878) */

-- 
2.47.3

