Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798591701;
	b=EhrqdbXYaKoLSijEmiy551sF7PLBgMgPOeCVZr5zwY8BDfv/iZxkZDNKdsm3YwhE3+5v
	 b+yfHko8w9IsIpLGmneTFO4jsQ5C4IemTFWubZ019IHac3OkkJ50po6GtlBOrqo/GfumY
	 cZjySYQVYs68OzPv3oxc6K1+xtJ0iPjB1P+3LeHYrXrQ2NfbPOHCHnt38ij/BxvJfcVb/
	 yrK84osaEVjurHz5ssq+woR8PabF28WX0OaGAlZ3C8umpWkga+NGpeC5MLtFn3AW6l5Io
	 y3FIZTRqbEZvN9oQUJqUOfFonMafUTYxGe/VXjpjipnq7wCYsryktGdrUgigCGSNt5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2e2z1U8yJUoS6A480V47dUaftPvSwc9nj1HGjrztujw=;
	b=Efq7NycqqwiueiU3bvocTJSbV9+gR56Bux/F8Qyo9ApxLTBcZKhE5zUWKOgaD83y+rui
	 eoEhW8vUScFWrSpL+bCs329SIfnNAxrrtY7meJVRZhjAaIuwXDiHrODa4kD7Z2Yp6VqHt
	 ZtM2/k4jXWuC6CqEYKkPKmTI80k9AIZhM/eKY+zY+QhnwQI70pcczCuF0P2FQA7bGtMLk
	 QvouAzKY5esjGnXmb0Bwszqabe/kGxtImrepZaC7IwlN7FlCQ9LG1dhICNTFbx4AURN1k
	 EMKFmZx3Og668xrvksCZ/wZZoVMu9P8VhHeqI7yl6Sxqi4EPk9evLkUQbJGnSKtx7vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3FtKM0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA2A606A68E;
	Wed, 30 Dec 2026 00:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3FtKM0L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798591701;
	b=tWc1EB1DFsynwwMsJdW4HuODbo4aJO2RI+bWyTsqjVbUM3q7qVeIIPgeFMSg+57HiJ9T
	 YC7M0oBJQrnfHI5a1HGBBiW8GegQFXtOW95ak055OJCpVOvuI9hYKAmexw/KwwssG1br3
	 yq9TdGvsG6kqVvx/MkKJyHhIdwg0CQpIJh08A03NXnek08mkYaBZ++AZt0udf5drnEdBq
	 Epk1i9pcbyBa81aYf1hLmIAUnYWUPMM5PIGOy8ICTJpRzQ045IQcOMPcH3eMJ/3QbFgJ1
	 je+y7PEYbgyQjXQeUk6RLWJNUmvn5xx892kedEHBceuJMOD5UojjRekABxUaPZrVFtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798591701;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2e2z1U8yJUoS6A480V47dUaftPvSwc9nj1HGjrztujw=;
	b=XpFtM132+GiqvDGw5oZISvfYQKECqeYvOfJ9le4G/Eh7hYjvPcFXA+ln+H1IGqfc97s/
	 vE/0aCnSP1mjqczlLlBeLL6H2YbdnrJbFWO+FfcNtnsszgX5NYcWlc/10BgNtjSqQy0O+
	 /vEISGXskzJTk71n7vSuuAeZCeKcC81b5jVV1hO31yeCkLloTJfo1Vbc+xnrUXAelX+Pc
	 HxhADwHT0+5+rLzz5zXrGQTZC6Y1XaIKC6iFwKYjoq39hFESIC0YhYFUfCxtbA/5GlxQH
	 AQIJJkN29usgxAJh7gsO50iHGZyrp/s2McJI2Xe8L6mqmdDYF39am7r2OC51dI5sZ5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 940E91F000DC;
	Wed, 30 Dec 2026 00:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591701;
	bh=2e2z1U8yJUoS6A480V47dUaftPvSwc9nj1HGjrztujw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a3FtKM0L0gZe5U3GLvqQBLgLrSOjOqLiplsimuI4dEB3QsD+pLrN+YchGPMJxi78x
	 3gnbE00bIIJAMHKqL5QjFCftfxVz7BQGnf80YJ+k0FAz4lJbwlM2H1bId8Iz2SaeG5
	 W6OxaIYJ76YbHzAEAiN016T9JaJJ1qIH6N3hK6C0OXb5xePf3tYaCDyfKK8mt3V4A/
	 BF+DivX2ORQ5kokQ0qd0AIPaxygxHifyCR5kPbMdls+ErHdvpux2C7vrEjLE7bVAjw
	 JHHFOb8zefk4IdsqiElgxbsYHeEcUHuSTAcUXhnEJ78aZMHt26d8cKJLeWzrnKgWYB
	 WL7mwqPzc5Xjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 213C358944;
	Wed, 30 Dec 2026 00:48:20 +0000 (UTC)
