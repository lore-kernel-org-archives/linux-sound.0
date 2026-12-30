Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798591700;
	b=Yx7ciOEVDZoS1TYDGYpqXE1KVquE84y0IeHiCExOmURZl+l+gk7jb3nBqLTDeVf6hW6n
	 xZCh0/av3g8i04WRWfA5DNP7wL+4Zh7fq1sIevihheopqzymTrGIHXA9RrZ8PaRf0fB+M
	 q/D3OcWBpWshcmSLHPXzg8Ef+5SD06T81r4Y9w9Z/H6aGbSJaNCkxzSTNqKC4xzNtGprM
	 /KhQh1h92fyzVrglgwDwHixlwd/kYDSGkZkfzz9r6IGmK/Ih4kbzzEvm2c7oQ6hanmpII
	 TMx6IWgiRoHLg/2CHKF8Sm4QslSVDrWbRuWVjUPu1+RhJwUmJe3+TUXOpF/DMbDjsvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591700;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YDY995LFQrt8RoNP3gChbvN0NvH9ybJxBZ8hVzZ5WlI=;
	b=NCBkRwED7GKbQAj+Osrzwmv4kPm9qWIbogggP9FU64MGRw35HX3diU2i36s78Bh73VhN
	 SCdc87iL7UZsgfsE062QpvjOFEwJ+8eJUxpN4LfoV4TGqSmFWUGzR9XmUPS1RrT7bSflQ
	 vL4qULPgdIxH+pgCnY0yWGA/iHmXNev23ul0Ek/GTc+qTkl65RxiXE/DfVuioW4BEF6b9
	 yaCVcTsDcaCAmolf5Xp2VifheVqk9ePahgQ0oc2XX+nRaPL0UMsLblKasNa9FglYSS3zC
	 +NXwX5+6Y3NHIGxxXEQ1evgW+QlRFA21ZAnMz3j0pTfRpabdulFpSj3+PVUldS1NuIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grO21PeS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C82606A335;
	Wed, 30 Dec 2026 00:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grO21PeS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798591700;
	b=M+wTABsWpVe8bPBKUeBqV6vzsj6mioTPbL4PoXPB9s649qm8yYcqA6oXEU/2DsJAxcfE
	 NrI47t7ArIoxeqQGhTEaUR0ANod085AIzsvp7xFP/Yky/Ak6fH0Iei4QHtz7kHhCQa3xz
	 l5Oiub4O5A6hDN2W4qssB2KOURIBEwZ2uFH5zeyz2HrDCUIiwAc66irDLyFEEx/8ghz1z
	 Gj9PmJL6pWowwDM3AwR+rJ+OykQzLJS0EWFPzsMldWsomyECD+NePJoeIIR5NTO8ErjZN
	 FNo+yOmyh8qI62CxZCJ1qh3RwqZt8TRTRIf3dqNfYN+7x75ZiO1boKnkzHTw1YfkWwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798591700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YDY995LFQrt8RoNP3gChbvN0NvH9ybJxBZ8hVzZ5WlI=;
	b=Q/edAExPlX7WqbDrqOySqMTmdVeb2HVfXq7yOOas9BOxugzJCWnR8uYDiw8IKQz53bRs
	 RWSunZsYd6fMBAQ9qSFVgiRu/kfqjh4AXmfjEk1iPRUTzE6U8+QlCK6D3jCPM9WJco4UC
	 6ELkOr1eIEXlbHzfy1g4RWkYA0P1WFZCaCyLLM1lRL8a53jQ07eGYr5s2nvHuoOP7BNY0
	 XiXVC5u3neKGvZc3dJ8oqfN8Hg7SwrzCY7exwoeuUnnW/c7QVb9b5Owae8WYuUp0LWXpB
	 X4vh1uctCZBXFeqfQGO8uqY6J1xDk8Zx4aGYTysX6Ms91ggFqoPuLAq6hA8PAy7Gicw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BD5E1F000DA;
	Wed, 30 Dec 2026 00:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591700;
	bh=YDY995LFQrt8RoNP3gChbvN0NvH9ybJxBZ8hVzZ5WlI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=grO21PeSJ6CHLNKoX2UYy2fBvoZjuPwQVFVDnnlbbvfbrt7m1qqVw69++1Y82nvLw
	 YPehNgblA3EqSYrGTxjdz+1Az9ItfpDpeZjaqvC1UBVCHRHmlVYCjprqnQ0NQMcmLm
	 4tWJgxirS9TMA5bSlZuVa0SNhx5UFSvv6Pb51oUWr7ABN0O/c2tuSCoCqGcxaQWKUI
	 iyQeCL6wj+luA8oiaoiDvwyEe/Ar2XvInus33zMIfswR4hh2drCtdS6YiavJxZOeD6
	 ZpuiyagypbBDWxj/lhjEiUo7GAQ5t93yHOtfwdVq08zr4VuvqfYODx8sjunlSKrWVk
	 qPoxlzmV7+roQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DEF358918;
	Wed, 30 Dec 2026 00:48:19 +0000 (UTC)
