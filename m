Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429635;
	b=iSs6vmiA/oNxYPvNBDru+2mld8qPlbyXUKcT9ayG+zMcT2JVh+vFCJ5nxbh3l8s5U+9A
	 5G3jNbQkVjupNpxO3LJDYfqEUzXci7znKCeF9QtmwjGsZEYB7WKZME4v7tPmf0vS1gXzZ
	 p/ZLSrAWV+HgO3LS/4pIg+z2tcKMLPruGXyNQA+OvOBoLBkOlCxO4Tnb0j3H2oHdlfONs
	 PLt+2V1xdgXOs00Ff268NiGWCvjLNUfP57wsPRUB/hygmUgZXzYv24ykKBs0ybKJ/KtQZ
	 I3p3zn7W/4pPHOqKdoQJsNVcik+QO8vjm4ylf+YpukaJgRtOlr/TfwKTdLLecF3E/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429635;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UtJAWljFjUBCkc8rAz1RJBiXGn5YLhAyw3rczGcvnr8=;
	b=3v29Lu24aMHmTVQB3svVe6m4OIVBDl8Pf9vDpKaGooGhmpGzcN6pJqbj8SX6R2/i7Lks
	 a2YDzb6Aig364u0ee5PIbZjT1lOoaxPgD9VaEIFNtg8QFmxHf9Dh3oheMyD5pm/iG6xYF
	 j7/4+fyCtKMT+F/o3F0twC7Ef/Tif40dwadNnhBgD0xVDXXcsX2o+0KcvGinKxyWCrfbx
	 DUqRRTwTcmalZDDK1MGWux8NluC+RSGkbSzzZ12xC5InhDuXrLcneRBVXRnwJ0ZhTj0a1
	 EgBmiVvXF1ZmcedP2eVDYQdXvSs+hC3TSprDBSTMmrReFHsIPBAy/gnBZCFRzoos9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7kj2qbwmvbe3vepyw4ofebrvca.protonmail2 header.b=SGt0GgeP;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430D5606A327
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430D5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7kj2qbwmvbe3vepyw4ofebrvca.protonmail2 header.b=SGt0GgeP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=7kj2qbwmvbe3vepyw4ofebrvca.protonmail2; t=1797429623;
	x=1797688823; bh=UtJAWljFjUBCkc8rAz1RJBiXGn5YLhAyw3rczGcvnr8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=SGt0GgePERlfsOk/wAoo0S5U8O/ZgGi1DrY9PPLF/n/jUJFuf3aHKDDDTWRvrDYm1
	 45UdK03HcJn4iGeXTaD91CUIIWtPHfLCqlcZu8qKT9cFv/Gds3CKm1w6tQqo7WOfCo
	 zZKFa1C7wG0G4JSfA7uElozkcuAMKsEWKg5gizmLNdzJ50E24QhMk88QH76SfqY/ph
	 gGjW/sXn1007qG1Z7fBvVeoPz0OBt/BxDQy83YJK33O5u5JN1XlP0DNQA3BNLOjfRY
	 tPQzuif1sNBVHvl1PBNxQnx5yP7bO0GUCvFW6zLvMgQGvT6Xiobw+CUUS/6eyVQsdn
	 sKf6V9AlmaBUA==
Date: Wed, 16 Dec 2026 14:00:09 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Nicolas Boichat <drinkcat@chromium.org>, Koro Chen <koro.chen@mediatek.com>, PC Liao <pc.liao@mediatek.com>, Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH] ASoC: mediatek: mt8173-rt5650: Release DAI OF nodes after card teardown
Message-ID: <5GL5JrYTBpKMkCKuuVDYSA0ZmQNJEP5boc-ZyvpSBUPWMIIaUpnVGD8MOtB7jSHJrNPrhMFHW0y4v6gRizDmI4heOsQ9E6i6oR52KxbVqO4=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 4afd003e142300fe5a047204a22925bade57308c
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

The MT8173 machine driver retains two codec OF nodes and releases its
platform node before the registered card finishes using it. Registration
failure and device removal can therefore leave references or shorten their
lifetime.

