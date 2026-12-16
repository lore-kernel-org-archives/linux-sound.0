Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429420;
	b=x9pR0xwikEAVVRF+vxizDDThexWDvFvyXXLphC+EWwg0x9cl9X7xhyNAETss4cWwSXg3
	 VkDmK89mdzYu9SToOK8bcyyCL0FHUqd4nij4Xki6VlePL4UFQ87BN3iD8w+0TMc87BE++
	 ytWa6CVP6bxMb09LtbdwwJ5v0wiFgX9xhTmJxDDlNVZXiMOu/LvXtYNIJHU1oqShnENCM
	 MLL3tbBzlgC6TM7eSedRxxv5byXpH+OYW2djK59yoigtD7iTSsIsgOiQi6eCYZ3jjZrLa
	 yBv9qjRT7EsfVKytzvPV6MmHb1swuPfpDa+lCiXboF0w8sO+R9/tmxug1+Cu7pBJU9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429420;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gC2XUOSA33fYRixKpBMQnZUcKnaqs54SCA0wv8/pas0=;
	b=G9pdGAwO2vYd6Jowtz13yDlu0Q+ywY/U0/HYR4LZCUqvTEeC+d2RQVz3PyLywQfqnWLO
	 ALxMx+oTruABs7zE0Vg6b4Qvj7a/A668woY6pHewbHh4HWjDXZGjXArsFsPyNBjq54NCd
	 d/WLm0mz+nSFidiTu0t3ulKRGRSuORa49//BoMg+N7mkXiMFV5Enl8okx9EfV3CBYTVQV
	 sqs2m+dDMR7eKjCrNuKkWQGC4P5vf3PoIC0BS5BIhU29n8yN2gGhn1vvn1zL7fTzMNVse
	 rgjEdS8Twj69uUa/2nn+55JvInpzWR87J/ACmOwezQVx/f3nl5bNx1TT/3b1ozoyW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ymgec23g4bg2xgmwho4tlhlo2a.protonmail2 header.b=Mh5nsZgW;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A74606A321;
	Wed, 16 Dec 2026 13:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A74606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ymgec23g4bg2xgmwho4tlhlo2a.protonmail2 header.b=Mh5nsZgW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=ymgec23g4bg2xgmwho4tlhlo2a.protonmail2; t=1797429417;
	x=1797688617; bh=gC2XUOSA33fYRixKpBMQnZUcKnaqs54SCA0wv8/pas0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Mh5nsZgWfrSjgsby+24+sVdhKaWqT+NvSjEStRwqIvunPr2tcEfMAbHECQBXinv9b
	 wY5M1d5NTMRaJsnbgrVVlm0XSNbc5674jeFxHdrpv2uGa3hOozLWnPUcwAtM1iUi+5
	 AtAE3nPGvgow3MjeRb28X+PRgTVW4oWMfbUQ5Le2oWMw4jZh+X4gWCvJpWWU1fa3/N
	 9XCSkf0PQFyQwxcoCT92R9K6MbmeUTYgL9BayVcICJgRP+n1lSnsA7lre1q2pWOgHF
	 OgUH7GYHOP1jF3jxoRVrRJVpuk1s7EN9xbeKN0dPZJDHf0H81eJ+7ph9uP8BS89Kd5
	 YHxMcH3+X2AxQ==
Date: Wed, 16 Dec 2026 13:56:53 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH] ASoC: mediatek: Release common platform and ADSP OF nodes
Message-ID: <6IYM7tHvcoynijdbdpzQKGMK1Amcj3yBpyl6ngr-s5ZL0xc9XUL5xBCajAaXW53wkpQwa5lLxPBvwIlvWoGxdTSrkSGhqD-KKIPxStzEiPg=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: b3b85726d6241f2f513ca36bacbf56f19a45c167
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

The machine driver retains the common platform and ADSP OF node references
in DAI links. Neither card registration failure nor device removal returns
the references.

Register managed node cleanup before card registration, so the references
remain valid through card teardown and are returned afterward. A QEMU
KUnit test checks both node puts on release.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: bce93a162505 ("ASoC: mediatek: Add common machine soundcard driver p=
robe mechanism")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mediatek/common/mtk-soundcard-driver.c    | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/sound/soc/mediatek/common/mtk-soundcard-driver.c b/sound/soc/m=
ediatek/common/mtk-soundcard-driver.c
index d0a7dd619feb37735e16d4eee2702fe5d450abe4..227eab6893c92e1bcfaae409389=
20bda973c328e 100644
--- a/sound/soc/mediatek/common/mtk-soundcard-driver.c
+++ b/sound/soc/mediatek/common/mtk-soundcard-driver.c
@@ -134,6 +134,11 @@ static void mtk_soundcard_put_card_reference(void *dat=
a)
 =09clean_card_reference(data);
 }
=20
+static void mtk_soundcard_put_node(void *data)
+{
+=09of_node_put(data);
+}
+
 int mtk_soundcard_startup(struct snd_pcm_substream *substream,
 =09=09=09  enum mtk_pcm_constraint_type ctype)
 {
@@ -351,6 +356,22 @@ int mtk_soundcard_common_probe(struct platform_device =
*pdev)
 =09}
=20
 =09if (!needs_legacy_probe) {
+=09=09/* The links keep these nodes until the card is unregistered. */
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09       mtk_soundcard_put_node,
+=09=09=09=09=09       platform_node);
+=09=09if (ret) {
+=09=09=09of_node_put(adsp_node);
+=09=09=09goto err_restore_dais;
+=09=09}
+=09=09if (adsp_node) {
+=09=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09=09       mtk_soundcard_put_node,
+=09=09=09=09=09=09       adsp_node);
+=09=09=09if (ret)
+=09=09=09=09goto err_restore_dais;
+=09=09}
+
 =09=09ret =3D parse_dai_link_info(card);
 =09=09if (ret)
 =09=09=09goto err_restore_dais;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


