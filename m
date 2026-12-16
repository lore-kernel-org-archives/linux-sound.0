Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429852;
	b=kAnFyQLr9uWBq/oRrzixH2V7i5fJKV6orVNQ8H+gtSYlstUgD7kVRLCHJW9msdoFzmp0
	 crgNeehO/5t0bSPBbLO5Y1tWeNAMr/+pWDywYgA2989Cbjko7+Hffo+MzmQjzBRO5ua/c
	 N5ZVGQVAApD7/RRF0wa4qxrHQ5uEuqWYqE9mz5J4nPiZg1UNL2Cp014YElVnCae2dGjmh
	 TKQaFWzSJozMoMzL2fnvRMqa/bYDANgtLJzGjPnaEzoKtVRN/KpouMYfd8Ug/l6k2dQS9
	 lYKa/vruthgSfES52q/rKH00uSmKfc4zGYRLlKM+h6HCGkrDymwn8z2Z3KSvwDYz/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429852;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mxx0yRsbOn9wK7/IwUkCH3YtCIAWu+XBf0N4VvIYyfI=;
	b=FAIEgQQGDu3fZoLTFpsco0pEwa4jbMgMd7uRurHV5VOETEKsSnpztFA1/KuEim0sVWed
	 jkFSREJ9e5I0b5pyJ6FfOXaiKP1+Nbv8whL/HX3Av0hyc2uHIJdZjY3YAKlLhTZ+9oWr9
	 bMsw6UxUjvFgx4clTlP40zRuiefUnPUPlMvI7KYlxxYpKGPYwgre57hr4deswm0ceCmU8
	 3CpMIB8YWSQMJiG47Cbnt71ktmM1PR/AWRlVWWIqQkEaXIkPA8SEOp3QtquFpjK1xXwCu
	 tLuYkMBe9LpojjWvQrk+jJkAqweD3m/gZwLYqg/TtM4E7AvtXBCDrCT4oN5tm3PS1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=igKsmd0U;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD63606A31D;
	Wed, 16 Dec 2026 14:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=igKsmd0U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429839; x=1797689039;
	bh=mxx0yRsbOn9wK7/IwUkCH3YtCIAWu+XBf0N4VvIYyfI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=igKsmd0Ur1hpNT2PlByl1RcYSPhulMDerVnpvIooL07u3NsJymceRcp2byM2hA5ty
	 XLodj5UNy3mZlE2O70uZgjxnVigZi0oPlk2xrL9jvDds/03R0RBtIy9UkCpSQBeyKS
	 CLDqVvD007TC23sbhVqscYHIqDKoTSh23D7ucFtVhlteXab6fXqK9R3XW6eNOdkafP
	 8plEKIrZUjvDQXMTbOtt2LajVenSlCDRdnr7n/Syp8FbYtKYKC0aipiUmxCq5ZEOpH
	 TixvJDrNN2sfcbKZNBYAaCU1F/csyvrom1Cy6TL+nGxfdQFv67jgHMWRuQrCi+CpNk
	 53EAFm88iHu2A==
Date: Wed, 16 Dec 2026 14:03:56 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, PC Liao <pc.liao@mediatek.com>, Koro Chen <koro.chen@mediatek.com>
Subject: [PATCH] ASoC: mediatek: mt8173-rt5650-rt5514: Release DAI OF nodes after card teardown
Message-ID: <BxreRdTVRgIV79ZZVs4oImaGNAN65DmsJ0VbpZdyfULsGo_ppboZG7N_4kTu9vpGMRq4yl2ZbOMab5DKAw-FBE8xFRxA_Hpv9PO6VVvC8Mo=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 49ae889862f9b045679a2ca397315ceaade6e377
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

The MT8173 RT5650/RT5514 machine driver retains codec OF nodes and
releases the platform node too early for the card's DAI links. Failure and
device removal do not return all references.

