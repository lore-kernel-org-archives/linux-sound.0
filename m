Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.252.153.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069898;
	b=2HoOjGZvfmH6h5auun2Bcaape9Q52AAGXma0pB6bDbCQvR2LceeYONyqXu9cBHGmn9Xq
	 Ti6sCPTaZz+ctlFE6l8y3U0DBMFgJjWO0zsl7fmWXvZqwQ2TvL19jjBTGZ8Xwrq9uujmG
	 GdP15WLqTTfmXE9xn1seq5l+C0pwCiQ4G9aDLODVSMf3rWd9m9O4MBJ29b0rv0Kkpqzft
	 EsRUntcec2mBvy8ykHGRwy5QFr4YO3z/AtGEoh55XUPk5oieYacZjG5fSeCAdqpYqQWn2
	 bRJVqjkyLhb0k+6z6yUx3+mzfdURzdK63YF41AY996abG2PLC6ZIceWftbBqGJH0NoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069898;
	h=DMARC-Filter:DKIM-Signature:Received:X-Riseup-User-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a9XlwGSMeZTL69umJKHa9gLeCmzRo2U4n+qY0iKK43I=;
	b=Apz2rulNV+qR3azj/r2HpgDxUHaMCYecvhPZkGNPSlP531RMLcABGBodEF8LFgUQU98J
	 ts2J9GrL2ZsXHoWCq1Qwz57waYOmj+94XuhngQIbiUTpRhHTDL3TUoIUIdCxa9x1Hmxto
	 qxRm7SUL/FLhF2w77YQefJveXD/hOpoBCYo4jFLa7xCM8gyvWNZAPznYJyKtV5F8VFbjV
	 c4jkQH3PXcREMwM8AtErjso9Tu0QLjI79YaKXPgPk1FNnYnVqvfjAsNJrY5QaV3GUMt7w
	 +oGxNZqhR5aBLo3UTZ+axJHZb4y9jhdwuarKRQsBCepXN6LtfbvHluhBr/eJZ+scfVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riseup.net;
	spf=pass smtp.mailfrom=riseup.net;
	dkim=pass header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=Rg1lBO8z;
	arc=none smtp.remote-ip=198.252.153.6
Received: from mx0.riseup.net (mx0.riseup.net [198.252.153.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31188606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 20:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31188606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riseup.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riseup.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=riseup.net header.i=@riseup.net header.a=rsa-sha256 header.s=squak header.b=Rg1lBO8z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=riseup.net; s=squak;
	t=1796069897; bh=a9XlwGSMeZTL69umJKHa9gLeCmzRo2U4n+qY0iKK43I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Rg1lBO8zPtQqOE4Z1h/mBobyZ8gnq7fh+OUIKzHPs2Yc1tIO39hslRg4OzLgICL2N
	 /ujhVVRKHqkQFormHmdegD1wMZuHCtkhEW/kkG3XRfYXIBfs2uyz29EB0Z7GjMYEDa
	 7XC4PMRxKunsiW63fPnwu0h46YLlFSDjnVnQiseo=
Received: from fews03-sea.riseup.net (fews03-sea-pn.riseup.net [10.0.1.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx0.riseup.net (Postfix) with ESMTPS id 4jdb1j3cnYz9sjb;
	Mon, 30 Nov 2026 20:18:17 +0000 (UTC)
X-Riseup-User-ID: 3CEF49BC8B75A457911C3FD26ECF0C44B22FE7C50CC1EB48232AEA2C6EEC34A4
Received: from [127.0.0.1] (localhost [127.0.0.1])
	 by fews03-sea.riseup.net (Postfix) with ESMTPSA id 4jdb1g4DFsz1xrk;
	Mon, 30 Nov 2026 20:18:15 +0000 (UTC)
From: Rafael Diniz <rafael@riseup.net>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rafael Diniz <rafael@riseup.net>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org
Subject: [PATCH v4 2/2] ASoC: wm8731: use one sample width for both directions
Date: Mon, 30 Nov 2026 20:17:09 +0000
Message-ID: <20261130201710.3737693-3-rafael@riseup.net>
In-Reply-To: <20261130201710.3737693-1-rafael@riseup.net>
References: <20261130201710.3737693-1-rafael@riseup.net>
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

Playback and capture share one interface format register (IFACE), whose
IWL field sets the word length for both directions, as SRATE sets one
sample rate for both.  symmetric_rate already makes a second stream use
the rate of the running one, but a second stream at a different width
rewrites IWL under the running stream, which then carries samples of the
wrong length.

Set symmetric_sample_bits, so the second stream gets the width of the
running one.  Its hw_params then writes back the values already there;
rewriting SRATE and IFACE with their values under an active interface
stayed healthy in 12 of 12 trials on the hardware below.

Tested on a Raspberry Pi 4 with the AudioInjector stereo card, 6.18.60
(Raspberry Pi kernel, where the driver is the same as here): with a
32-bit capture stream running, a 16-bit playback stream is refused as a
format not available, and the register trace shows no write to IFACE.
Built with W=1 on mainline.

This patch and its changelog were written with Claude Code (Claude Opus
5.5) following the review of v2.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Rafael Diniz <rafael@riseup.net>
---
 sound/soc/codecs/wm8731.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/wm8731.c b/sound/soc/codecs/wm8731.c
index 97fa4fa29..b19f7b106 100644
--- a/sound/soc/codecs/wm8731.c
+++ b/sound/soc/codecs/wm8731.c
@@ -645,6 +645,7 @@ static struct snd_soc_dai_driver wm8731_dai = {
 		.formats = WM8731_FORMATS,},
 	.ops = &wm8731_dai_ops,
 	.symmetric_rate = 1,
+	.symmetric_sample_bits = 1,
 };
 
 static const struct snd_soc_component_driver soc_component_dev_wm8731 = {
-- 
2.47.3

