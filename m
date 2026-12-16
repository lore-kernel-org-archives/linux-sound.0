Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430083;
	b=NeUjSf2E8QI5uBjpDtsyjsomOaSYvjR3M2LBSsWtqXmhtQzuk7ZtG6yLXqB9VBGEwODX
	 /9SPbWno5Nz29TViNkiAtumuRUAthX0GFMhUUMZWLbBSoWRS8fSDa+WzKNPc/pSN6gK4s
	 XUDQd/hA65rHvGEhcr3ZasvSzRy37d1u5pyb12YKNMTXHjimbw9uI99oRIbJ5qfy/pMIB
	 u9CIoOTRJfnbSMmArTthMA77IVq8KvsaWGCU/7wMAfFEGUPeq/Zs7wl0LZxM8wwRY5fMU
	 icnahqFPA0r6KQb5G+eggLOMZX2LnTdi4Zhzm3rTYiH0Y3wOMW+POdoV6IyVcFakKnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430083;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RA3x40LBS6azmSeYeiv7YPxQNGCLZlKXSEEGbPphYfc=;
	b=LuRRP5bB5wzO8gr9ImoQcZJw6vINq+vyKgxHRAsZbDmp66FP6QDX5z1jKQx6TNI1QVuq
	 hwtKVVgnn3Ume2OTAibeXRZ3ZLTvMCUm6qC60kKBhhbl29aR7wEulGVqzDcfUdV58mt0+
	 i3qlo57nUYm53yD5+xG4lm5Tju8Kt530cndF5ABnB/NFgWzQZk9n9uQRWlvjIOq8XuQnX
	 h/YWDQBc+wKxXtr3+1M8q6u9bQjrf6EOyeEUOtX3iA6DWRiPgw3b/TKuEDViXgSEPkW2L
	 CaQHcdyGOKuzNE1sRzALEWVlS/rM8q3ekO9TCSoY2R33GTEuNBH6f8AETb3ICH/1eug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=lqDEXWZY;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF95606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=lqDEXWZY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797430071; x=1797689271;
	bh=RA3x40LBS6azmSeYeiv7YPxQNGCLZlKXSEEGbPphYfc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lqDEXWZYGtccVxXTLk2hJ0wjbssNjGCb1i8kqC4011goJh2jEzQb7GPEt7waAv9aF
	 3jGwrzQY2cP8s9w1X/Fjwyh2B95AuIGtM2Sy1pFManc20Bil+qAsFRUJb66rvadbtW
	 QsgOTw2CGL8ehER3DTTv71KoSNhAsaZu9V3oBCmeOaivmB+ldbT5HgJUtXSk/vBmvR
	 M5ExXiOnsC6byk4vkBpAEvml+3OvxOEwBdVxjDpEsALTq8xbsN2JKIbKgsQX5mofJ7
	 tJsPUPlXaiRElP0IqqwnQOd2CUu2ghnmlW9LoSJh93IjvLoK/tvAMuFs+RgqDQyuGF
	 /ML6fuiHz2CtQ==
Date: Wed, 16 Dec 2026 13:57:38 +0000
To: Mark Brown <broonie@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Subject: [PATCH] ASoC: simple-card: Drop DAI node reference on parse errors
Message-ID: <EHdBEyxKa2rpBZZTqht-dKm0djB-_ntxMEMakyEgkqW-wwZEiw9BWGYxG8rLS6ADBRwX8yb6PkfC0k4OZ8BOSxMdVggvkU6Dgyla3pTEHlQ=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 64343e198621998c52f2fd165519d57906d8a157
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

After parsing a DAI phandle, simple_parse_dai() can return on a deferred
DAI lookup or a DAI argument copy error without releasing args.np.

Route errors after a successful phandle parse through a common node put.
Keep the reference on success for the DAI link. A QEMU KUnit test covers
the deferred lookup.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/generic/simple-card.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/soc/generic/simple-card.c b/sound/soc/generic/simple-car=
d.c
index a033ab6e23776ddedf44e2da1c71e57d78653da3..cb3f09e27881a2b755fe9ed2dd4=
03c54bee445a3 100644
--- a/sound/soc/generic/simple-card.c
+++ b/sound/soc/generic/simple-card.c
@@ -84,7 +84,7 @@ static int simple_parse_dai(struct simple_util_priv *priv=
,
 =09 */
 =09ret =3D of_parse_phandle_with_args(node, DAI, CELL, 0, &args);
 =09if (ret)
-=09=09goto end;
+=09=09return simple_ret(priv, ret);
=20
 =09/*
 =09 * Try to find from DAI args
@@ -107,10 +107,8 @@ static int simple_parse_dai(struct simple_util_priv *p=
riv,
 =09=09=09fallback_dai_name =3D devm_kstrdup_const(dev, fallback_dai_name,
 =09=09=09=09=09=09=09       GFP_KERNEL);
 =09=09=09ret =3D -ENOMEM;
-=09=09=09if (!fallback_dai_name) {
-=09=09=09=09of_node_put(resolved_dlc.of_node);
+=09=09=09if (!fallback_dai_name)
 =09=09=09=09goto end;
-=09=09=09}
 =09=09}
=20
 =09=09dlc->of_node =3D resolved_dlc.of_node;
@@ -122,6 +120,8 @@ static int simple_parse_dai(struct simple_util_priv *pr=
iv,
 =09=09*is_single_link =3D !args.args_count;
 =09ret =3D 0;
 end:
+=09if (ret < 0)
+=09=09of_node_put(args.np);
 =09return simple_ret(priv, ret);
 }
=20

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


