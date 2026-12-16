Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429314;
	b=VJ33RFJmCZdKjJaJ5Kpm7gJ3yqr/JgX7hZIKoESgC02toNg2RfuuNv0U2MU3GZLKsucW
	 isRiM/N9Sw/KwT6JPma0e9zJikQoHmxBAEd32tIRjJWGnrIrY7ktM8rQ4D8NUpTGYZDzp
	 IWvuNvWV5nqUySCpcFUqnijv3PJCP3HC/hPg27kRZBAGlH/Ey56JsoFXGcexbjmik5VSW
	 hCIwY7HJcb4/6fqqnt9Exq5911DodfWL9ChleZ+dY+zdrRhwx3lhGJI47B26IPV07utpA
	 2Owma3CWJY5zLVHk6kmTKJYBSHOYin+KiPuPKfxO+xL/35wo7ilcYMqoMU68CyH2iMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429314;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SHo9kceY9pPw4hC3N+usapnI6K0sGNCnAqMT5JDUPAo=;
	b=r1r0N2s9ege9eBi5cA9yslWP1dLpDSg6F6w3dQKwWkKq++X8J7lKEqI6heDGJYTqFmXi
	 pe/FP6PJ3FDQZ/nLQJGU2FCHKqp/m/+/BRNQAlG/DlqF4vopHdPdltJf9OA/Oo/RABXBp
	 NZL11PKz8J4PnDNDTVR56+c9/AUkqQwOZt2POJHTk+WSVgeo8Cy1OHEqK/825/YkAyx8v
	 1SYiS//HFEG+V+ZOsv07J7Lr7SC7YfzLITlXsUbXAkfIwQCvwaPjYKYnM7uoWpaEs3zQp
	 wytJGz62DHRdg09mr8DVcanMnIOzwvAQFaFCwO83FxI4x7/V3ZKQR+PQz0iMO0ReJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FRQskIw3;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823AE606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 13:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FRQskIw3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429311; x=1797688511;
	bh=SHo9kceY9pPw4hC3N+usapnI6K0sGNCnAqMT5JDUPAo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=FRQskIw3MBR5LPs2eSOZBZ+N/a6zqULsl42FeOkcvVou6zy+I2xpNLep2V2r2gF5u
	 wdStdyAhJiXQKGznS7WZH5LH8PVpQOJmiHBpptMkKwtZiRijRKw7jsC4vfE5KM+pWq
	 MuihuUwlJhxIgoyHI+J0lUoAlqEvrCRvzF1eHDFT2buOU3yNCDjM+9/T66qU8t6E07
	 XlLm/wsTNZ1nqm6bsn2BpGRnm9S7cqunK73Qucl/1NJJ5C34/S9mLgPNQkH8LrxfWk
	 Aj+A9dR7HSWKYvEHvm2x5qgBkLi/Oq4qvpvvAIeNN50bDbB2CMlHv78Ywmt27QztDm
	 /EAcJF22tUj8w==
Date: Wed, 16 Dec 2026 13:55:06 +0000
To: Sylwester Nawrocki <s.nawrocki@samsung.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH] ASoC: samsung: tm2: Drop the HDMI DAI phandle reference
Message-ID: <M2-jXgmoiO7oyxJKIml3mhxIpKrmY9o12WJ5Ssm_i_1asA9JZROxeM7UQRHUAOhIPBGMl1-RZk2fXPPFjkSkBVsBU7IWlc2g8lZfbo7q89k=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 4402d54bfe337a059d2d3b8cf0fe29e4b967ace6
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

The optional HDMI path parses audio-codec into an of_phandle_args,
then uses it only to resolve the DAI name. Its args.np reference is
never released, on either success or DAI-name lookup failure.

Put the node immediately after the lookup so both paths release it.

An x86_64 QEMU KUnit test exercised both paths. The node put count
changed from zero to one in each case.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 8d1513cef51a ("ASoC: samsung: Add support for HDMI audio on TM2 boar=
d")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/samsung/tm2_wm5110.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/samsung/tm2_wm5110.c b/sound/soc/samsung/tm2_wm5110.=
c
index 076c8bfc119ce2570f13106b07ebd006f2e66320..7b28d666fad489bd3a050376562=
1265f666f7a00 100644
--- a/sound/soc/samsung/tm2_wm5110.c
+++ b/sound/soc/samsung/tm2_wm5110.c
@@ -597,6 +597,7 @@ static int tm2_probe(struct platform_device *pdev)
 =09=09}
=20
 =09=09ret =3D snd_soc_get_dai_name(&args, &card->dai_link[i].codecs->dai_n=
ame);
+=09=09of_node_put(args.np);
 =09=09if (ret) {
 =09=09=09dev_err(dev, "Unable to get codec_dai_name\n");
 =09=09=09goto dai_node_put;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


