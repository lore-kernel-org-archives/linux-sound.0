Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798336484;
	b=RmIPWvX0FigGHBVL/b9imwM6uF1UexovQ6/8dwLHIJytBiWZ65K9i2JhdQnoAqwwD1gI
	 Tlb3qcY3YQx9JW0Lzky3QAqDarR8UvMzEHqkhxXALriQnS3xWgbApNQTgVAi1vBdMMOmM
	 9zpJ//RG36LT322bdFakm716NiJJJ70k7ugd0weMDKSJaoeH9rDg20bsAwz+BzUOLospg
	 VYrDVTPCMcbt4B4aV/XtlNW81WHFubIViAry0Evqgoa/TQsc3IWapwdo/HLjpfgo2gZFl
	 OuoTB7D9lcaz3kgnnRx3GW74SsBgKOasgumOS91G5UOqRJX58f612lrTLglfWY0A5/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336484;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I3hBogTsZYEtqWH1viu2dT9wnKG0XYTbh216KYWDEnc=;
	b=XT3P7Clgu3R1tRZQ18UiSI9F+oRCLxBOYoy2Oxz9AQYYUB4XcAvkhF/GLpPjOYnZ+0Z8
	 ZFBOV3cFXjTZdcYNwgV3wcregB+AxvUMwU0Y9E41tl1AZJBkgZEZ+VnxyIN1L8WuyZvtd
	 TDbbTq+s/pFXGk/V65a+go95ttk+jxibg85mW1F8ec00SMNPgjIL14KlNZu44gGnZk3Tx
	 BzPmXgSUVykBdwRkickt2BNdtbSoIQ753HLpxljK9ViTVNl7X/BAhphx85+ooidQxuOg/
	 Di4kYwLpN1UZ5kBbmpOno6aNxRly9iYyXzUMvHaROsA0VRtuQNMUy3ingDmMAd8WRXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ls9jlXl/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3088606A31A;
	Sun, 27 Dec 2026 01:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ls9jlXl/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798336484;
	b=Sla/GOll1K7Mr1Q+f8/KlgR075gWseUFf5ZrVrLGvVOUVFF7SpGWDw3rsxHJhvCtE+qM
	 4VuSlC33JicDJaQDnRNF6Ta8m2dofKpUHSSrHaIiCRwGuK5nn3onP5JTVwzvUJSr24vBk
	 uwNeEag8zKCHllK5sPCBevZQqi+MjVnn6uLeDvxqi4YjrJnxtPZB6pBN/+Xi30qs6kwf9
	 9q0N7GQ3wwxHFzoU403DN4lO9dJzWooKUcB35jei0yJreIIiubFAXQhpNCfKTGf18wmz2
	 ag+WGCrW4D0fOtBiiYUzUmhp/2h8f5+9Ff/6g/12xpbhROGsYt5hbA1K66yWQ/PvNKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798336484;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I3hBogTsZYEtqWH1viu2dT9wnKG0XYTbh216KYWDEnc=;
	b=SZ/5BOD/rgn175J8Lcinko+tgHtQtH2TjMnfAsZWbYpyJsvXmSdHcFHebK847diNJ39Q
	 7HzcWGqfKITlNvZGHsCego+KrwnUqVWKnYIKvW8s9UWte+YfmkpQl5S6sV47QwGueooqi
	 90uBhzvGcx8WdUtz4DpdcvsckFa6BEhDgZhQjvrN+BCrIptkPVBz9ixlcRgdHPM7Y3rvs
	 AR6rmXCYNdhRAwbd+V6eJ6Bu37fj/LNMlk+m5ZhZ776rNnobU7fOsJHpGRw5BKOnjglYh
	 y/uTB/HoRtQNqfmYOb8a7cIX/rNq6npAs/BQqn1NmfImOhvj1rH3J3nNlWs3K5L32ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D09041F000D9;
	Sun, 27 Dec 2026 01:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798336484;
	bh=I3hBogTsZYEtqWH1viu2dT9wnKG0XYTbh216KYWDEnc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ls9jlXl/52YONkUhS218yWV38EZ+7OnTeASCUnn9N6Tu/sjODG95b9+SVB0x6LwKy
	 1lRV0PPlIxaK3xqeq3sswAoeBI0oF0PI66Y3LYI5jGyW+0cvPH2yWx/smFyu69UyJC
	 ucuFI4gCPSmOWu2pHn8tP2TDNmn6Y6U+eV/AarBT5bwYOTy//UFk0mfHhc3BfAN8qW
	 4HYrjaQrPNnfUmC1oqeCB9436r5fdvYts5dLysrFBoX7xkGc4Ak96UeBaEmcR8Y1yL
	 2jYiUbl+pgOgKf6QcgWasHAlSc0VOqa2TO8UfWi877ayuwjXG2gg0HPrCeRyXueBqs
	 dhxSwuv8vKeuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3222457EC5;
	Sun, 27 Dec 2026 01:54:43 +0000 (UTC)
