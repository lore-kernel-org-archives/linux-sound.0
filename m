Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797219457;
	b=jVZwxlNnbdUUB5w4Bk0UK6qQT+snykI7jav2GZeSGHcsku+xDDhKWWRVVepQvNdMjrAM
	 tAeH33tEP7WaeqkHHmYInFL1YY8FGh27RDC2dpWVLlCoFZcUUURn9v/3sPi7YTJ0ZFqeZ
	 VtldOXv+qmxlAN8+jCuxylZNSOhpiNg8ckSJV9uGksJURiPft9jhr/DlxCcPT1R8Fyzz2
	 4Jy0LbFbYhjgBSYLvWxgwD/sQQd6CLbsPXl64BV8uLykQb+Y7kDbNth0tYa0xovnDFIx+
	 oax7QcyLkiiB7sVNzTljFWYfHXKFEYlBpgkf9XRwmc6vpZKGeaxaqxY2KoURdIcC2xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	b=hqxUQwl8UiCY2NTqCQ1y3++0q0fbRtMh9XcaKMILlUV6oXXaxJf9lnCAhqGdcuDKLtRc
	 yWnDfqTgvyceQrI+GSRzRo3BXLwmdEuqbUBifmWyAjMGF28kLIYI2/LP31Rn3gFJowKss
	 VozQA66Jcbtzk4ssKnycU4tRYnO8DPWiXY77FaB95aEHOMX+XQUYI46znTFRnwhJd/s3E
	 ZbJv/s9p5yDCQg5pq5x5wdh6XkZpOZZ8dLDgeW6FE6eeQvUzvGfFjN7YOA91n44y6tJ+z
	 IwbFlNMr7vN8FEUyFtkYNxmgdgLXVSrOu7sLuWJ2eqO50kkNmZ4CSqqNz6Bp0vO4G3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b="2bg7HbG/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3B5606A32E;
	Mon, 14 Dec 2026 03:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=2bg7HbG/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797219457;
	b=q0knCoOOYclDe1zIJSNtIaLod+24SUWYe3cvESw/vXJDXXOiniS4g8d0SNiCuBlIE1Vm
	 xliKjRVGpgcMrm3fZ2HHLarPdiya8EOoJBCfLyq/TfS2Hq/zNxnLunWqeUZ7KdR2cHLiA
	 8ywOdNuu2oSNzgziprBHogW0JfQhmWX4BImqtvTrsO67rxf3Z5S+0SYeeJqVHe2Fyx/0D
	 qU0azqhu8Mf50943lzUuOL9TdbcqAcm5PHk0ByNkjYSlkf/dVxMPVvz5G01VweO/6hDJW
	 3WEGERlPESKShFDCLCdDfGCKht1eOb3bidNa6tE2YM2LTAKlWPTiKi1YvQQd5tQuDWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	b=pgMI8xYV/fPX2cq/IC3pKeGlnTZVbL9UQWy6/h5FilDrkfTrcDcVEPF1qQoYHs27ykFm
	 Xl3V7tzCDa30u+UgZbQsNLJJY4noDEhgVb7Rd08KKwH4WzRuyS7iR19ulpstbw7e/wi2M
	 c85EGHeco2+XJ3dAyP3FqJhx93F6znLYD3VaU/iNoiL6I75D3eTDQwG1sPUtTMgYpFuqE
	 csm4rutc3Hj954eBe8/RVLhK8zhRb8Iex2/CHxafq++mq2JmD9JesdXBwFdNIhrds+P+O
	 W7C7lYmli6Z0u1mb9CuZlWHCW92BFDdePOrSZ53K0cgWlR8oBfrCUHVthzVa7iDeExA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8A681F01566;
	Mon, 14 Dec 2026 03:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797219457; bh=qCNr8TbbvI8SJ1V+yOyz0j/IE8y/1OwUbsJFVqVyA1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=2bg7HbG/YBC1kiF6P9B0HwUhscL55sqEP4SCQf6wAKEXKq8N6W00Z1vrS9cDgnRzY
	 TCqDVOAXxsbQYCTUaU8dEScHHCzFWajUvizSvKj56+u6ysJzsSmwy38s/I9hfpGFDe
	 OZy/QpBi6NRofCCKuk1tsIV42XVpdVv4QTyUrOgI=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60E9F53905;
	Mon, 14 Dec 2026 03:37:36 +0000 (UTC)
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Date: Mon, 14 Dec 2026 11:37:34 +0800
Subject: [PATCH v4 4/4] ALSA: docs: document the mixer_range USB audio
 parameter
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
Message-Id: <20261214-sound-rfc-v4-4-80db4d88122d@linux.dev>
References: <20261214-sound-rfc-v4-0-80db4d88122d@linux.dev>
In-Reply-To: <20261214-sound-rfc-v4-0-80db4d88122d@linux.dev>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Chris Chiu <chris.chiu@canonical.com>, 
 zhanjun@uniontech.com, kernel@uniontech.com, 
 =?utf-8?q?=C3=89tienne_Robert?= <etiennerobert33@gmail.com>, 
 Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797219453; l=2848;
 i=cryolitia.pukngae@linux.dev; s=20260401; h=from:subject:message-id;
 bh=HfSD7Sqglv64XXRFRlSPgGHmf76/qTnA6r/xM6C+NeY=;
 b=JIla+bGG6XkG1qtfera9hZPq1TeLXW+1apz06L3xBdBo/pJdh/hbeW51Ds8u3WwtoHet6uVFX
 xECcyMHPBsICt/48mTK+Uk2cqGAYIiKQvsB785jOZaE57zyua5frxIQ