From: Vitaly Babiy via B4 Relay <devnull+vbabiy86.gmail.com@kernel.org>
Date: Tue, 29 Dec 2026 19:48:22 -0500
Subject: [PATCH 3/3] ALSA: usb-audio: add snap_fb_quirk for the Topping D90
 III Discrete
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
Message-Id: <20261229-d90-feedback-v1-3-5733c06a71b6@gmail.com>
References: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
In-Reply-To: <20261229-d90-feedback-v1-0-5733c06a71b6@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Dimitri Wegner <d@zerovolt.org>, 
 linux-kernel@vger.kernel.org, Vitaly Babiy <vbabiy86@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798591699; l=2076;
 i=vbabiy86@gmail.com; s=d90; h=from:subject:message-id;
 bh=MPa/RvfLOpKeTVaqJNFT5JlI7wR90Q4mMYG4/gaDTSE=;
 b=Xjg9atNVv9MVsDxuFGFwxv4YH/NiFUHVXIM2B1ENPUn/zbmSxnITSLu9NjBD/MWempzcUz+xG
 mCGhcbh6wtOCpgMtA3ABfcuYQAq1JMDLcxNxywLyH9FkSDnsf85grIb
X-Developer-Key: i=vbabiy86@gmail.com; a=ed25519;
 pk=C5vwS2dqUOSYoYcu+sm5CIMKNJCGxzm+SJ9z8Y/Ecno=
X-Endpoint-Received: by B4 Relay for vbabiy86@gmail.com/d90 with
 auth_id=2050
X-Original-From: Vitaly Babiy <vbabiy86@gmail.com>
Reply-To: vbabiy86@gmail.com
Content-Transfer-Encoding: 7bit

From: Vitaly Babiy <vbabiy86@gmail.com>

The Topping D90 III Discrete (152a:8750, firmware 0.57) has a parametric
EQ controlled with HID output reports on interface 3.  For about 12 ms
after every report, even one the DAC ignores, its explicit feedback
endpoint (0x81) returns values with a zero integer part: 0x0.d15b,
0x0.5040, 0x0.247f ... instead of 0x6.0000 (6 samples per microframe at
48 kHz).

snd_usb_handle_sync_urb() treats such a value as a format change and
re-detects the shift from the next bogus value, which lands a few
percent above nominal.  Playback then runs up to ~9% fast (56-byte
instead of 48-byte packets at 48 kHz/32-bit stereo) until a valid value
returns: one audible click per HID report, so dragging an EQ band
crackles.  A usbmon capture shows the bogus values on Linux, and a
capture of the same device driven by Windows shows them too: Windows
keeps its packet sizes steady, and macOS plays without clicks.

Enable snap_fb_quirk for the device.  With it and patch 1, a 48 kHz
test tone with 20 EQ writes and continuous band drags play without
clicks.

Signed-off-by: Vitaly Babiy <vbabiy86@gmail.com>
---
 sound/usb/quirks.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 23b79cbb9..2e7a6baae 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2211,8 +2211,13 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep)
 	 * feedback can get stuck at nominal+1 sample per frame, causing
 	 * pops every 1-2 sec until stream restart.  Snap implausible
 	 * feedback to the last accepted rate.
+	 *
+	 * Topping D90 III Discrete: for ~12 ms after each HID output
+	 * report (its PEQ control), the feedback endpoint returns values
+	 * with a zero integer part, e.g. 0x0.d15b instead of 0x6.0000.
 	 */
-	if (ep->chip->usb_id == USB_ID(0x0493, 0x4170) &&
+	if ((ep->chip->usb_id == USB_ID(0x0493, 0x4170) ||
+	     ep->chip->usb_id == USB_ID(0x152a, 0x8750)) &&
 	    ep->type == SND_USB_ENDPOINT_TYPE_SYNC)
 		ep->snap_fb_quirk = 1;
 }

-- 
2.98.0


