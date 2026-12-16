Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430417;
	b=SbLa1oh/DCBmoqQErq9MKYtJTe2P9gwCtWTEbFtS3GZ6IgahCOwlo3LJSWWpWh9D5wlW
	 hg74CNEsOHByjTJfardjtkDggcvGqe1qY+/rjjjpqoQcP1iA+W1O6evguQuMa7OsOnyr7
	 0tPvnR0fVAij2PA6Pc5lG+LzQ1BrLGC374uU3l05S2JOYJncbS6cUa8W0y+ACzBYUmjs2
	 nWzokuuPvGQ45H1PbO/g7tGpTUOhRJ8XBq7dr7tyHb6UuKvGzxVcKav9iyBo+MZ/gsaC/
	 +xEPUtnDG4jOawSV8B7XoFO+t4BXuw+70AixlQH0B6lXBOGA+1nVhAID9sCPZSL5uZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430417;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OBfnjE/UyjPU8jaothsWhXRk3RGPvPKmQO1gj1N/nyw=;
	b=e0qxF2dhwsPKgYZ1UUqZFFNmhCDWISYTYCQTorBYShthprZ+ZnB2NWS8S9alZCyYIMju
	 +xUhUB+t22OIu9ovdgdSiTtHhxGseY7TAzVAT+5HVVK80xA1hcmgmF13TTh9jKmi/kb3W
	 hrwmP5AvSkni74sOe/asg8uBTqCsmI0QBikY0/ZLNCJMz6WCw3Fu4nMkS5ED6gPYkNNYp
	 vGvfo45Kri+gv3EqCfT3Tf9YKHcDLtHWUyxIBn2MR8MaVFv16wO/sDn8hSQCOJOZuBDfC
	 Dttw5pdgsDEolBJJqoGminhlffR1LU7O6n7yX5ppAyEh53PYSLFR/WQvl3N+BMIERsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=uLGUgsZD;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A084F606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A084F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=uLGUgsZD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797430405; x=1797689605;
	bh=OBfnjE/UyjPU8jaothsWhXRk3RGPvPKmQO1gj1N/nyw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=uLGUgsZDYwKHbrQGQS/u/E+/3dP0cNH1BikL0/mT+fC3xuRD00nz+LyS11SDOqGbb
	 wnsGYh2P/Drmx0PWqmtm0gGGG2I/qF76dEIsqSLBbfGUBgslCmN4o2JN65QJBErOfR
	 aeuZggoqBB88p8KNeJ/qBR0FRurVrS9oBNUREEX9N8KYmljflSGAFX2+Ep7SQiJH+C
	 PmnFhQgUs3kEdNXKF/PHLG893Z9Xrj45OOUJSSi8PII2FzQtGJRgbT4u6TSdpy9bnz
	 YRN6vlzG7V9JDIk71NXaAw6cHlIGIJFK/ntPzKL/HgVX86go+mirR3dLKEUbu2yAR9
	 +eLXvRPaDFbaA==
Date: Wed, 16 Dec 2026 14:13:20 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Subject: [PATCH] ASoC: fsl: eukrea-tlv320: Release DAI OF nodes after card teardown
Message-ID: <hMAZxADhFt8MF5QFeGFXGukYCbysGZTmvcEjjmavhh6Eqx8e0NaL_kC-lq1z9XDe_z4NTwlb-2cju_YTiHMHxPKmgRRR_I2Ehv4lotM1edk=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 65a441ba3917914268f4fceeb336191f524e548c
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

The machine driver stores SSI and codec OF nodes in static DAI links. The
codec node is never returned, an absent audmux bypasses the existing SSI
cleanup, and the success path releases SSI before card teardown.

Register managed cleanup for both nodes before card registration and clear
the static pointers on release. A QEMU KUnit test exercises the absent
audmux path.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 66f232908de2 ("ASoC: eukrea-tlv320: Add DT support.")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/fsl/eukrea-tlv320.c | 32 ++++++++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/sound/soc/fsl/eukrea-tlv320.c b/sound/soc/fsl/eukrea-tlv320.c
index 5bb31a5cdf23c14e60227c3bef13442967c89f54..aba3b6ac160155f7b932b65cd44=
98488ee06c5ec 100644
--- a/sound/soc/fsl/eukrea-tlv320.c
+++ b/sound/soc/fsl/eukrea-tlv320.c
@@ -80,6 +80,22 @@ static struct snd_soc_card eukrea_tlv320 =3D {
 =09.num_links=09=3D 1,
 };

+static void eukrea_tlv320_put_ssi_node(void *data)
+{
+=09if (eukrea_tlv320_dai.cpus->of_node =3D=3D data)
+=09=09eukrea_tlv320_dai.cpus->of_node =3D NULL;
+=09if (eukrea_tlv320_dai.platforms->of_node =3D=3D data)
+=09=09eukrea_tlv320_dai.platforms->of_node =3D NULL;
+=09of_node_put(data);
+}
+
+static void eukrea_tlv320_put_codec_node(void *data)
+{
+=09if (eukrea_tlv320_dai.codecs->of_node =3D=3D data)
+=09=09eukrea_tlv320_dai.codecs->of_node =3D NULL;
+=09of_node_put(data);
+}
+
 static int eukrea_tlv320_probe(struct platform_device *pdev)
 {
 =09int ret;
@@ -105,12 +121,22 @@ static int eukrea_tlv320_probe(struct platform_device=
 *pdev)
 =09=09=09ret =3D -ENODEV;
 =09=09=09goto err;
 =09=09}
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09       eukrea_tlv320_put_ssi_node, ssi_np);
+=09=09if (ret)
+=09=09=09goto err;

 =09=09codec_np =3D of_parse_phandle(ssi_np, "codec-handle", 0);
-=09=09if (codec_np)
+=09=09if (codec_np) {
+=09=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09=09       eukrea_tlv320_put_codec_node,
+=09=09=09=09=09=09       codec_np);
+=09=09=09if (ret)
+=09=09=09=09goto err;
 =09=09=09eukrea_tlv320_dai.codecs->of_node =3D codec_np;
-=09=09else
+=09=09} else {
 =09=09=09dev_err(&pdev->dev, "codec-handle node missing or invalid.\n");
+=09=09}

 =09=09ret =3D of_property_read_u32(np, "fsl,mux-int-port", &int_port);
 =09=09if (ret) {
@@ -199,8 +225,6 @@ static int eukrea_tlv320_probe(struct platform_device *=
pdev)
 err:
 =09if (ret)
 =09=09dev_err(&pdev->dev, "snd_soc_register_card failed (%d)\n", ret);
-=09of_node_put(ssi_np);
-
 =09return ret;
 }


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--
2.54.0 (Apple Git-157)


