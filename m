Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902607;
	b=2O591RxJf5v9d3r7tmAbRV9tb7hIcjo2Q5Tono9qddAD6MAIB/SGkM1gqdtiLi1SIjO9
	 AStmBeRjQP2GXhs/vgWiXSwEv3pjaGA1+6fWB1+l8VYj3zJxOCRpE6I4uxBwF9BCPXfYw
	 tgV9/9vBpmi7RnLDOxq7KXfwkVXZ6M8NJNbDeLXLDJD7kiNkVgRCr1c/+R9rL+6r/YNoD
	 aCVtMs9dr6uThrP5rlq8a6PQCUCBIbhC0mvyKVCYwLDO/6QJzzRrBaISEcWEW2gStj7LU
	 67z8om0kvFDIOewvdBDuDC/h1op9RksSS+XA7Nrrqf+H+EJZI8zlpDbAsxk03M498VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902607;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=D/loiDVQ8oaElf0ZEUPeJ3Mf/J9vnzKUHcZHqdsIhNc=;
	b=dwJKGa7inGQ3wyyaJn2mpISlLXfVE963uvILp4tJ85hdUP6/+60k0C880Dz/eRRj6cd0
	 Wes7ux0yZMLbMPiypBkifZea19KmyCDJY39+vJ7QvGthxff+cz8TxtwbNt3JIxTMzcM6A
	 /V/aVuL3iZY/UnkSRxAesr95+cJ9uvT7NyqW+o3WqtjdFz2AQtgfJX154DDID83PpwJtk
	 5BpPyB8048dd9akSLRWmzhsFAulKu6dszNK1Ite9Rwdo0QKZoQmbEXc4HDQ5tiweoGZZS
	 vjEAHN3ttzie4w89TPYhesno9c52QGXXv5LFm0yR9FkY25g0+VDnYrdhjT2/NAYtYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/y89skj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EE4606A33E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/y89skj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B4B1F00A04;
	Thu, 10 Dec 2026 11:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902607;
	bh=D/loiDVQ8oaElf0ZEUPeJ3Mf/J9vnzKUHcZHqdsIhNc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=A/y89skjPN3PVfRIGTZ5QKCO+srxyMJCeksyDw/cqPM4DcZeJuxFpfdPabRLyQph1
	 PGYYzYyJMRrJDVFBaPtxlKmi8QuxwnFHwHWF3Ylk1pz76VxO8HCTHQWNSExwHExmcH
	 pemfA5mjylokR6Brv3/scI0Lee+qJiYdPPIiO+VLrA01YXE93NOkPJBt8RaKrAQBVt
	 PeR0h9Q3IlVxU5UJE8WlTmcO2VBLujsx3iA9jZhMdjZoW0mbOzZjtdpNIkS6hPcPXt
	 sbIYzIq3o5GsZrKDif1LcLmQo7WYJ14PgF2/uOI0pUm5jOeVjiBEHfQvnayLh8L8zJ
	 HheYR1T4SiGpw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261203031044.2079126-1-shengjiu.wang@oss.nxp.com>
References: <20261203031044.2079126-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: check interrupt status read errors
Message-Id: <179685731868.65207.5458127005660147510.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:01:58 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=jRH02JYkdpu727VL7q5K4/EL5SwEC2gzcmXrix8aAJc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl+k6nWtq6HzvEU+x2snbeiaLa9pNWh3fcvDVTIfntS
 t5jCU62HaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIcjAjw3+dB9xeW8ucnCfx
 nlzjebetSlSiU2Fv6I2VAgde27/wNmL4H/Niz53+rs6gJPmO7rC5VZuqdc5zefk+n/OCi1fKx9i
 QAwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 11:10:44 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: check interrupt status read errors

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: check interrupt status read errors
      https://git.kernel.org/broonie/sound/c/96672158b759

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

