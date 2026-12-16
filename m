Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429661;
	b=o7x7NgT+eCsOo08qelKy9hWIGfT+5G46htMojHtJwikOOd8u+osxI/1RPTvY6bc6EsUq
	 E6kdWi6u1yj4HKmbNykz3U5BhgF0yZ3tXaMiK90g/TmtanAjTUByTXDpO9cd+wJlQ5Lv4
	 7N2cHhUKQVof8qFjUWONtwgjDOm0gVMWPzvDXKSycFeOW0rCxebRmHLi9eZH1ii6YDRhV
	 fbEW78EQQN90lzcMPz7ZnMqasZLGrnuG/gghumpj9FJ0+Ol3XtsBiItEqy1mIXX6dC249
	 55/iHzIjCF9702G12YqVSKIcoTJFW4AKUUFD/h1rRZBb7l2bdEZbPEgfJwV0yCPW2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429661;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dlpgKXP2L7ZVfwFKpu1HPWbL3NjRsmQw3wem14E5neU=;
	b=J9KDf54IFVC5hu2E52upE3Xup9yjN+HvVT9aFzupUgFjt3pBVtuH8r0d7y8jS2zJeDC0
	 dWU5WxFTrs9GJByHO4Gl59YSg8K8rR+VC09GaqyLO6DDHGoD8G2b9mDxvjoePNqZTGvMs
	 OaLDSbm9Mtu8D06kn7sBjurtwsuN5KeZZrmKbbeL8noKU7R8oSAlBLtGjNiLKdY9aXgqm
	 g4pnIgoi9AhVCgnSO6C/V1+ehLLKClm63QuzFwOVunYeKze/dgppcb/z+fFgiTs6pYk1Z
	 eRVtnwGA2+fLM2XhkZjwG7yDnZFRZbrrzf9xjMqoEs3Ppb3Fr8X/vt6GgRnyuANjYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=yCLUpsfk;
	arc=none smtp.remote-ip=79.135.106.101
Received: from mail-106101.protonmail.ch (mail-106101.protonmail.ch [79.135.106.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3DC606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=yCLUpsfk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429648; x=1797688848;
	bh=dlpgKXP2L7ZVfwFKpu1HPWbL3NjRsmQw3wem14E5neU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=yCLUpsfkSeEIIqdJi5nzAF8tpNew2COx+lerq0Z+mpyJqebTdwM/0XJ4FqI5i3rQ+
	 6n/CzamSme6baKBEKvmHsehynBuoF61Dpx7X+xa8jYEqO8HCHFIkgcjupBdDu/UhmU
	 Fh98yH15S2FUPmTe+Vu8QQty+xqH15gIxJ+dSLucP/6j9hNnjKAQ/jxmax+U9PnOIE
	 pOhOlH0ltAaKE/LsT+FX4vZUjPTwS309j8tBytrEV0VYiXPn66KDtU4AtF/tRPqnL6
	 EhmgU5YlbVBceoohdQX2hrjpqxuDnp/Rwt8cEgpmU9VmukMFO/p0wF183NM/vaMS8O
	 RhBpO1kKT0iew==
Date: Wed, 16 Dec 2026 14:00:42 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Shunli Wang <shunli.wang@mediatek.com>
Subject: [PATCH] ASoC: mediatek: mt8183-da7219: Release headset OF node after card teardown
Message-ID: <XusWXMXu1gmxLrsESEzd8EoBjidxOuLLXcXm-wZ-yZ6-ROcacy7_zqc-jYXsljMDGzHagP_lWDaHCi7UmXjvHsf4VMsvat85G-CFiX0P9pw=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: c92841d3c04a4cb3e81008942c91e4592698030f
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

The MT8183 DA7219 machine driver retains a headset codec OF node in its
static DAI link. Failure and device removal do not return the reference.

Register managed cleanup before card registration, then return the node
and clear the pointer after card teardown. A QEMU KUnit test checks the
node put on release.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: ebbddc75bbe8 ("ASoC: Mediatek: MT8183: Add machine driver with DA721=
9")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c b/sound/soc=
/mediatek/mt8183/mt8183-da7219-max98357.c
index fdcfd7cf8759c9a727d2243ce23838bbd32712ef..c2c224dd604d2aca13c0b0b855d=
f845ee9065081 100644
--- a/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c
+++ b/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c
@@ -732,6 +732,13 @@ static struct snd_soc_card mt8183_da7219_rt1015p_card =
=3D {
 =09.num_configs =3D ARRAY_SIZE(mt6358_codec_conf),
 };
=20
+static void mt8183_da7219_put_headset_node(void *data)
+{
+=09if (mt8183_da7219_max98357_headset_dev.dlc.of_node =3D=3D data)
+=09=09mt8183_da7219_max98357_headset_dev.dlc.of_node =3D NULL;
+=09of_node_put(data);
+}
+
 static int mt8183_da7219_max98357_dev_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_card *card;
@@ -822,6 +829,12 @@ static int mt8183_da7219_max98357_dev_probe(struct pla=
tform_device *pdev)
 =09=09goto put_hdmi_codec;
 =09}
=20
+=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09mt8183_da7219_put_headset_node,
+=09=09=09=09=09mt8183_da7219_max98357_headset_dev.dlc.of_node);
+=09if (ret)
+=09=09goto put_hdmi_codec;
+
 =09priv =3D devm_kzalloc_obj(&pdev->dev, *priv);
 =09if (!priv) {
 =09=09ret =3D -ENOMEM;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


