Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138613;
	b=SK10or7cauWuLyHFr13U0eDIgIZ+wpfv3LuBuLhpc4S5SEc50D/94A5/b+QQhAM1agdU
	 gUhLw26CfMyRrth6GUsBL6GUlDF5m79B2OVnpp64mw8z7gJj1xJbjiPnIbvE6Vyb3w9nx
	 jS6u4WIS1GP9POFaTX6biooSLSdfTF3gqNX87+OQwUYL9vC6QdNj9+T7BPApO1lJxZPuu
	 ufopvu9BPOYL+bQMopLMnT00fNJ2NqCodsQQXNWmLETOmAb4yUMbjjJSagTLrYZ7mvNBn
	 35H4kBwDUy+tkp+TwdWtd0Me9gfndg0JrH+05ZPYeaJ2TsX2I61oGvjSaEcsJEqYoQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138613;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=psecM37ZUEydRGW2qT3oerqVTN6J3stiGEqtwMjCtno=;
	b=kaAEoDrgcRY0Zi6+dG+IrrN0z8tHVVN/bJP8RlW5Q2e3J0XLi/epF3h5JGiNPT48qiJT
	 D2P0mtY+00Rn7mmv8q/1A6MMnQKwSIJU9GtQrGdq0kOAXr9lepgWg3+5Ti0IWgwpwvbkO
	 dnBbXRavFYignGfMWmda5Aiye0xzJ3vhkDqXMyY7RQrztbraVVETMki2FI7nIegvpy9iH
	 6AV9/3yfSWnD59kS1pDWq5r4b5YJB21uIVr1jAAdF6sCzjUUo6wwIuTwZJgcr6egOYYra
	 3+GlF2JoGnUHcw+MiUgpLVvl0BWLZcHjjovqXb00bAkcPKtCXw68kbmz4XShFynU7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=LE1aJw7h;
	arc=none smtp.remote-ip=185.70.43.98
Received: from mail-4398.protonmail.ch (mail-4398.protonmail.ch [185.70.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8998A606A31A
	for <linux-sound@vger.kernel.org>; Thu, 24 Dec 2026 18:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8998A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=LE1aJw7h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798138609; x=1798397809;
	bh=psecM37ZUEydRGW2qT3oerqVTN6J3stiGEqtwMjCtno=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=LE1aJw7huqvKreOTzYYcaCprIl/eiD48v2QpUcl/svl6SiN5O2y0CN8eFQnLHfuTA
	 n9rFJC+Bw21cFd58N0a2adetLK75WoISgjYZJi6X00sK8A2ALAXyEBhTwB+c/EaeNX
	 ioBRrZpGndsDLcdzt0Rke6IHWNJOWttisWYY6NDzrUEKLBE2UKMgJ/2ydMdLMQ9muq
	 XcuR0mfHfwqQwJa5qEvwkyx79zGMItIzFgSgdpfevaly19fgg2TltCUpFNq5Zw66fe
	 Rz1HOHxFwMx/n0DHvE1gUUs7IE2aUjlqGg8kfKuORY7GIh2WMEWwgdrswQzpCiCsDD
	 CIfH50YQGlBFw==
Date: Thu, 24 Dec 2026 18:56:43 +0000
To: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, Parsa Jafari <hi@parsaj.dev>
Subject: [PATCH] ASoC: codecs: wcd939x: Use gpiod_set_value_cansleep() for the reset GPIO
Message-ID: <20261224185637.4131275-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: cb79dbd9cc9c2deb78db31081310d1172f7838a7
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

wcd939x_reset() sets the reset line with gpiod_set_value(), which is
meant for atomic context and warns if the GPIO controller can sleep.  On
a Xiaomi Pad 7 Pro (SM8635) the line is on the LPASS LPI pin controller,
and every boot logs the warning twice:

  WARNING: drivers/gpio/gpiolib.c:4089 at gpiod_set_value+0x44/0x70
  Workqueue: events_unbound deferred_probe_work_func
  Call trace:
   gpiod_set_value+0x44/0x70 (P)
   wcd939x_probe+0x30c/0x4c0
   platform_probe+0x80/0xb0

That controller is marked as sleeping since
commit ebc18e9854e5 ("pinctrl: qcom: lpass-lpi: mark the GPIO controller
as sleeping").  wcd937x had the same problem, which was fixed by
commit 4a2de344d2a1 ("ASoC: codecs: wcd937x: Use
gpiod_set_value_cansleep() for the reset GPIO").

wcd939x_reset() runs in probe and calls usleep_range() after each write,
so it can sleep anyway.  Use gpiod_set_value_cansleep() here as well.

The tablet's device tree is not upstream.  The boards in the tree have
this line on the TLMM, which does not sleep, so they don't show the
warning.

The warning turned up in the boot log while bringing up the tablet.
Claude, an AI assistant, traced it and wrote this change.  Tested on the
tablet with v7.4-rc3 and its board support: the warnings are gone, and
the codec's two SoundWire devices and the sound card come up as before.
On this tree it is compile-tested only.

Fixes: 10f514bd172a ("ASoC: codecs: Add WCD939x Codec driver")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---

Notes:
    wcd938x has the same code in its reset function.  I have no hardware
    with it, so I left it alone.

 sound/soc/codecs/wcd939x.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/wcd939x.c b/sound/soc/codecs/wcd939x.c
index fd29c8119a76..5ca53e871af5 100644
--- a/sound/soc/codecs/wcd939x.c
+++ b/sound/soc/codecs/wcd939x.c
@@ -3229,10 +3229,10 @@ static int wcd939x_populate_dt_data(struct wcd939x_=
priv *wcd939x, struct device
=20
 static int wcd939x_reset(struct wcd939x_priv *wcd939x)
 {
-=09gpiod_set_value(wcd939x->reset_gpio, 1);
+=09gpiod_set_value_cansleep(wcd939x->reset_gpio, 1);
 =09/* 20us sleep required after pulling the reset gpio to LOW */
 =09usleep_range(20, 30);
-=09gpiod_set_value(wcd939x->reset_gpio, 0);
+=09gpiod_set_value_cansleep(wcd939x->reset_gpio, 0);
 =09/* 20us sleep required after pulling the reset gpio to HIGH */
 =09usleep_range(20, 30);
=20

base-commit: 7a0582e0c1e80eb678743e3559af3a1bd5808bbc
--=20
2.98.0