Register managed cleanup before card registration, release the nodes after
card teardown, and clear static pointers. A QEMU KUnit test checks the
node puts.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0c71367d3511 ("ASoC: mediatek: Add machine driver for rt5650 rt5514 =
codec")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mediatek/mt8173/mt8173-rt5650-rt5514.c    | 53 ++++++++++++++-----
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c b/sound/soc/m=
ediatek/mt8173/mt8173-rt5650-rt5514.c
index dc063d85e62ff03b29194a68518b443365a98b6a..fb05bdeff0b357ddb2331ceb935=
2c2fc003cf170 100644
--- a/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c
+++ b/sound/soc/mediatek/mt8173/mt8173-rt5650-rt5514.c
@@ -184,11 +184,30 @@ static struct snd_soc_card mt8173_rt5650_rt5514_card =
=3D {
 =09.num_dapm_routes =3D ARRAY_SIZE(mt8173_rt5650_rt5514_routes),
 };
=20
+static void mt8173_rt5514_put_node(void *data)
+{
+=09struct snd_soc_dai_link *dai_link;
+=09int i, j;
+
+=09for_each_card_prelinks(&mt8173_rt5650_rt5514_card, i, dai_link) {
+=09=09if (dai_link->platforms->of_node =3D=3D data)
+=09=09=09dai_link->platforms->of_node =3D NULL;
+=09=09for (j =3D 0; j < dai_link->num_codecs; j++)
+=09=09=09if (dai_link->codecs[j].of_node =3D=3D data)
+=09=09=09=09dai_link->codecs[j].of_node =3D NULL;
+=09}
+=09if (mt8173_rt5650_rt5514_codec_conf[0].dlc.of_node =3D=3D data)
+=09=09mt8173_rt5650_rt5514_codec_conf[0].dlc.of_node =3D NULL;
+=09of_node_put(data);
+}
+
 static int mt8173_rt5650_rt5514_dev_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_card *card =3D &mt8173_rt5650_rt5514_card;
 =09struct device_node *platform_node;
 =09struct snd_soc_dai_link *dai_link;
+=09struct snd_soc_dai_link_component *codecs =3D
+=09=09mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs;
 =09int i, ret;
=20
 =09platform_node =3D of_parse_phandle(pdev->dev.of_node,
@@ -197,6 +216,10 @@ static int mt8173_rt5650_rt5514_dev_probe(struct platf=
orm_device *pdev)
 =09=09dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 =09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5514_put_node,
+=09=09=09=09       platform_node);
+=09if (ret)
+=09=09return ret;
=20
 =09for_each_card_prelinks(card, i, dai_link) {
 =09=09if (dai_link->platforms->name)
@@ -204,32 +227,34 @@ static int mt8173_rt5650_rt5514_dev_probe(struct plat=
form_device *pdev)
 =09=09dai_link->platforms->of_node =3D platform_node;
 =09}
=20
-=09mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node =3D
+=09codecs[0].of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 0);
-=09if (!mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[0].of_node) {
+=09if (!codecs[0].of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto out;
+=09=09return -EINVAL;
 =09}
-=09mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node =3D
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5514_put_node,
+=09=09=09=09       codecs[0].of_node);
+=09if (ret)
+=09=09return ret;
+=09codecs[1].of_node =3D
 =09=09of_parse_phandle(pdev->dev.of_node, "mediatek,audio-codec", 1);
-=09if (!mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node) {
+=09if (!codecs[1].of_node) {
 =09=09dev_err(&pdev->dev,
 =09=09=09"Property 'audio-codec' missing or invalid\n");
-=09=09ret =3D -EINVAL;
-=09=09goto out;
+=09=09return -EINVAL;
 =09}
+=09ret =3D devm_add_action_or_reset(&pdev->dev, mt8173_rt5514_put_node,
+=09=09=09=09       codecs[1].of_node);
+=09if (ret)
+=09=09return ret;
 =09mt8173_rt5650_rt5514_codec_conf[0].dlc.of_node =3D
-=09=09mt8173_rt5650_rt5514_dais[DAI_LINK_CODEC_I2S].codecs[1].of_node;
+=09=09codecs[1].of_node;
=20
 =09card->dev =3D &pdev->dev;
=20
-=09ret =3D devm_snd_soc_register_card(&pdev->dev, card);
-
-out:
-=09of_node_put(platform_node);
-=09return ret;
+=09return devm_snd_soc_register_card(&pdev->dev, card);
 }
=20
 static const struct of_device_id mt8173_rt5650_rt5514_dt_match[] =3D {

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


