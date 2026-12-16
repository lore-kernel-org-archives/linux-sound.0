Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429773;
	b=J5itm6fwSYyM1iKKpkXebSGqsbVHz6YJp2q8H9jM61bhw/lEHwZm7eZ97bC2NNFUb0nU
	 KvTTVvKzsk5yIofbG2mLdFXyGvdE8Oqf/QRdCtxfayaiJUJ6Tnu1Z3ybZvxu17QEPygc0
	 JrGYU5exVgVc2KU+rVs5SpD5u/X5MW+dp2QffeeuXcP7v3iVph3iYHJ41VPxd5yy3+wCB
	 YHekpcBslDU8ShKQpbXfjbn1cZfI3Q5/r15mg4QM/19HkzqyjjD+okzvFUXvRkwbhMp5M
	 cFSQ+eRnyOQg0h8BscPVetnAPVEtDDm+srFrAYROydHn4IBIK6+pe0GG0Fgm81XLRpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429773;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sZUJ8mCDX5FQL82jkberXSu1LkuzaHOr5UUxlsxr/XI=;
	b=S1mkh1la46844ERW7Iyg19QWCToOHFOwUh3+LY35Kx1+eQcOmPw7psnFfVEf6XX/wHJK
	 ypcu6h5bI3yVqKSwi6eG/FU1VM1VBFMBCVdqJAsPtmggSDTEXXyQ28sO6D/yxekm39BYf
	 vvSJek5mf01lO53BWw4eYmGgcw5UgZDkXYPkVqxaJapUSRnBv0G/Ak4kezwLrOwxvy3D6
	 ODuJ9cLcjMa7Jov5uDb2xOPWi5Zd7T4D0h9u0SwkOGGoSDupnf03Jr5o4nlVl/PKbRPYN
	 4ubqulqImmjbDwYf733nDNkMR9JjCsClrciwvih1w9BoeJbrePdRk1p3ETLzBFAHbug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Mhg+XpBt;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4848606A332
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4848606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Mhg+XpBt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429770; x=1797688970;
	bh=sZUJ8mCDX5FQL82jkberXSu1LkuzaHOr5UUxlsxr/XI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Mhg+XpBtLiiaPYYmBUGDwDl2hi/XmAdTBTCoqwkOAEVxfA74E7WrYa3WYyhwmYHg8
	 BtSU+sU1jRwjtS6iXja8aM4s3KZFzEZWAJBWhJGhFo3pSGfQM4ZSAeg1z2UXywei3+
	 whF/ypAarpjlDZQKk578tk8jQdbxmxP5VqnJr+FamNrIxNReUFfAJr+Ya+DtU9Myxo
	 QDUdHSGhH1hI/O71VPFYIDaly2GN6jJkipsWXQ2UJPSKyw5NN9CmcRfZGPnftrPAY0
	 VM0/x8cRO3gIJJbwM6UcIQf1ScGuzDavaBDpk4KKwrbjGEtTi5Jet/B+du+X7D0meT
	 WGrT+datcGVjQ==
Date: Wed, 16 Dec 2026 14:02:44 +0000
To: Cezary Rojewski <cezary.rojewski@intel.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Liam Girdwood <liam.r.girdwood@linux.intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, Bard Liao <yung-chuan.liao@linux.intel.com>, Kai Vehmanen <kai.vehmanen@linux.intel.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Hans de Goede <hansg@kernel.org>
Subject: [PATCH] ASoC: Intel: cht_bsw_max98090_ti: Disable MCLK on card registration failure
Message-ID: <jdmrsOjLvpn3f6qtRogczuseMg-d4tr1Fn-5svTUSF3WNXWY7JtFydSm6sZ4mhesf_bSkmiUBRzqUny13lvq8tae8dcEIwoHkGZb22Wx1ss=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: f7bc1a5ec0c0a0155d30d4abecafdc6fe7cb3cfc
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

The Cherry Trail MAX98090 machine driver enables MCLK for a quirk before
registering the sound card. If registration fails, the existing remove
callback is not run and the clock remains enabled.

Disable MCLK on registration failure for that quirk. The existing remove
callback continues to handle successful registration. A QEMU KUnit test
checks the failure count.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 4bcdec39c454 ("ASoC: Intel: cht_bsw_max98090_ti: Enable codec clock =
once and keep it enabled")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/intel/boards/cht_bsw_max98090_ti.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/intel/boards/cht_bsw_max98090_ti.c b/sound/soc/intel=
/boards/cht_bsw_max98090_ti.c
index 0a4d3e3c5e90ebf72a813736db96502992c3f8e8..6efd566b0f64102ae7e8d13b6d1=
b76bd81820d3a 100644
--- a/sound/soc/intel/boards/cht_bsw_max98090_ti.c
+++ b/sound/soc/intel/boards/cht_bsw_max98090_ti.c
@@ -612,6 +612,8 @@ static int snd_cht_mc_probe(struct platform_device *pde=
v)
 =09if (ret_val) {
 =09=09dev_err(dev,
 =09=09=09"snd_soc_register_card failed %d\n", ret_val);
+=09=09if (drv->quirks & QUIRK_PMC_PLT_CLK_0)
+=09=09=09clk_disable_unprepare(drv->mclk);
 =09=09return ret_val;
 =09}
 =09platform_set_drvdata(pdev, &snd_soc_card_cht);

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


