Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429994;
	b=dnes2JpNvMZEfL+V8IodN6meEjQqW0tD+3My7dzMXyeTrWaT3ewYXizH6vrSaVjbyq1Q
	 DWMcX+oio6OBtLdzAjrndvtFmtZ53+8I/eLsf0xEGqAba+Uem4wofq8pWuPyiPHQkdjLf
	 hWcPS+bJ0d0KyM+4gEpu3u157MhSefcS3joy6Qiy3PVdIUejccYNdzXnazzX2W8w4P84g
	 i4/oYu4WtDXOijd5qkV4+jHJeNL9NUz66cLeCUTJ4cMEnjQsJoA4xicQGoUEsJFqlg0dI
	 Hi7d9LwxypUAe6BrcD3MMM/snxoKW2VTHdzOt8SkMmKFDbINZVqes5EgdkNPViRzSEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429994;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cgb63J+QzAjxo1jPzlMe2BlTUEy16fYOdSyQEWtb26A=;
	b=W06tNuG8BJU/JNODqpEcYJN/M3LSBd/kNRGp4LAzC9iBHp/o9SNqlnCrmwzNM810KBkc
	 dvm4Lo7Gl9yu400WqamWcK2920Cm0A3YbczjBE0YOrYiv+UhB1Wbq28W+cICAdeVX3sFN
	 7tnBFCPnpnvZGrmj8Ir9+gr9ug0scPG9H13HxoVQiFaFEAcnOz3cuv/VbFtlZ5uteq5CU
	 5xjYBgnTv8azeH1LrVsJkG5H8T8TtKFNYSdeb08TYpJpM53jbbkUf4nS+sTmNhJlWYEY4
	 E65l3UyHrch8T6jgszaZP0z9U76YKwPlvpIQH3ytNR10T1ekpfr7lhnqenCr+BUQDJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ad0icyop;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF0C606A320
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF0C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ad0icyop
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429981; x=1797689181;
	bh=cgb63J+QzAjxo1jPzlMe2BlTUEy16fYOdSyQEWtb26A=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ad0icyopjyVJ/bljEibrKHrZ1mQjDljHoYACN/mJTtOpRQY637UGYpMMsVSWvVHFY
	 Z843emDbwWEV0wcdYeIryJ9ugpuYl4I8MYIOUhQfh2mWq9MEb6BOalPEs4wKMWiP/l
	 lSkanZJsNobpPhuQJhzVtguuaurEqXV8oq1S7ZMGkVQMw1HZRADbEaOQ1V/np4d8C9
	 6hRxNtwo8OBVtjI82J9UHosV6f3Vd+wwyOsZb227rqiSn4yzGQ5fUOHC8tDLHmIUeS
	 6BW1UL1bEIrD+4OgrdGaE7qqAWhJUnzPBHOemeZEwizFestXzBjk5nHnmQnF/e9YmX
	 orxNCOBaxDlYA==
Date: Wed, 16 Dec 2026 14:06:16 +0000
To: Daniel Mack <daniel@zonque.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Subject: [PATCH] ASoC: pxa-ssp: Disable clocks when DMA data allocation fails
Message-ID: <-tP-mx594ZzL8JiNBcrqXPnKSoj1edywGcDPuhfqhl5sHYv2ZOzjHfcy5UcqY11X0Y5LVJhKCoiEv4EIwKHB0GOywwyeZRo297u1yQ8TC5w=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 7c7422c687ed0350ae566898fb1dbb03d1cca586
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

PXA SSP startup enables the external clock and may enable the SSP clock
before allocating DMA data. If the allocation fails, both clock enables
can remain held.

Disable the external clock on failure, and disable the SSP clock only when
this startup enabled it. A QEMU KUnit test checks both counts.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 6d3efa40790a ("ASoC: pxa: prepare/unprepare clocks in pxa-ssp")
Fixes: cfe9ee5f2b78 ("ASoC: pxa-ssp: enable and disable extclk if given")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/pxa/pxa-ssp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/soc/pxa/pxa-ssp.c b/sound/soc/pxa/pxa-ssp.c
index 53682c9f2ccc71e83c94577faef3557484ab518b..d777b91ac8314df2cb873b9c849=
b90f717dc3737 100644
--- a/sound/soc/pxa/pxa-ssp.c
+++ b/sound/soc/pxa/pxa-ssp.c
@@ -87,13 +87,19 @@ static int pxa_ssp_startup(struct snd_pcm_substream *su=
bstream,
=20
 =09dma =3D kzalloc_obj(struct snd_dmaengine_dai_dma_data);
 =09if (!dma)
-=09=09return -ENOMEM;
+=09=09goto err_disable_clocks;
 =09dma->chan_name =3D substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK ?
 =09=09"tx" : "rx";
=20
 =09snd_soc_dai_set_dma_data(cpu_dai, substream, dma);
=20
 =09return ret;
+
+err_disable_clocks:
+=09clk_disable_unprepare(priv->extclk);
+=09if (!snd_soc_dai_active(cpu_dai))
+=09=09clk_disable_unprepare(ssp->clk);
+=09return -ENOMEM;
 }
=20
 static void pxa_ssp_shutdown(struct snd_pcm_substream *substream,

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