From: Julien Roncaglia via B4 Relay <devnull+fox.vbfox.net@kernel.org>
Date: Sun, 27 Dec 2026 02:53:25 +0100
Subject: [PATCH] ALSA: hda/cirrus: Control SPDIF out pin on MacBookPro 11,5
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
Message-Id: <20261227-mbp115-spdif-v1-1-abe9390226b9@vbfox.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNz3dykAkNDU93igpTMNN1Ek2RDM3MzU3NzMwsloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loAMhQD8XAAAAA=
X-Change-ID: 20261227-mbp115-spdif-a4c167657768
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Julien Roncaglia <fox@vbfox.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798336482; l=1561;
 i=fox@vbfox.net; s=kernel-20261227; h=from:subject:message-id;
 bh=WL5LYvkrfu5NOojOKf5R6H8GBlk3M7LzbirYVMr6z4g=;
 b=tecU5ppxpR5+p7bXbLWoAgDUpiSV65Zzl8RjcIqFSSkW1al9G7WwREvPzku5aDs/V1wPR2/dP
 qkxzSVEXFjZA1qmdkQ1XZBeIRZM13gHLXKovj85YT2j1qq/rcmSG0Z8
X-Developer-Key: i=fox@vbfox.net; a=ed25519;
 pk=Uje0WVvYdrVtXHPZDuif3Wb1rOmIYV3nbBn7qOeiRq8=
X-Endpoint-Received: by B4 Relay for fox@vbfox.net/kernel-20261227 with
 auth_id=2003
X-Original-From: Julien Roncaglia <fox@vbfox.net>
Reply-To: fox@vbfox.net
Content-Transfer-Encoding: 7bit

From: Julien Roncaglia <fox@vbfox.net>

The MacBookPro 11,5 (CS4208, codec SSID 0x106b8000) has the same problem
as the MacBookPro 11,1 had: it is missing from cs4208_mac_fixup_tbl, so the
"IEC958 Playback Switch" does not touch the SPDIF pin (0x21). Its pin
control stays at PIN_OUT with the switch off, and the red optical light
in the headphone jack turns on whenever the codec is powered up, even
with nothing plugged in.

Apply the CS4208_MBP11 fixup to this model as well.

Tested with model=mbp11 on a MacBookPro11,5: with the IEC958 switch off,
the pin control is now cleared and the light stays off, also after
suspend/resume, while speakers, headphones and mic still work.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Julien Roncaglia <fox@vbfox.net>
---
 sound/hda/codecs/cirrus/cs420x.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/cirrus/cs420x.c b/sound/hda/codecs/cirrus/cs420x.c
index 160c4e10714e..34ccbfae5fcb 100644
--- a/sound/hda/codecs/cirrus/cs420x.c
+++ b/sound/hda/codecs/cirrus/cs420x.c
@@ -584,6 +584,7 @@ static const struct hda_quirk cs4208_mac_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x106b, 0x7800, "MacPro 6,1", CS4208_MACMINI),
 	SND_PCI_QUIRK(0x106b, 0x7b00, "MacBookPro 12,1", CS4208_MBP11),
 	SND_PCI_QUIRK(0x106b, 0x7f00, "iMac 16,1", CS4208_MBP11),
+	SND_PCI_QUIRK(0x106b, 0x8000, "MacBookPro 11,5", CS4208_MBP11),
 	{} /* terminator */
 };
 

---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261227-mbp115-spdif-a4c167657768

Best regards,
--  
Julien Roncaglia <fox@vbfox.net>


