Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881593;
	b=sVMME22Dx3CjU24kFmCZxBkQVa9mnZhDUbC/D1eljfxVnFpHDbe9NsLNK3YcVoRACHYm
	 ZXNKO5jQznN7QeKIF23yE2liE7G1AAKK9YQnCr9qUDnnA/Wuhgh84kVv82iiXAbyHII6G
	 48pPYNS/BruAPsJys+0GGm9XaR3BiWaaCuaS6uGR7TysmqQdLZGxGzMo8Hlz2rQan/Lby
	 WmLTaOexQoMT1xGNzcodOQo/FvGwCFoedjsOXmJ5Sab/N3NClD7BUyMRY4GGzQk/ARzAz
	 k+XBru+j9BczAcj22POFAxP7ZX5PSh664YCJK/UT7vQX4RmsxEo5fscTaxR+WUX5aJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EqDwFrabk/spO2mZHwjhC9iAeMHpyMq2ouItcW4HhLQ=;
	b=pu6NxMKVpRQQafl/egRtBjRd8RJ0OXGG1V3n0G1+JL7/xUzeY7CyAsIzXK4rnXGWEt1g
	 DZnCXNGT4SKLfQgJr2gxJGd3kHUB3+qd20a224UG19g4VawbdXJS8mHBQV4p1++a6jJEX
	 7R71xqNaIThrHt5s2iRFXYEk70ysQ80eWBbG1i/P5EOSibTBsTR+93SWMeG2JKnUORIb1
	 uIhRRgF2AqluDSnm+lSXrMliOLEfQLsACZ+LK0KbABrS+QQuSnMrVcrriBaVT3N+TIW2P
	 GD5snbW1ZuNaD4BMFAFfkCFiHFrg+jqrSj6U/7r6BL8EDW6ZTuP9J0PaySXqRDFtOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVWx8gnA;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D57606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 05:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVWx8gnA
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98301b325c4so544493241.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 21:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881592; x=1797486392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EqDwFrabk/spO2mZHwjhC9iAeMHpyMq2ouItcW4HhLQ=;
        b=sVWx8gnATDLtZPrTQcFifwNgIc4yf2CciI6hjzsKZheOqGr1OIgluLPkloke5PphyW
         7GJNbUuSqcZ0fUqRf4V9OSL9dNIhi+iQTiOL2jI6oa0dO7Zma9mfTt+NOTcoBvFQBLWF
         GxC5OHt0Rk8WO8u/6E1ryW0Ai1lQODQp9gu6c2iXnoA1IMrBsi+/Ksm1CtjKwKVSN3uf
         J9U947XwwMecZ5WHJQOrQlYkhEi6oaUUIjtzCFWEij5qrjO6AA/isTqH98gu5XJjxo0/
         zq1X6xnD/WPsjeKjTNQ39P6SPnzITy+IuXovnSxeWTeIzPp5sY47Qb5fJGdpVdTMReIu
         sylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881592; x=1797486392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EqDwFrabk/spO2mZHwjhC9iAeMHpyMq2ouItcW4HhLQ=;
        b=twfXWGfgyjc9BLWT2QoPB6yauHr5f1/tcUKi1pnfXnOvB5VWHWhFTatENNtPcJwRyW
         p3zthOxMkX8KdQcFQfGhK7Mn0vMQniYqfN/WdIqZFZ7kVIqWuxbZNKCIAZgRJTOMu0m4
         phQeZCIkfmYhfcv/hMp8MMKBq3hrZR9gAGISclcneIEntY9S0r8H4CARJ4oSWv/j1o5r
         /C6rgIK/iJnBleSyzKmfeek0L2AJNSpJr9YIU8g2mQ71wC+8+ZLGZDTpERSP0ARcGXgC
         STuNj09AIJXRX71ZjvFicwp1DsmmpnxAxM5V2KufdSyS2IbAHantxmUQS3YX6bCtQSC3
         PPVg==
X-Gm-Message-State: AB4q+uE9be+T2zJauSDDMTrmE+822eewU6GBgAKPz5Kilwz22MRwoTx8
	sS+6HogwIDuVHi2KwSOX4oK2axgNUtcBlOzSPnfn9TxODQgwR7I48IJj
