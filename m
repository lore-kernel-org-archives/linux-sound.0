Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429824;
	b=LuJQgWNNFGPvpdseZaqcFGZVUxUMrhCvhcQqzhi/XDFZVSUIq/rgXb26poi4iBYdh9hd
	 JJqW56PEfmZCa8wx0HFBpMiElVQXpgni+5P0+3DCI83Dx5xDk4qfC4cLpILDVIrvWxcX2
	 U9KLslfFen7tfXZ3JzBl5VIry8/ijy8Qt2fLDbxWOp88ESOsQoVbn3AcxjxBeDblt4rIR
	 IrwS8JwZsFp5GGvxq1YultzrZ84d26Mp6zbeVQw0aNqD7S4roERMhvjFe2R5abY+WO7Zd
	 OhfJPMybFrC/KXX6ll1k/NQ3pMeuQs/yz7nAq/WjZSYkPk7soLWFYUKdQvusRdJ0R1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429824;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UVl1XszX2nf+KiYkxF3FR/4my5Kjc1xZHyMgrM73bZw=;
	b=qPLiEtUJepRSws0zvvKIkvtB4s91VbaMrxCbC1fA1k02sDGLN5xZbM7T9V5VVwg7Pxv0
	 RY8bteWGrocxbjiqkdpi6IbUt4LxfmkkdlDWcxMSRh1pyMsGK8vwPmGkx9KCGRnj+347b
	 TdmOpL3sbr04VQ+tdiRGNZACQmCBCxCUvyqtdI8PJcEc8ucwPq8ZWwb4vVJERodnJKfS/
	 /caa4oupAFRCMKFse4/ornz/bYEyffJ1gXkTsAbfdITuVDrIhT3DEqwUWn4i2PUz5ylWl
	 bogGPaFO4xITmIJQTS+1Jmujp2LGPz/YltAXtC9kVoQ/8Y6Ct/w44QSo496reubPI7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="euW1D/f9";
	arc=none smtp.remote-ip=109.224.244.31
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch [109.224.244.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6DC606A69E
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6DC606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=euW1D/f9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429811; x=1797689011;
	bh=UVl1XszX2nf+KiYkxF3FR/4my5Kjc1xZHyMgrM73bZw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=euW1D/f9mB9icMQD1RnZDcvB6JMrWtfFbk/rSfbHMFgFp+1D74hcLsrJtBtJQ32VV
	 TsRQUCcA7M/MpvJgrjHucuPWtXjUNwg+n0WCByle6wZybUd6Vd53364JJ6GbOuvNjc
	 3b25Swo27YrYbed1mTDCbVVGrt4afUTXBN57v+AcKkaYtrvpDzsletY4LVN1kNcpb3
	 hLzbGrk77KKcufwNTL455x2LVYQVGqlM8d4D6hu0t4zfTT4KkpgZKRSjdjJSPHFLEs
	 gx5lW5KNZUtsIg9IEzlhjvkEQAwxwvG3EySuyv3P/rMK/fB6U4ecSfM9AmK2yV6gTt
	 s6sGYWtrea55g==
Date: Wed, 16 Dec 2026 14:03:25 +0000
To: Jaroslav Kysela <perex@perex.cz>
From: Minwoo Choi <binast.c@proton.me>
Cc: Takashi Iwai <tiwai@suse.com>, Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>, Dmitry Osipenko <digetx@gmail.com>
Subject: [PATCH] ALSA: hda/tegra: Disable clocks when reset deassertion fails
Message-ID: <V7R_Z9xtc0-D6w4Wq6qi_UnNev_l9tRD8C0QiDmFDOvVD4CSL9laqDXf8jseUrhMquHI-dkcR8BVbh8LPz6vruoeaVEdIXYgkxiuEuxL1rg=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 58bc9463cd5e658cd23fb8e945391a926cc3e79e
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

Tegra HDA runtime resume enables the bulk clocks before deasserting reset.
If reset deassertion fails, resume returns with the clocks still enabled.

Disable the bulk clocks on that error path before returning the original
error. A QEMU KUnit test injects reset failure and checks the clock count.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 87f0e46e7559 ("ALSA: hda/tegra: Reset hardware")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/hda/controllers/tegra.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/hda/controllers/tegra.c b/sound/hda/controllers/tegra.c
index a765307c08f958058ae2e3178fe92a5a419e583f..78cad9f814503cfaae17e83574f=
b440355cf8368 100644
--- a/sound/hda/controllers/tegra.c
+++ b/sound/hda/controllers/tegra.c
@@ -202,8 +202,10 @@ static int hda_tegra_runtime_resume(struct device *dev=
)
 =09=09usleep_range(10, 100);
=20
 =09=09rc =3D reset_control_bulk_deassert(hda->nresets, hda->resets);
-=09=09if (rc)
+=09=09if (rc) {
+=09=09=09clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
 =09=09=09return rc;
+=09=09}
 =09}
=20
 =09return 0;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


