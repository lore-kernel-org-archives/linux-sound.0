Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429278;
	b=GSUXotWV/xZYjylwQQKDB2jAPAD2NS5VBtPHmhwdoUTWZPqeAa2qe0nbVW/xPrmpPj6j
	 +wmrC7ouCgBB5Cv/II55A8d2eyO4tZK8wNFpS+X+rPLEnyfLXNMFiD39NXFXSDn5ZRZJB
	 /YgYPlCEL8wB2660PlJxQYnvx5kIm1oo4Sk5KNR2VNLdHqg7ro5D8qezjPVKJaai1ZXfZ
	 x0UIKF27HYGyPNl3gOu+Uao9t4oWqAKR/9l16inHVscKe7p+LO2GDFdvRAvV0b45jRf4f
	 l14Eqy/55utmSEUL7Lej3FSGYzCYUAxwnL9gQAal49Awj5TAuxhl7LTozNlkXuHTlew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429278;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9LiowJYF4/tIsMpf5h3g957rxIoL0BtGrXtMnTm5X90=;
	b=0dEnJi72vmQNuxej19a3hXVM07zSd2kSrp8eppv/TcBQct7m20gtPnRowuvzIptop1Us
	 TSBwrDhFFeuJpESlno7Lq8gfU9ONzycLfwjqKeM8jb/n55pO/+tIS3OZWFKRMN8v8IZcc
	 FaFrdHSr902i9iUEG2nS8jEl7NGBgyrHE1eRDRGgP8LmwTPBss7QBJGiVkinkQD/BlH5p
	 a6jFeGO58IIR4gnm6IoWdJva8jfQqi6scwDjg1GwtMOUnOpZ3iA6sff/GRq5YZqbxg5Gt
	 +xJqaZPopaCzzOjs57yCOmKe1sjlXxgM4Jnud4ClxsLZx18Uz4BddfMHdU66qlb+13w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=apjvxxa7ezaqrdovlitdynzwfa.protonmail2 header.b=ATSSdsg8;
	arc=none smtp.remote-ip=79.135.106.97
Received: from mail-10697.protonmail.ch (mail-10697.protonmail.ch [79.135.106.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8839C606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8839C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=apjvxxa7ezaqrdovlitdynzwfa.protonmail2 header.b=ATSSdsg8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=apjvxxa7ezaqrdovlitdynzwfa.protonmail2; t=1797429275;
	x=1797688475; bh=9LiowJYF4/tIsMpf5h3g957rxIoL0BtGrXtMnTm5X90=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ATSSdsg8Wj2qJKj4rBokbiTePrO/WI04BO/D9nC8k5KzXtHMNj9lYXk22HoxhNWCh
	 Fs0CSen4HlP3Ak6K6fXctBBwA0OD1hw7WJjTumC3ZcMxfQv6buq1Om/MVAU/vDgpSs
	 CBa7a/TuGeLBFQOHvz5zpdeOptEjOmUJ4PSluXobJltYM8+hsU+rt/CsOWKgUFzLUP
	 6UAchy7ma5RfG8U1iJnus8e/pEYXPSglmRa6qyAueyoC1o7hpM9Z196Kk1Yc8e7qI5
	 eIpJ46AKf13dXv3g8rDGlMsaP5965XKQkk2cB1FneKLgqpst0ZalHdXKm8OuylxtjR
	 qgAfAC1029yIA==
Date: Wed, 16 Dec 2026 13:54:25 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: [PATCH] ASoC: mediatek: mt8195: Release legacy codec node references
Message-ID: <do51ynm5yYBKv4mcvTDlUX5I--tlxWLc2YU_y7i8VharMpCjqYl1Y6YzXWp-Xlo-vhMxnQYTL3DePkJsOTbCxDvQmPW9Mai5Gfs6nLX-0q4=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 30f6bcf04dffbae6794f8723da7851db41934f75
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

The legacy MT8195 sound card probe obtains codec, DP, and HDMI OF nodes
but never drops their references. Keep the references while the DAI
links can be used for a deferred card bind, then release them after
the device-managed card is unregistered.

Register one device-managed cleanup action for the three nodes. This
also releases them if card registration fails.

An x86_64 QEMU KUnit test ran the legacy probe with synthetic nodes.
Each node's put count changed from zero to one at devres cleanup.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 6718e1ed93cc ("ASoC: mediatek: mt8195: Migrate to mtk_soundcard_comm=
on_probe")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/mediatek/mt8195/mt8195-mt6359.c | 26 ++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8195/mt8195-mt6359.c b/sound/soc/mediatek=
/mt8195/mt8195-mt6359.c
index 0040787df22fd98894c5e4f1ecddfd291ddcb1a1..90ed77a95b8d411ecdbf60aa765=
b2dda8e1bbc6d 100644
--- a/sound/soc/mediatek/mt8195/mt8195-mt6359.c
+++ b/sound/soc/mediatek/mt8195/mt8195-mt6359.c
@@ -1272,16 +1272,36 @@ static int mt8195_dai_link_fixup(struct snd_soc_pcm=
_runtime *rtd,
 =09return ret;
 }
=20
+struct mt8195_legacy_node_refs {
+=09struct device_node *codec;
+=09struct device_node *dp;
+=09struct device_node *hdmi;
+};
+
+static void mt8195_legacy_put_nodes(void *data)
+{
+=09struct mt8195_legacy_node_refs *refs =3D data;
+
+=09of_node_put(refs->codec);
+=09of_node_put(refs->dp);
+=09of_node_put(refs->hdmi);
+}
+
 static int mt8195_mt6359_legacy_probe(struct mtk_soc_card_data *soc_card_d=
ata)
 {
 =09struct mtk_platform_card_data *card_data =3D soc_card_data->card_data;
 =09struct snd_soc_card *card =3D card_data->card;
+=09struct mt8195_legacy_node_refs *refs;
 =09struct device_node *codec_node, *dp_node, *hdmi_node;
 =09struct snd_soc_dai_link *dai_link;
 =09struct device *dev =3D card->dev;
 =09bool is5682s, init6359 =3D false;
 =09int i;
=20
+=09refs =3D devm_kzalloc(dev, sizeof(*refs), GFP_KERNEL);
+=09if (!refs)
+=09=09return -ENOMEM;
+
 =09if (strstr(card->name, "_5682s")) {
 =09=09codec_node =3D of_find_compatible_node(NULL, NULL, "realtek,rt5682s"=
);
 =09=09is5682s =3D true;
@@ -1369,7 +1389,11 @@ static int mt8195_mt6359_legacy_probe(struct mtk_soc=
_card_data *soc_card_data)
 =09=09}
 =09}
=20
-=09return 0;
+=09refs->codec =3D codec_node;
+=09refs->dp =3D dp_node;
+=09refs->hdmi =3D hdmi_node;
+
+=09return devm_add_action_or_reset(dev, mt8195_legacy_put_nodes, refs);
 }
=20
 static int mt8195_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card=
_data, bool legacy)

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


