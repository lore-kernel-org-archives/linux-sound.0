Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429708;
	b=RoZq1Gb1VvUaURGAvSz63MdYWqi1IlgDT9KLdMvzXX/cgiJ3ioiuAYRj+vCrx4DOwf7q
	 x0YGCAQob48MoMSjtI8GWlynE/c4PCW/OSqrPvvbbUI5jcB87szIIzDAdo4GZ4qoIScbQ
	 2oO63hnFuDs6FCumtuurDBoXmrUv0At2Fn7/NDFjLKNiZdFgcRcwGnhokkANPf/t9xxDI
	 eaOZV4UMtKr+INXLgb3z+FALYNuAuRQNgqdwtaqZUteJKf1YtQX5LnHQ3XEattgK4RSJb
	 qtQhF4z6v9pAZDEeWu0LssvLMOk2M6ux8VKGeCEIg10WmtOuJhdV6JvkHrhIuWFugXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429708;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EKq6ZD8CEchhiw1FaThwBR/W3KR+EvmhT/wxWiTeCuQ=;
	b=Zb/Rr+5lMM4t/Mwwi47Mdwuzi7K78DOwHm4LHsM/bNaHP7sGU31Yw/Uuq2fhc27n0jL2
	 syojJHTeFCU9HI2lxfuOuMeCGo9v40Rvmj516rIhEaWBgde054aZjmmX/XGL/xymbQTd8
	 14N85WUhyu5NmDhjzwZATcQwPs9CjrL9U8BR1/ncTP2dlqdT8zkHuH2Sh5WKwdolXBvvx
	 hfqg4AfRt0WYD2uy9TEZfu0KZBE+E9KRq/O+CcP638g5781KTAGOnWCAjFqNMJtiUgVdR
	 YxFyGUXcygDTBM22pUkmOc2WFWzU9TRP6Ta7uB9PLHW8NAt2golBZDKAPXmHUmURIVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=khMSrTjy;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FC5606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80FC5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=khMSrTjy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429695; x=1797688895;
	bh=EKq6ZD8CEchhiw1FaThwBR/W3KR+EvmhT/wxWiTeCuQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=khMSrTjy9gMtZ0oi8pIk1JrpxBzMFUQ1UD64drppjb/Ofkt7CSrPUreRa/em9cUQf
	 KQEF8KR1/3UPOHgo2pXNa8MjRC11wQcMEjY2pWOaoOjkiZfCymSWtkGWy+r9300/I0
	 xtHp/ZObBLrWRWMBwtYGUk7SwmDcflVmQ7aZPqB9qprFV2FOdeeOl2lNX8j8DRS6xo
	 7Qa+sot/SDj85pa9Vkd1uxdmTn/0AmtoQAwDQywBLAgSDeJ+Yt7SD5MEm9w+GuN50g
	 US8Xl93Z46mudlrnZSEMc4lNDz9qgDx0QgHSh0v03QHuwr5opPazLu5iI1TD3a6srO
	 dVX+L++qQCzXw==
Date: Wed, 16 Dec 2026 14:01:31 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Shunli Wang <shunli.wang@mediatek.com>
Subject: [PATCH] ASoC: mediatek: mt8183-mt6358: Release optional headset OF node
Message-ID: <11YKocYijlsci1Cnp7Tfn9ctX2TSgpbnDD23riINNvR2L6J_41H7Erzu6jZ2flkWUU52IGqRUy44dQeR0ADCQXwetQvnwy8zARObwhKhbJY=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: b87c8350655577cbe46370defe8cf456c19d3133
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

The optional headset codec node is stored in a static DAI link, but the
existing cleanup handles only the platform, EC codec, and HDMI codec
nodes. The headset reference survives both failure and device removal.

Register managed cleanup when the headset node exists, and clear the
static pointer after card teardown. A QEMU KUnit test checks the optional-
node path.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 11c0269017b2 ("ASoC: Mediatek: MT8183: Add machine driver with TS3A2=
27")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mt8183/mt8183-mt6358-ts3a227-max98357.c        | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c b/s=
ound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
index e46f832cd60c1632b8c9cfdd459517557eec7314..b460e5d9e7232b37875de9422bb=
6db865eb60c69 100644
--- a/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
+++ b/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
@@ -695,6 +695,16 @@ static struct snd_soc_aux_dev mt8183_mt6358_ts3a227_ma=
x98357_headset_dev =3D {
 =09.init =3D mt8183_mt6358_ts3a227_max98357_headset_init,
 };
=20
+static void mt8183_ts3a227_put_headset_node(void *data)
+{
+=09struct snd_soc_card *card =3D data;
+
+=09of_node_put(mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node);
+=09mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node =3D NULL;
+=09card->aux_dev =3D NULL;
+=09card->num_aux_devs =3D 0;
+}
+
 static int
 mt8183_mt6358_ts3a227_max98357_dev_probe(struct platform_device *pdev)
 {
@@ -801,6 +811,10 @@ mt8183_mt6358_ts3a227_max98357_dev_probe(struct platfo=
rm_device *pdev)
 =09if (mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node) {
 =09=09card->aux_dev =3D &mt8183_mt6358_ts3a227_max98357_headset_dev;
 =09=09card->num_aux_devs =3D 1;
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09mt8183_ts3a227_put_headset_node, card);
+=09=09if (ret)
+=09=09=09goto out;
 =09}
=20
 =09priv =3D devm_kzalloc_obj(&pdev->dev, *priv);

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