From: Vitaly Babiy via B4 Relay <devnull+vbabiy86.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 19:48:20 -0500
Subject: [PATCH 1/3] ALSA: usb-audio: snap implausible feedback to the last
 accepted rate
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
Message-Id: <20261229-d90-feedback-v1-1-5733c06a71b6@gmail.com>
References: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
In-Reply-To: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Dimitri Wegner <d@zerovolt.org>, 
 linux-kernel@vger.kernel.org, Vitaly Babiy <vbabiy86@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798591699; l=2280;
 i=vbabiy86@gmail.com; s=d90; h=from:subject:message-id;
 bh=9zrxSfVA0nvuj9aOIwwAMGSipjhH8wL06U0e0sVppc4=;
 b=rl38SFA5gTUPkMiZl4apdtN2RZ8zsYrh+aVRT8yHgNo64pbOSUm7CNrzODA/2LNmXiuomzJ/8
 2P0sjk1WXwhCtG0BRj175mK95J0vHWk+gg9C38u4Uw/azbFyPvlMDA9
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

Use ep->freqm instead: the last feedback value that was accepted.  It is
initialised to the nominal rate when the endpoint is set up, so a device
that sends bogus feedback before any valid value still gets nominal.

Fixes: 0572664718e2 ("ALSA: usb-audio: Add feedback snap quirk for Mayflower ARC AMP")
Signed-off-by: Vitaly Babiy <vbabiy86@gmail.com>
---
 sound/usb/endpoint.c | 5 +++--
 sound/usb/quirks.c   | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 02f0049ca..1f6b2cddd 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -1918,13 +1918,14 @@ static void snd_usb_handle_sync_urb(struct snd_usb_endpoint *ep,
 		 * Feedback deviates from nominal far beyond what real
 		 * clock differences can explain.  This firmware can get
 		 * stuck at nominal+1 sample per frame, causing audible
-		 * pops.  Trust the nominal rate instead.
+		 * pops.  Keep the last accepted rate (nominal until one
+		 * is accepted) instead.
 		 */
 		dev_warn_ratelimited(&ep->chip->dev->dev,
 				     "EP 0x%x: ignoring implausible feedback 0x%x.%04x (nominal 0x%x.%04x)\n",
 				     ep->ep_num, f >> 16, f & 0xffff,
 				     ep->freqn >> 16, ep->freqn & 0xffff);
-		f = ep->freqn;
+		f = ep->freqm;
 	}
 
 	if (likely(f >= ep->freqn - ep->freqn / 8 && f <= ep->freqmax)) {
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 0b325ea56..23b79cbb9 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2210,7 +2210,7 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep)
 	 * Mayflower ARC AMP DAC (MAG Technology USB front-end): the
 	 * feedback can get stuck at nominal+1 sample per frame, causing
 	 * pops every 1-2 sec until stream restart.  Snap implausible
-	 * feedback to nominal.
+	 * feedback to the last accepted rate.
 	 */
 	if (ep->chip->usb_id == USB_ID(0x0493, 0x4170) &&
 	    ep->type == SND_USB_ENDPOINT_TYPE_SYNC)

-- 
2.98.0


