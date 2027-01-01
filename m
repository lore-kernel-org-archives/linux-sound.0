Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798829034;
	b=Num0QdOpshwDylALvcnIEkjNcagJF7rfSsU/Yd2ukP9UVtk5RraIUUQKiy2ICD14SwVN
	 /JtjoU0o1Sn8aR5IL3rwMchunwFb4/00Oav6NhHmFmJ2JrJ5Ebbgvo0wbqLfWbQLqAzFa
	 41R0LO9V2w8T7fl+C8kAbfa7/iNtMZCy9r++jfRHsm8Rg7zrpcwQgUyuvxM/iVwtHy/XL
	 eggrUzEJo1RDO4wWZFg05EWapoOHZaJco5oQhfooOXybTCNaup0HyunlPXBsX+P7OtJ95
	 THpnAUSJz4mUhiRCOaf6wOj7iTcYStm7IREX1luehGCJ8/JK6Yol+9rcBCtl6zkUnYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829034;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V50usCTqbivQWTsd3KxEZMIxK1qJx25FBMKYBLU29Jo=;
	b=CnA2Vf40wjrz4L7PojF1siqCDqOL7cMl/Kkvzl7l3/AqL/nMyCiqR9GLYXjz2yFxeIRB
	 wkVFPzj4ICql0duc2ly1X21TwyQprVDoKw+OQ/QTGvtQsgmcvgAGvcgXc1a0G0oXZlGce
	 cQxeW5FVrcxolQbKN3IocA1g0bo6an8J9JgepDX9FtlD1OHmSMghcV1A+3+XK33eVB0e1
	 zN0WIsMYVew/g6ff1hDbAD/Tk0ps/a4JEx6hLdIdmPUuGzqaRUTNw2eCmg9YZokUcSJR7
	 OgmsbSjmrVZPmGwzqfF6K4VIq2a/EHdOmcW0k/PZvIBUgudefyk+6GEjn1R+57UY/bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ9JwQhQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B928F606A6A0;
	Fri,  1 Jan 2027 18:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZ9JwQhQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798829034;
	b=Jbg7Bl63Houyr4KXooqhfm1+9vSI0toKNWEpdlNnj4f7HnzmTK+Q9MlN989bxz1g3HZ+
	 pbsVC3Y6AHRH84TNcVJpXY5QMx+4LrgkoogF2OoqxcY97lpGm/vZ2XSKiYvPNESFJgEPn
	 aseHIEpXtfedmDKFGDZuuie245wwDpiNV/GjL+nbuvv6OjMzgri86u5E2YCPnY9n8mzVB
	 HHP+y7AsiYX9nttilsOVT51KKT5t/+Af5t+JUtzjlC+pNwl/V9TGLCwH0I2fx1tnWQr5L
	 PuUcJH3JLyuUJpSuJCEjMBjYYF0vaZ2ltDwmy/QlKg698S32VvN3exqkfxRNWnoeiYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798829034;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V50usCTqbivQWTsd3KxEZMIxK1qJx25FBMKYBLU29Jo=;
	b=cCLstTL1ZDrC1GH9oX5LXgB25jGyIc6L51H5WGZV5Rqaa83PbBh/lnvCSvv+sMnqq+bh
	 iLdBX5NOw7iGknSaaTdrJwkm2upMibMjqGo0CmCSg3IbBvdJwPBYY6wVsCp8vks498hM8
	 vWT8TSZiM7K5XBUKK4fm1QHAfF3jEf5VQ73eBzlonXd0f1kLosUTvxvQOVV/1v95bP+i3
	 M6uXRO96vWab906FFnJD+xp2A5C1dpdtsqhAofxv9jkYqlj9mh6191bhxxX0ai60HBWNa
	 UEbK7FRjYFbb+mIsO/AIQ8WFXx/PuRbA1cQXctTrtfhRLWq+XFeMRWNEh2Ry8+HI12g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C8E61F000D1;
	Fri,  1 Jan 2027 18:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829034;
	bh=V50usCTqbivQWTsd3KxEZMIxK1qJx25FBMKYBLU29Jo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FZ9JwQhQ3vD+V4nXUkDfb8o/i9ZtA3EC9oRA9veauR1SqO5ySRu049ols41bNU0I5
	 qEgOP5/DsEy9OrV4v3jwmFj1ujdv68nWuNDCPGWTKyFo2YPhgHoidSzH3fFRDzF+1C
	 97kR8obp6PkzFI9soScJK3eMYuSEqGznR46e1ttyOWw//bXkzKLn0sQgZ+Xsg+2XKl
	 NEFv3ZPk9vKGvnhM4PDcT8QWQZgak+lrzO0ClWIiTIB887YQHa9oxjzTcZ4zqjleKC
	 GfZ/A9fZgXcLBYxownTccB640FsWO26NFOczQHwnUEu3IpN8cS2nZG62C/dbIMJWuf
	 LoIjgDKsAlcVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AC58B55185;
	Fri,  1 Jan 2027 18:43:53 +0000 (UTC)
From: Vitaly Babiy via B4 Relay <devnull+vbabiy86.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:43:53 -0500
Subject: [PATCH v2 3/3] ALSA: usb-audio: add snap_fb_quirk for the Topping
 D90 III Discrete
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
Message-Id: <20270101-d90-feedback-v2-3-72a424a36c8a@gmail.com>
References: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
In-Reply-To: <20270101-d90-feedback-v2-0-72a424a36c8a@gmail.com>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Dimitri Wegner <d@zerovolt.org>, 
 linux-kernel@vger.kernel.org, Vitaly Babiy <vbabiy86@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798829032; l=2101;
 i=vbabiy86@gmail.com; s=d90; h=from:subject:message-id;
 bh=OTJD5WbygAcA09PoIuLaB0Se1+8iySzr3gIncc+tN94=;
 b=2QyrNqBox56ZElVCWC7W+xt6FeZSZzeYjgt9q9di8x3eSOy3c6DrMCEJ6OlKro8Tl9IjuqRxn
 ON8twahee5fBkbjkeSr6BiR/eRZUjrXzKrB1SJqe6cGv+8qfJEZKAmU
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

Enable snap_fb_quirk for the device.  With it and the two previous
patches, a 48 kHz test tone with 20 EQ writes and continuous band drags
play without clicks.

Signed-off-by: Vitaly Babiy <vbabiy86@gmail.com>
---
 sound/usb/quirks.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 580db7c9f..b7f02940d 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2211,8 +2211,13 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep)
 	 * feedback can get stuck at nominal+1 sample per frame, causing
 	 * pops every 1-2 sec until stream restart.  Ignore implausible
 	 * feedback and keep the last accepted rate.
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


