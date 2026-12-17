Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988305;
	b=G7k8c9zp4jIcH1CTi/NeB43kd30MGVeAFbgtBv8ryyly4+WoyWVlrank0h9ZeJNB/X/W
	 CY/10po1jDyloGlHjj7/IloYb84vwahIFmy7rYMiQ1VnMm6oYHbE3Jvzdrk1YcacdZ6v2
	 yj8wYCbZC3j/MbxWeM1RUadlHx4i2mX77V5NGHpozxRUeJdlUEGiOnRtUvBSM6X+0OrES
	 BGNduiIYB8NLMMrOj1v9P++fnFjT5p2XVP2WP0D1lS+H6KE13ep/EJ4ZL8akNoS6bmJaY
	 DgaYDLPBz5EVT6y4k8QZ/rWIvpeGAjiNwc8gxPboyB+mPyaifc5bAro5pFJxPLVXXxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988305;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=jBnD+2gx+/BpaXLaRHLioT+vNTX5jogmUEu5x7KNRX4=;
	b=pT3mAPle6lC/lvBGtrBJYlU9K2oYJSa4L4U6x3vqY0+qbDaFOH38HjnuI9zZawEtcA/3
	 cY4Gulao/EP/eEKos9eSG+QTraaQK2aScaTVplthk+J+voZJ9ZRa6gRxXCLuHQqfFBHNq
	 8bvMiE74nC4KJ4u6g9mjEWz77E8uh2IFOnIIsMNS1YcrsaMjICvT55U2j74YOhbf4Q/6a
	 JIHrahWeXVNgVWcyCwTWZoxXLSOyu2fgTsYG1FFshz4gL/iRl+0evsfX54SLQY/wqXJIv
	 SPFwkRMmjobXWO0paufnq/6zSeCWpOd/lb/2FLKooxxrUrMiN32PUJSjQzadPKilSNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtuqYmgc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFAB606A33B
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 01:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtuqYmgc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2CB1F000D9;
	Wed, 23 Dec 2026 01:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988305;
	bh=jBnD+2gx+/BpaXLaRHLioT+vNTX5jogmUEu5x7KNRX4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PtuqYmgcpI5Mo+ZykgnFVE3AJprGSVeLkFI0gjXQPOTqxN1fZUBcuTE8bb0VcJZzZ
	 O5ogUr8Be8ki0gYjgz5OPJUd+tc/i2sKCKQtbP60/mIfwNbraeYn3xAyECwzg3rHNH
	 EjzrpYPaFEMxYCD40iYAlqaNrJot5PVyxdylyeRlXdDHLb+BwuS2w9mXaKcXyLeZVa
	 MKn4FmjMXXfr+V2nVyLs2XerJyAnNXCAx8ZKPQIl3iJiqm/OTfSeB6QqpEIYr2kMsY
	 tSmva7M4zhFOkkzUhoSxN/WSafU7BQ7+ArlckBrlpKa2O0/68zMs6G7/v5dapgdrTy
	 8WdkPY14vVUaw==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id DF03A3AC631F;
	Wed, 23 Dec 2026 01:11:43 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Minwoo Choi <binast.c@proton.me>
Cc: Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 linux-sound@vger.kernel.org, Hans de Goede <hansg@kernel.org>
In-Reply-To: <jdmrsOjLvpn3f6qtRogczuseMg-d4tr1Fn-5svTUSF3WNXWY7JtFydSm6sZ4mhesf_bSkmiUBRzqUny13lvq8tae8dcEIwoHkGZb22Wx1ss=@proton.me>
References: <jdmrsOjLvpn3f6qtRogczuseMg-d4tr1Fn-5svTUSF3WNXWY7JtFydSm6sZ4mhesf_bSkmiUBRzqUny13lvq8tae8dcEIwoHkGZb22Wx1ss=@proton.me>
Subject: Re: [PATCH] ASoC: Intel: cht_bsw_max98090_ti: Disable MCLK on card
 registration failure
Message-Id: <179752977592.285774.6765196590666270606.b4-ty@b4>
Date: Thu, 17 Dec 2026 17:49:35 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1167; i=broonie@kernel.org;
 h=from:subject:message-id; bh=rDvrQDtVc8MHpgjr6+0VUoanKh1zsE3WTmu+3/dIZPI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK15c9L8pXYTp2la5JsFpuTaPJQX1xRsdN06b4dp44db
 1EQidfsKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwEQUkxj+R5XeqJJaLDItYaNs
 0LkgmUNPoypjzk7lCLredEyFU6k2keGfiTAr/99KZVHzTTcTWcRWnNrhtcZQOVLp7V3/57tP6F7
 kBwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 16 Dec 2026 14:02:44 +0000, Minwoo Choi wrote:
> ASoC: Intel: cht_bsw_max98090_ti: Disable MCLK on card registration failure

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: Intel: cht_bsw_max98090_ti: Disable MCLK on card registration failure
      https://git.kernel.org/broonie/sound/c/3b7a6f2845d7

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

