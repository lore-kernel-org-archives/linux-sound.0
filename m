Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429888;
	b=STrP1i/KgXy3Z6hPxVMjDPXO73K/g8vGzSHlxy4PJuyREBAI4vna0QUmY0QulOe2UKPh
	 AXXdYFBbtk9e/yTbslMDSuiRnA80KKFUCYlcS045s47/NkTkGoHlKbNMds/Bn3uW+J2HP
	 8E9jPEt+VX8R8IwRQ3jRdtfuBz9K8wdEiBqh9ItfkEx4mFHhdcvAHLWhPrC6qPgncL9CS
	 aNDg9sVJomBFz31PX/8U+Myq4OJbSI7r36CrJV4nhXFLulHXd+Q7l2U6A49OHiKaTCRts
	 1gBQDbRoXZBFWVEqwguFRCpBpJ4bD878LIaKefbTU6ok5IdgTi9bV+iTM1502Rxt8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429888;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G4Md5xvc4kRaasmy9ub0RIVwYI0tXH4D3JXA0D+HYSQ=;
	b=dQ0Hj0bXIzkqU67KuAbrrQkBAVM7brwPLD1fFOLk84QupP1SjKMzVtbq1IKCEJzK9FLP
	 LAflMLzRLAAjGD7ZFsouJDhscm9Xdi5IeaoRvIoquDjyD3VlUFKiiEhTfqMdDAWqx89Fd
	 NOGkZ6Qudzmxk8t158wRhpONxHrFOZMj4OrioJlJX52vUWthQvzqGO28PHVYtt6uZE1uK
	 O6hrQ1UXuho5X7C0q6QNUJFtrT6SDJ8E1EdskYZm0kXMLmpOhh1waF0cpvjdJ7NTEeWno
	 1Jkdp5JckGbFHmPivMnl8EU8NvD/ci7EqXyedfCieImaNvAKlcOthrixyPoIEgEkfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Flza2DiG;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5590F606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5590F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Flza2DiG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429875; x=1797689075;
	bh=G4Md5xvc4kRaasmy9ub0RIVwYI0tXH4D3JXA0D+HYSQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Flza2DiG1MKYFtZHp6a5jJu/KvWV555g5E2Hk06OR1Qc+0NgsSqYjTZB/3f/jA8Yr
	 BnHVgQWHb0NkQh/B5i/Rd2W5HJkvSkj/iEbMdZCrjkJxvhTwZFKqmhHhHToPWwjtaL
	 gQjut+8C3eVFsFgmwgjYtl3wTdW5dxYFG8lo+jcMh+oBo59bi7P7eehJxVXmvm6HRr
	 NIsLqeuHuPssKm1A5YD5ApmvySyZcRQ9o/4CRJarFie7XBH8DqUH56K6V3uWJooWOA
	 QsYgnJKu3Ojh4WGf/hT2uqnvw/eEZE9/4iRiYw3qwJ/DvR5s0MKgQAcJlG4saqz6UP
	 w6T2NGQcEsuGA==
Date: Wed, 16 Dec 2026 14:04:31 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Koro Chen <koro.chen@mediatek.com>, Nicolas Boichat <drinkcat@chromium.org>, Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH] ASoC: mediatek: mt8173-rt5650-rt5676: Release DAI OF nodes after card teardown
Message-ID: <re-opTOhy2SxkvmYtsDJWIlrEflBb4AzfRbfx4g3YiBIfmeZ2UnlK9s0Aeug5Njjr6Vv3OEvJeWhCTpYXOnfxCFKIznPb4EdJC-Pu4In6-M=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 054972205d84c5e43f04ebbd1f04117fe717a306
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

The MT8173 RT5650/RT5676 machine driver retains three codec OF nodes and
releases the platform node before card teardown. Failure and device
removal do not balance the references.