Register managed cleanup before card registration, return the nodes after
card teardown, and clear the static DAI link pointers. A QEMU KUnit test
checks the cleanup order.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0f83f9296d5c ("ASoC: mediatek: Add machine driver for ALC5650 codec"=
)
Fixes: 97e1145a416e ("ASoC: mediatek: Add HDMI dai-links to the mt8173-rt56=
50 machine driver")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/mediatek/mt8173/mt8173-rt5650.c | 36 +++++++++++++++++++----
 1 file changed, 31 insertions(+), 5 deletions(-)

diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650.c b/sound/soc/mediatek=
/mt8173/mt8173-rt5650.c
index 8c5096482520aeb1875cd36936be9819727691bc..9ed9484e325eb59cab161558cd2=
afa193d1891e0 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650.c
@@ -262,6 +262,21 @@ static struct snd_soc_card mt8173_rt5650_card =3D {
 =09.num_dapm_routes =3D ARRAY_SIZE(mt8173_rt5650_routes),
 };
=20
+static void mt8173_rt5650_put_node(void *data)
+{
+=09struct snd_soc_dai_link *dai_link;
+=09int i, j;
+
+=09for_each_card_prelinks(&mt8173_rt5650_card, i, dai_link) {
+=09=09if (dai_link->platforms->of_node =3D=3D data)
+=09=09=09dai_link->platforms->of_node =3D NULL;
+=09=09for (j =3D 0; j < dai_link->num_codecs; j++)
+=09=09=09if (dai_link->codecs[j].of_node =3D=3D data)
+=09=09=09=09dai_link->codecs[j].of_node =3D NULL;
+=09}
+=09of_node_put(data);
+}
+
 static int mt8173_rt5650_dev_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_card *card =3D &mt8173_rt5650_card;
@@ -277,6 +292,10 @@ static int mt8173_rt5650_dev_probe(struct platform_dev=
ice *pdev)
 =09=09dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 =09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5650_put_node,
+=09=09=09=09       platform_node);
+=09if (ret)
+=09=09return ret;
=20
 =09for_each_card_prelinks(card, i, dai_link) {
 =09=09if (dai_link->platforms->name)
@@ -290,8 +309,12 @@ static int mt8173_rt5650_dev_probe(struct platform_dev=
ice *pdev)
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
 =09=09ret =3D -EINVAL;
-=09=09goto put_platform_node;
+=09=09goto err;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5650_put_node,
+=09=09=09=09       mt8173_rt5650_dais[DAI_LINK_CODEC_I2S].codecs[0].of_nod=
e);
+=09if (ret)
+=09=09goto err;
 =09mt8173_rt5650_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node =3D
 =09=09mt8173_rt5650_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node;
=20
@@ -303,7 +326,7 @@ static int mt8173_rt5650_dev_probe(struct platform_devi=
ce *pdev)
 =09=09=09dev_err(&pdev->dev,
 =09=09=09=09"%s codec_capture_dai name fail %d\n",
 =09=09=09=09__func__, ret);
-=09=09=09goto put_platform_node;
+=09=09=09goto err;
 =09=09}
 =09=09mt8173_rt5650_dais[DAI_LINK_CODEC_I2S].codecs[1].dai_name =3D
 =09=09=09codec_capture_dai;
@@ -326,14 +349,17 @@ static int mt8173_rt5650_dev_probe(struct platform_de=
vice *pdev)
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
 =09=09ret =3D -EINVAL;
-=09=09goto put_platform_node;
+=09=09goto err;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5650_put_node,
+=09=09=09=09       mt8173_rt5650_dais[DAI_LINK_HDMI_I2S].codecs->of_node);
+=09if (ret)
+=09=09goto err;
 =09card->dev =3D &pdev->dev;
=20
 =09ret =3D devm_snd_soc_register_card(&pdev->dev, card);
=20
-put_platform_node:
-=09of_node_put(platform_node);
+err:
 =09return ret;
 }
=20

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


