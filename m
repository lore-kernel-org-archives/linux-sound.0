Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430353;
	b=hg4GG50tKxgKinPqqCVi0cTcrwtqRH+zxo1xCusO8l4Er+QzZvMNWQEZIaEFg31mjRKg
	 xz9z4XoiK6gg1EvZMCCDNmv47yslzGYFpoiTJInXi2HSFtMZ1KAHdlnNPmqCGVFD7HC08
	 s4IMRvaQthCXFLJ82frGir95Fu/nEeTUf8TUYXnAJBqAM32xr3mry+HYmy5ncBH+KCVjT
	 MmV76JmPQ5c/atvuxJi22pWUsmqlEHhglaUSUzQXo6j4/YhZ/fGOxPDm6mVr/Y5q7oOlo
	 hiE/brXRm/82ij1jj4WcL8soiIRIuGQBoQIXQee6eCuschW7bEnbX6pHuLeKNDHhQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430353;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7XNvTZGZWD1GLAIarL52ea5NJcKeN8mOexRydULc/BA=;
	b=oEhTv2mberp3dzLPqBcWcpR5ls7ibBdE9lkUrcn2WjfAdC2VIf6WlUS51RqgGb+9ayIF
	 IUSXdM7rxqxk6EoUyYTvzT0mCGU6iDVnLl0DlsjHIgClY7ntQZu1nyEmPpw7AzpdZlZ2+
	 pRWZNyNExBKpKgpYhsPqJfQ1XZiNfPBW50RzccySFrnLx4VAhoQ773688tV2to4UrDgB6
	 RDRDio6ySpwsiv/EPprSwvz352oa6T52dB61pdjYP6Zz+IEukCLe4P+RRGmwXQ3fqtLb9
	 kh+ibskCw+zPLW3cLQh/7Nouz9oWGP0EJ1bxZSul+XPj03pp8HwNiqMYA1Fwo+QV+1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=t78ShjTd;
	arc=none smtp.remote-ip=109.224.244.31
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch [109.224.244.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73666606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73666606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=t78ShjTd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797430340; x=1797689540;
	bh=7XNvTZGZWD1GLAIarL52ea5NJcKeN8mOexRydULc/BA=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=t78ShjTdPBYUDlWJ+A4EVVAqyIxxlFpBjaz4WoxSawYjrR4XdDK7atcrfkUjILLeZ
	 qm3gwijmr6yvLEl2B4fBoQgH7TOrOB1vbpvo6hsHjMtNMxqMYZAoHZwprs3img1cCz
	 awEXzvxuSapsFbMU2DiTdkfxBiei5G16hH0AFu9NjQ8DLKcwnVVSr6P4i1zilJmy8k
	 y4ozesqJvCH/5OwdgXdoHghjW2bHnX3PDUcLBoACH8SbXVxVWsCLlxxVqgS0hK7Lml
	 qEpBq/ymqT3FCnuF4MnmQo+KTnQUTUBPxkYpnKfxL2W28XoXhkd6L5s/M9q8D/dMwq
	 i4+0L++7Ae/Aw==
Date: Wed, 16 Dec 2026 14:02:07 +0000
To: Cezary Rojewski <cezary.rojewski@intel.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Liam Girdwood <liam.r.girdwood@linux.intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, Bard Liao <yung-chuan.liao@linux.intel.com>, Kai Vehmanen <kai.vehmanen@linux.intel.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Xun Zhang <xun2.zhang@intel.com>
Subject: [PATCH] ASoC: Intel: sof_rt5682: Disable legacy MCLK on probe failure and removal
Message-ID: <IFJBvVwthSD2duJ4uESlYUmf7s3AEO2KDPy4zorlQUsQi53N93G0N9Z_6LP2i5FOfe3vHXXBqedeSvjH8AVv4sYEfO6U7gxKoWZ39RNlchc=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 6ba4131643c9449605abd44bcc8636938996a142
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

On the Bay Trail legacy path, probe enables MCLK before creating the sound
card. A later failure or device removal does not drop that clock enable
reference.

Register a managed clock disable action immediately after the enable. It
runs after card teardown on removal. A QEMU KUnit test checks the failure
path.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 1eed6bc03f54 ("ASoC: Intel: sof-rt5682: add MCLK support for BYT pla=
tform")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/intel/boards/sof_rt5682.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/intel/boards/sof_rt5682.c b/sound/soc/intel/boards/s=
of_rt5682.c
index 88cf5c0ab2e3e130f876e0503c6490b0a928095b..ab71e02cc7237001edb7afc24f7=
10e166266469a 100644
--- a/sound/soc/intel/boards/sof_rt5682.c
+++ b/sound/soc/intel/boards/sof_rt5682.c
@@ -640,6 +640,11 @@ sof_card_dai_links_create(struct device *dev, struct s=
nd_soc_card *card,
 =09=09=09=09=09SOF_LINK_NONE,       \
 =09=09=09=09=09SOF_LINK_NONE)
=20
+static void sof_rt5682_disable_mclk(void *data)
+{
+=09clk_disable_unprepare(data);
+}
+
 static int sof_audio_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_acpi_mach *mach =3D pdev->dev.platform_data;
@@ -742,6 +747,12 @@ static int sof_audio_probe(struct platform_device *pde=
v)
 =09=09=09=09=09"could not configure MCLK state");
 =09=09=09=09return ret;
 =09=09=09}
+
+=09=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09=09sof_rt5682_disable_mclk,
+=09=09=09=09=09=09ctx->rt5682.mclk);
+=09=09=09if (ret)
+=09=09=09=09return ret;
 =09=09}
 =09}
=20

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


