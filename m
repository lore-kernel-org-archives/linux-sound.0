Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429505;
	b=tCnv1DkYvrZSoKK1miGP0qqYsum1cJ2p6PJrivAM737N+L2YuTRz8e4sH+cqadiBKOSN
	 y24SkAmZIgW0A945YKOlSHZaNVGwfYDMCJ0U4CO5LapCFfFdwSxlUNh/K28B4I17lhYfi
	 dpbJkly7s+TJtKCsifEceaMgSEzIjU2WtbI24t4hQ1J3DrATg5I+bVAJwzpLePgax5um5
	 CXfaG+gggQCOdJJD/xe5wnAJGKV5TwanlVUebgAziGCadb24qFQzwzljgeX8P8zuja3Bh
	 470YSOAIcRXCjpO4Ko0JmF4lSa4GfojfsDzySv/x93CwJbL6zfx+YTbz2l8StPVRymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429505;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=73y+bAw5hHk3XhMHuWJ234qljucNZ7eWjhJ85AbMpss=;
	b=0wv7tM3E/+x80LvUCtgGBznG1LD2QlpaGN2l7kCvUEWfs4iRxhomwTFGFd01oDbFkHPL
	 Cn9VWj2PQJvTA769iehQVmZop8oIkZsf6+mOGgxCdxHAp32MJIeFcTyNjWvvUyAw2H6GJ
	 JAXMafXFU2wlH+Y8l9YWC+7+RdhoU+5g/fecbHskGMxZ/cTZ5I2kioREB1kiO1hLECSRd
	 WJpcTew8wUSaBApvg0gMU1CRxNN6KW9t/y7tzSXjOdd6zhNoxtHJldhdryWhxHuQDugvn
	 jLjKMUOXKBUYz3iyh9iyvkauFpchyg04EQRAWroI1dlds8WkZuZpPVIf+xc49cgsmVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ig4L0Ync;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0252606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0252606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ig4L0Ync
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429502; x=1797688702;
	bh=73y+bAw5hHk3XhMHuWJ234qljucNZ7eWjhJ85AbMpss=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ig4L0YncpDjybDRxX4WcneiYWdYnA4I4vtj2ZXgvwW8lrguBg6DQlRQ4sJJSR0NXK
	 xjyYKlmQhcIE1BgFxHhz3uEZe3Q/S9H+F0BHJK278ZyNN7l+vDAhCCb+kwfXSlZGwh
	 kwaR+nWO83ULnT4Mz+KRlDD/5aBcXfGr/9B3VVlMefID0Tcx3HLbWEbzgT0uHmwW7J
	 JM5xBMSf+y2eOCSLoL5UHRn3wegaPWGisXBpRMu/AAXYdo90dlifDeIi++CM/LcFHv
	 L7owb7m1a9PHXnT2/83dgN9esrdvqWWbqQjj3q+M6y4QcBy0YlJASIlPD1EU0R4KuS
	 NzGGVZuqBvd4w==
Date: Wed, 16 Dec 2026 13:58:19 +0000
To: Shengjiu Wang <shengjiu.wang@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH] ASoC: fsl: imx-rpmsg: Release codec OF node after card teardown
Message-ID: <BBvyHAMYgveeNEeXY7pj48ExWZevWszFG9UeTmTUGTdlrjEb7yrBaHBAWVerxhh0bzgY_8vkLRp2Csic5M8i37od6DOYy-1rVImzzMdcLoA=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: b02f945fc3343ab3564fa3a794f7acaca3a5c68a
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

The RPMsg machine driver retains a referenced codec node after phandle
parsing. A deferred codec lookup and normal card removal both leave that
reference behind.

Register a managed node put before card registration. The node remains
available to the DAI link until the card is torn down. A QEMU KUnit test
checks the deferred lookup path.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 39f8405c3e50 ("ASoC: imx-rpmsg: Add machine driver for audio base on=
 rpmsg")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/fsl/imx-rpmsg.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/fsl/imx-rpmsg.c b/sound/soc/fsl/imx-rpmsg.c
index f6a2633bb812d26b705db4a4a233350044fd4f5d..bab0417ed447aaeff06e28d1786=
86b144ae8b7ce 100644
--- a/sound/soc/fsl/imx-rpmsg.c
+++ b/sound/soc/fsl/imx-rpmsg.c
@@ -23,6 +23,11 @@ struct imx_rpmsg {
 =09struct simple_util_jack hp_jack;
 };
=20
+static void imx_rpmsg_put_codec_node(void *data)
+{
+=09of_node_put(data);
+}
+
 static struct dev_pm_ops lpa_pm;
=20
 static const struct snd_soc_dapm_widget imx_rpmsg_dapm_widgets[] =3D {
@@ -210,6 +215,12 @@ static int imx_rpmsg_probe(struct platform_device *pde=
v)
 =09} else {
 =09=09struct clk *clk;
=20
+=09=09/* Keep the node until the card using the codec is unregistered. */
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09       imx_rpmsg_put_codec_node, args.np);
+=09=09if (ret)
+=09=09=09goto fail;
+
 =09=09ret =3D snd_soc_get_dlc(&args, data->dai.codecs);
 =09=09if (ret) {
 =09=09=09dev_err(&pdev->dev, "Unable to get codec_dai_name\n");

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


