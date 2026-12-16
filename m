Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429352;
	b=RxD/uoWulwIKk2AJR/Gtq11TyUDmL0heF+ltzdaadQTBI9lTSvl5OXSoqVpfwcBehZfQ
	 3U3m/Nlgz1GjIi8RYP8a7RpDJUqLunG2X8ucAa5t/PyqFAKpQkP3gUySzM5kPjA4C4XbR
	 MgvtRICQgfQ6IGQInjiBJf5Rr5XrtqBk1XvA++srQYMav4Lycnl/wCPexOu5aTk8193ww
	 k8QdjUGfrS0p8BgOnVGlPpCZnfbnbyMICwg7HPKzESxNW0GuMHGgcA2wpghVOMuFN4JRD
	 Q2M3beBTekbXyikFGqPNOHaddHBSjiMimw6mi+x4Zvsxnxa4jHhRWi/C7qkIO252w1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429352;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HBB23eR67Dy7pLebgIEKQO2i3ibNRnwMJEdVq4uPKmI=;
	b=K559ZhKcR0uNRDc50QCh3LypE6zO4S05W0vfzQgYb2yyR/KfHJaLYC4M03volztxD1DU
	 bWb5MpQ65hImJVaPmAGgdFL+p0a19yAC0fpCkNxdqOYDZO35jHV4AAalEzttNeqadoN3j
	 GliUdgSQyYdi2911/QUDDe8OUkZJugZc/E8Pt+OX0r93pgEP3oudc0qA1rrNtazYlfTf1
	 KFwkgHWwuSc//gVG0wh4AE4fTV2Izzc4+Q1fs7igBE0BHkhiOoCeOMFturgP4bCp5ki2k
	 EDSAjxJb9tLoz/6XcHNy6P2gW7HpJ9SxIlLggsIdPYSfo4RXe+NAmvqoRPH7XB7PkLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=aLL3AYk7;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE654606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE654606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=aLL3AYk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429349; x=1797688549;
	bh=HBB23eR67Dy7pLebgIEKQO2i3ibNRnwMJEdVq4uPKmI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=aLL3AYk7iEO7s+yAbZW1hIH+/fDTm4Bwyc+BzCL1xs2etiyiQegsUAJgmXH0unjyB
	 4i7993y0bATNH0BJ0C6edwQFw6aHDAyfru7I/EP7UgMoPibEvFROsbmpRXbwjiIy8i
	 VKEM6TO2NW6omXUVcj4rjl3Rf8M3Tm4+khWzbLrCRy+EyIWZoAS7y3fRD0KDZzWtVx
	 voJTJwJnxANHVTEygJp2SeoZJaQJi2B/Y99q4baY13PWzY9JeqM4b/rUqS0HUhpgiy
	 w9PboAdfaXU6hE3n+58fDpYKVmpfJSQNzyGKGkK3/mMiS169Ut/AWBRWFDaD251uPF
	 uIupH+86Jj9nA==
Date: Wed, 16 Dec 2026 13:55:45 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>, Matthias Kaehlcke <mka@chromium.org>, Jeffy Chen <jeffy.chen@rock-chips.com>
Subject: [PATCH] ASoC: rockchip: gru: Release CPU OF node references
Message-ID: <F3lb-E-q3et6ysxWRU9OTCn4kQajFEVabxq1Fbbd-S2CsYRAb3Mk12Mxv9oNz3ar1l4ioJzOdVTIMwpBAKKCwy8s8Olj9bVP30c1wD1mIr8=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 156ba609c5249b2c1625de66df62a2787d6792da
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

rockchip_sound_of_parse_dais() takes references to both rockchip,cpu
nodes. It may store them in DAI links, but neither reference is ever
released, including when no codec link uses a CPU node.

Register device-managed put actions immediately after parsing each
node. The actions run after the managed sound card is unregistered,
so DAI links can retain their nodes throughout the card lifetime.

An x86_64 QEMU KUnit test parsed synthetic CPU nodes and released the
device resources. Each node's put count changed from zero to one.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0d52954ffe80 ("ASoC: rockchip: Parse dai links from dts")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/rockchip/rk3399_gru_sound.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/sound/soc/rockchip/rk3399_gru_sound.c b/sound/soc/rockchip/rk3=
399_gru_sound.c
index 0ace657c41c0543551f961559b866e6fb290853d..a3c8632d17faa15be9bd305b107=
052376e0517b2 100644
--- a/sound/soc/rockchip/rk3399_gru_sound.c
+++ b/sound/soc/rockchip/rk3399_gru_sound.c
@@ -505,6 +505,11 @@ static int rockchip_sound_codec_node_match(struct devi=
ce_node *np_codec)
 =09return -1;
 }
=20
+static void rockchip_sound_put_node(void *data)
+{
+=09of_node_put(data);
+}
+
 static int rockchip_sound_of_parse_dais(struct device *dev,
 =09=09=09=09=09struct snd_soc_card *card)
 {
@@ -512,7 +517,7 @@ static int rockchip_sound_of_parse_dais(struct device *=
dev,
 =09struct device_node *np_codec;
 =09struct snd_soc_dai_link *dai;
 =09struct snd_soc_dapm_route *routes;
-=09int i, index;
+=09int i, index, ret;
 =09int num_routes;
=20
 =09card->dai_link =3D devm_kzalloc_objs(dev, *card->dai_link,
@@ -529,7 +534,19 @@ static int rockchip_sound_of_parse_dais(struct device =
*dev,
 =09card->dapm_routes =3D routes;
=20
 =09np_cpu0 =3D of_parse_phandle(dev->of_node, "rockchip,cpu", 0);
+=09if (np_cpu0) {
+=09=09ret =3D devm_add_action_or_reset(dev, rockchip_sound_put_node,
+=09=09=09=09=09       np_cpu0);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
 =09np_cpu1 =3D of_parse_phandle(dev->of_node, "rockchip,cpu", 1);
+=09if (np_cpu1) {
+=09=09ret =3D devm_add_action_or_reset(dev, rockchip_sound_put_node,
+=09=09=09=09=09       np_cpu1);
+=09=09if (ret)
+=09=09=09return ret;
+=09}
=20
 =09card->num_dapm_routes =3D 0;
 =09card->num_links =3D 0;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