Register managed cleanup before card registration, release the nodes after
teardown, and clear static pointers. A QEMU KUnit test checks the node
puts.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 662e8d917f68 ("ASoC: mediatek: Add machine driver for rt5650 rt5676 =
codec")
Fixes: c0133e3b0265 ("ASoC: mediatek: Add HDMI dai-links in the mt8173-rt56=
50-rt5676 machine driver")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mediatek/mt8173/mt8173-rt5650-rt5676.c    | 69 +++++++++++++------
 1 file changed, 49 insertions(+), 20 deletions(-)

diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c b/sound/soc/m=
ediatek/mt8173/mt8173-rt5650-rt5676.c
index a1ba5df87e1e8931d6f5b20a510c25420759f908..d158589e502b714af3a7ca689b8=
aab20cf92ec44 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5676.c
@@ -240,11 +240,32 @@ static struct snd_soc_card mt8173_rt5650_rt5676_card =
=3D {
 =09.num_dapm_routes =3D ARRAY_SIZE(mt8173_rt5650_rt5676_routes),
 };
=20
+static void mt8173_rt5676_put_node(void *data)
+{
+=09struct snd_soc_dai_link *dai_link;
+=09int i, j;
+
+=09for_each_card_prelinks(&mt8173_rt5650_rt5676_card, i, dai_link) {
+=09=09if (dai_link->platforms->of_node =3D=3D data)
+=09=09=09dai_link->platforms->of_node =3D NULL;
+=09=09for (j =3D 0; j < dai_link->num_codecs; j++)
+=09=09=09if (dai_link->codecs[j].of_node =3D=3D data)
+=09=09=09=09dai_link->codecs[j].of_node =3D NULL;
+=09}
+=09if (mt8173_rt5650_rt5676_codec_conf[0].dlc.of_node =3D=3D data)
+=09=09mt8173_rt5650_rt5676_codec_conf[0].dlc.of_node =3D NULL;
+=09of_node_put(data);
+}
+
 static int mt8173_rt5650_rt5676_dev_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_card *card =3D &mt8173_rt5650_rt5676_card;
 =09struct device_node *platform_node;
 =09struct snd_soc_dai_link *dai_link;
+=09struct snd_soc_dai_link_component *codecs =3D
+=09=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs;
+=09struct snd_soc_dai_link_component *hdmi_codec =3D
+=09=09mt8173_rt5650_rt5676_dais[DAI_LINK_HDMI_I2S].codecs;
 =09int i, ret;
=20
 =09platform_node =3D of_parse_phandle(pdev->dev.of_node,
@@ -253,6 +274,10 @@ static int mt8173_rt5650_rt5676_dev_probe(struct platf=
orm_device *pdev)
 =09=09dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 =09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5676_put_node,
+=09=09=09=09       platform_node);
+=09if (ret)
+=09=09return ret;
=20
 =09for_each_card_prelinks(card, i, dai_link) {
 =09=09if (dai_link->platforms->name)
@@ -260,46 +285,50 @@ static int mt8173_rt5650_rt5676_dev_probe(struct plat=
form_device *pdev)
 =09=09dai_link->platforms->of_node =3D platform_node;
 =09}
=20
-=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node =3D
+=09codecs[0].of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 0);
-=09if (!mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node) {
+=09if (!codecs[0].of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto put_node;
+=09=09return -EINVAL;
 =09}
-=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node =3D
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5676_put_node,
+=09=09=09=09       codecs[0].of_node);
+=09if (ret)
+=09=09return ret;
+=09codecs[1].of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 1);
-=09if (!mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node) {
+=09if (!codecs[1].of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto put_node;
+=09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5676_put_node,
+=09=09=09=09       codecs[1].of_node);
+=09if (ret)
+=09=09return ret;
 =09mt8173_rt5650_rt5676_codec_conf[0].dlc.of_node =3D
-=09=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node;
+=09=09codecs[1].of_node;
=20
 =09mt8173_rt5650_rt5676_dais[DAI_LINK_INTERCODEC].codecs->of_node =3D
-=09=09mt8173_rt5650_rt5676_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node;
+=09=09codecs[1].of_node;
=20
-=09mt8173_rt5650_rt5676_dais[DAI_LINK_HDMI_I2S].codecs->of_node =3D
+=09hdmi_codec->of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 2);
-=09if (!mt8173_rt5650_rt5676_dais[DAI_LINK_HDMI_I2S].codecs->of_node) {
+=09if (!hdmi_codec->of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto put_node;
+=09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5676_put_node,
+=09=09=09=09       hdmi_codec->of_node);
+=09if (ret)
+=09=09return ret;
=20
 =09card->dev =3D &pdev->dev;
=20
-=09ret =3D devm_snd_soc_register_card(&pdev->dev, card);
-
-put_node:
-=09of_node_put(platform_node);
-=09return ret;
+=09return devm_snd_soc_register_card(&pdev->dev, card);
 }
-
 static const struct of_device_id mt8173_rt5650_rt5676_dt_match[] =3D {
 =09{ .compatible =3D "mediatek,mt8173-rt5650-rt5676", },
 =09{ }

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