X-Gm-Gg: AZFdTZfB37JvtlhQcnk7I8bqImvrCY5H4qKJibvDCqHcOymijMsWHEJFMh9snT9F5Fj
	SGhHXuWsBGeywy3Y3ZEOyizu03GhAxQya7Ltsj1RRmGZ5II15YgO+vtUVRUWbfuenwKRPcKA0aB
	drhN4tDfI9e9WpwG+Mbh4rgUSTZnv7FzDf34NPimcJ/7fclh572GUe3S4aIS4NaZe/OIkwRDLjd
	5hav8a+z2Jv01y0ej/9LUJg2fGcpaVdvotM4gbn4K9/n4xDTpeUpEPRYbg78X+sEBELwchMN8oN
	EoZsk4Ql52uxabjqe23N5O/XkjCL5S8sm2+63nPQ2nWdumGqtkLSubHWr7L6YKIeHgjFYoWT+t1
	YFTbWpExZhmknL8mwaGobwCxElLH3sJk1Cm6DTXbsWNJgsjPL5pqlUk1lge1yy1ePBWxQMalVdL
	z0Q0f+EYr9Ays4+Vz2z3nkBeOvchMvsuNGKppsgSDuiHG4/m/3YqFo9bfND0LD8zm2Q5X7DjnV4
	U2KgxyBP4PHjtQerCKkpamP22+59YiDn1L2AZoolCsXMzFjzqKu0DX06L2JHdcCRtVbtg/ZkOtw
	+o87Dpf8295o16QoWn8bZk1/amap5g1D4HkRrIErC+h/4ni4A1XgL4By2mzoyIwvTmZcPB9A+kR
	4MNpak/eGgfmHdWY=
X-Received: by 2002:a05:6102:548d:b0:7cc:25bc:3b20 with SMTP id ada2fe7eead31-7db48ec8174mr2526201137.7.1796881592066;
        Wed, 09 Dec 2026 21:46:32 -0800 (PST)
Received: from fedora.home (bras-base-toroon476hw-grc-22-70-29-27-100.dsl.bell.ca. [70.29.27.100])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4847de7esm1951239137.4.2026.12.09.21.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:46:31 -0800 (PST)
From: Seyediman Seyedarab <imandevel@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Seyediman Seyedarab <imandevel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer Kiyo X
Date: Thu, 10 Dec 2026 00:46:28 -0500
Message-ID: <20261210054628.23447-1-imandevel@gmail.com>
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

The microphone of the Razer Kiyo X webcam (1532:0e06) is a UAC1 device.
Its capture endpoint (0x86) advertises the Sampling Frequency control,
but the firmware stalls every GET_CUR request on it, so each probe logs:

  usb 1-3.3: 3:1: cannot get freq at ep 0x86
  usb 1-3.3: 3:2: cannot get freq at ep 0x86
  usb 1-3.3: 3:3: cannot get freq at ep 0x86

usbmon shows that the request is well formed (bmRequestType 0xa2,
GET_CUR, wValue 0x0100, wIndex 0x0086) and is sent after the alternate
setting is selected and a SET_CUR has succeeded. The device answers
with a STALL (-EPIPE) at every one of its eight fixed rates, both at
probe time and when the PCM is opened. SET_CUR itself is accepted:
capturing at 8000, 16000 and 48000 Hz returns the expected number of
frames, so the requested rate is in effect and only the readback is
unsupported.

Add the device to the quirk table with QUIRK_FLAG_GET_SAMPLE_RATE so
the readback is skipped.

Cc: stable@vger.kernel.org
Signed-off-by: Seyediman Seyedarab <imandevel@gmail.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index ab149b22778f..a0976c6c8fe9 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2739,6 +2739,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   0), /* Doesn't have the vendor quirk which would otherwise apply */
 	DEVICE_FLG(0x1532, 0x055e, /* Razer Nommo V2 X */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+	DEVICE_FLG(0x1532, 0x0e06, /* Razer Kiyo X */
+		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x154e, 0x1002, /* Denon DCD-1500RE */
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 	DEVICE_FLG(0x154e, 0x1003, /* Denon DA-300USB */
-- 
2.56.1

