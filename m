Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430039;
	b=cNBY2sg+hbADz8M1Yv2mFlqew/8Xslst4PmYR/7osfxYabFjMzszZKKBmLUMLuq6YxKJ
	 ZTt81Amh84LPrywZFc9jcMh8vaKy9IS1ag6ClKCvczN1I3JiBXm7xatm8Wra7E3ht3QNR
	 If11Ge9jGi36vxn64JpJDQXFq/Z260ITcgl87ghifj488W337V3kit3Feh21UwY1Mlrrx
	 KffXfgneRE2hh/ttrZ/x6iWcnciI3FEf1LUY7jiaiw4IqbBdjlyk2QEEUm1SZQJNd4KrK
	 3YBvUbRe0JhqwXXz4s+fuTe78lPaoY9ma1yBl3DbtanjlRzUpZIBRUPel1cOXKoQd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430039;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G4dETEWiVsNnpySAnCwdQu3hQgGLTKqwzNGixn5PNN4=;
	b=aumWAZT6otm5r8hcWCgyXbayllcTD5yY6H1xIoHlv2BSiRqAaSf9jmFWGAxXQCWEDq8d
	 xhUB5nQcPg8oyyqomRew6EgFs2u1Gn66SuhqKZhvpZde4A5o80Vdl4wWfl7OE47ZN/914
	 x4NH4wwjAp+2iPCqDWvBDRD0zpYNCGo7ZVLC1X56nloI+c8UJPrUlAjp8eLP2IaPEBKCY
	 9Qb47QRTd5IzHIwV0DfSv+z6CCOxro3ImrjiizXO5HToD8ehRfCZIbq0TlTqxrmqjFcE/
	 z8g/ExGocZTooMohPmIL93EPrW1axu/zv+o2l7jzLZ+1nVr3eDPD4MpjHd4j4LXoePA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Hkl6kXxt;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3E1606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Hkl6kXxt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797430036; x=1797689236;
	bh=G4dETEWiVsNnpySAnCwdQu3hQgGLTKqwzNGixn5PNN4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Hkl6kXxtlCW74PLQ1pm8/eF6uQQ/uUz7r6Z0GwpP4VzroSbXNMdlRJVlrdc45eMSm
	 Hk8u8cvIf1w/XGLoPivBETswD7Fh0cSvjun4L37brs7E4BJIbHPEQgXzz3b1/cZLE0
	 srSjj8z4VvEFn5Ip8rDjME0xtZnL4ckKGeVgBuZkBPXIxta2GPE6Uww375JCZP9qAV
	 ORjbaCL+n/ySVf71+U8NMosJkjOMtjqh9kaINRRckQKjFTcWrc7mmkuJtQmAQV432l
	 ofABSNU4RzfHUb/43TYjWuhjUhtwrLuAU/TP6K8lbLXXnV3PyoKxAMtYbAI4TeQWKP
	 gVqf0FGEjD5Dg==
Date: Wed, 16 Dec 2026 14:07:11 +0000
To: Sylwester Nawrocki <s.nawrocki@samsung.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Simon Shields <simon@lineageos.org>, Marek Szyprowski <m.szyprowski@samsung.com>
Subject: [PATCH] ASoC: samsung: midas: Release DAI OF nodes after card teardown
Message-ID: <Gc9t3W8iW27B951GIiTNNBdgYNCo22U-k03QuoThlxnDj-bcLLIXKw5heatxzpjxpgkI9C8bivcALH1QyemYVBRjtYbXIt1JtBMYf6BJ264=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 4c5cadde676e2085893a371e2f294164e84401a5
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

The Midas machine driver stores CPU and codec OF nodes in DAI links but
does not release their references when the registered card is removed.

Register managed cleanup before card registration, return both nodes after
teardown, and clear the static link pointers. A QEMU KUnit test checks
both node puts.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: fd0ea9cd9698 ("ASoC: samsung: Add sound support for Midas boards")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/samsung/midas_wm1811.c | 38 +++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/sound/soc/samsung/midas_wm1811.c b/sound/soc/samsung/midas_wm1=
811.c
index 872bb7af9e6ec6471c15c6a457c7d7cb5a7d287a..e7cadccb6de04e0447d02a0f48b=
6f70e009976a5 100644
--- a/sound/soc/samsung/midas_wm1811.c
+++ b/sound/soc/samsung/midas_wm1811.c
@@ -574,6 +574,22 @@ static struct snd_soc_card midas_card =3D {
 =09.late_probe =3D midas_late_probe,
 };
=20
+static void midas_put_dai_node(void *data)
+{
+=09struct snd_soc_dai_link *dai_link;
+=09int i;
+
+=09for_each_card_prelinks(&midas_card, i, dai_link) {
+=09=09if (dai_link->cpus->of_node =3D=3D data)
+=09=09=09dai_link->cpus->of_node =3D NULL;
+=09=09if (dai_link->codecs->of_node =3D=3D data)
+=09=09=09dai_link->codecs->of_node =3D NULL;
+=09=09if (dai_link->platforms->of_node =3D=3D data)
+=09=09=09dai_link->platforms->of_node =3D NULL;
+=09}
+=09of_node_put(data);
+}
+
 static int midas_probe(struct platform_device *pdev)
 {
 =09struct device_node *cpu_dai_node =3D NULL, *codec_dai_node =3D NULL;
@@ -722,14 +738,21 @@ static int midas_probe(struct platform_device *pdev)
 =09=09of_node_put(codec);
 =09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(dev, midas_put_dai_node, cpu_dai_node)=
;
+=09if (ret) {
+=09=09of_node_put(codec);
+=09=09return ret;
+=09}
=20
 =09codec_dai_node =3D of_parse_phandle(codec, "sound-dai", 0);
 =09of_node_put(codec);
 =09if (!codec_dai_node) {
 =09=09dev_err(dev, "audio-codec property invalid/missing\n");
-=09=09ret =3D -EINVAL;
-=09=09goto put_cpu_dai_node;
+=09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(dev, midas_put_dai_node, codec_dai_nod=
e);
+=09if (ret)
+=09=09return ret;
=20
 =09for_each_card_prelinks(card, i, dai_link) {
 =09=09dai_link->codecs->of_node =3D codec_dai_node;
@@ -741,24 +764,17 @@ static int midas_probe(struct platform_device *pdev)
 =09=09=09midas_ext_dai, ARRAY_SIZE(midas_ext_dai));
 =09if (ret < 0) {
 =09=09dev_err(dev, "Failed to register component: %d\n", ret);
-=09=09goto put_codec_dai_node;
+=09=09return ret;
 =09}
=20
 =09ret =3D devm_snd_soc_register_card(dev, card);
 =09if (ret < 0) {
 =09=09dev_err(dev, "Failed to register card: %d\n", ret);
-=09=09goto put_codec_dai_node;
+=09=09return ret;
 =09}
=20
 =09return 0;
-
-put_codec_dai_node:
-=09of_node_put(codec_dai_node);
-put_cpu_dai_node:
-=09of_node_put(cpu_dai_node);
-=09return ret;
 }
-
 static const struct of_device_id midas_of_match[] =3D {
 =09{ .compatible =3D "samsung,midas-audio" },
 =09{ },

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