X-Developer-Key: i=cryolitia.pukngae@linux.dev; a=ed25519;
 pk=kF6wBkp7j9167keuk8Q9RvPgMRPuHlJztbLy0vbJ3K0=
X-Endpoint-Received: by B4 Relay for cryolitia.pukngae@linux.dev/20260401
 with auth_id=712

Describe the rule format, control matching and USB volume units of the
mixer_range module parameter. Provide an example and explain how the
override interacts with the built-in range and minimum-mute quirks.

Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
---
 Documentation/sound/alsa-configuration.rst | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 689eccf6a592..c6bb702a5c4d 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2296,6 +2296,38 @@ skip_validation
     The option is used to ignore the validation errors with the hexdump
     of the unit descriptor instead of a driver probe error, so that we
     can check its details.
+mixer_range
+    Override the raw mixer volume range of a USB Audio Feature Unit.
+    This can be used for devices whose reported volume range includes
+    settings that mute the output instead of attenuating it.
+
+    The option accepts a comma-separated list of entries in the format
+    ``VID:PID:IFACE:UNIT:min=VALUE``.  The vendor and product IDs are
+    four-digit hexadecimal numbers with an optional ``0x`` or ``0X`` prefix;
+    the AudioControl interface number, Feature Unit ID and value are decimal
+    numbers.  The IDs can be obtained from ``/proc/asound/card*/usbmixer``.
+    The value is in USB Audio volume units (1/256 dB), not ALSA mixer steps
+    or percentages.
+
+    For example, ``mixer_range=3302:12c5:0:16:min=-14464`` sets the
+    minimum volume of Feature Unit 16 on AudioControl interface 0 of the
+    device 3302:12c5 to -56.5 dB.  It applies to the master and/or
+    per-channel volume controls of that unit, but not to other controls.
+
+    Overrides are applied after the built-in quirks.  The last matching
+    minimum override takes precedence over earlier entries.  The requested
+    minimum must be at least the reported minimum, below both the reported
+    and effective maximums, and aligned with the mixer resolution.
+    An invalid minimum is ignored with a warning.  Malformed entries are
+    ignored with a warning when the mixer is created.
+
+    Overrides are only supported for ordinary volume controls with
+    standard dB reporting and a range read during device initialization.
+    Controls with device-specific dB mappings or minimum-mute quirks
+    are left unchanged.
+
+    This option can only be set when loading the module or with
+    ``snd_usb_audio.mixer_range=...`` on the kernel command line.
 quirk_flags
     The option provides a refined and flexible control for applying quirk
     flags.  It allows to specify the quirk flags for each device, and can

-- 
2.56.1


