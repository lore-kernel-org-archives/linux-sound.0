Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328697;
	b=TqTxhrH/6ebHH6igenk0LurDFzAla7bk6Bxs/7ii8BSxYUhM1DcOgfGfNx82A6eyYr7V
	 tfVEkpwAG4Fqtdnrj6pMCHQwgqQtydzE+qE4csfei90Wq61F3qvSEwdokpFkk3w0Rg8ZB
	 25Aq59chkxl59HR5A4UMOs7+z+3CkLhvATy5dQQQTKIUVnz4kgpU5MttstZ6bDrlcdopB
	 ZEa65haCjbkkxwxSr+7k5uUqpUUhcmFjrTypBQ3laXC1YYILEcAaZL9JgQuQm4AuwHjof
	 smm92G4sBkJPihwpJ9NDyEv+GfkSL+OcNSAXYK7P3RfmAkrJM1J73nwZwb4YbPK3bNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328697;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g3oTfU4ugaDu9u+GQszdDxi0ZJ3gCcHOVLll4+lsV94=;
	b=hI2KXcW6mdXtR8oPUJH5bLYnW54dRPgKDnAzt6tJw58sZp0VdeHWkn1xx7i9GB66LxwA
	 0wpLeDcLziZLdObTKIhvXVo/6U/Znj5YN7ghKkIM503af/FgsiLCxN0qx32swuFIr4+Dj
	 uJ/iMhToB5APTGypAROqVlThtXRDB2T+ofwiuOAeNQA+7/wzMQ7wHN6WTx36gI+d71ssm
	 Fr8C24hs4UA/0TR0mzn1BDxYyxhl35UZqIzev0P3F/Lvx5xgnituWD5wvKqO8li1w3wIZ
	 pO6MeBBOBskG6rVo7s1wx7FFdZk1tSOGUk12zjH1iqSBzKtX0x1FBkKSoyyFb+NIlCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGqxHWr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E43606A32F
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 20:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGqxHWr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71D861F000CE;
	Thu,  3 Dec 2026 20:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328697;
	bh=g3oTfU4ugaDu9u+GQszdDxi0ZJ3gCcHOVLll4+lsV94=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZGqxHWr6kQ3QvspXT5I7VSZfVifLzZDtSehHvPiRBljp6vZ51m9oPjmOlrPpcc+ih
	 6zv12g9ZY3hCwRM0+6R6yeDk9NvLaQabttbKSXPDWvZyYKnhRUxC3k3s5rVpm1rYp2
	 ytJcPxa17q3C3n0S6JVyvt6zWEv7vdLh1iGRz7dBrWDFMpFQ2OXdVEL/tl5IYN73s+
	 dj/KXBYCW4N/mnCGIq259NTcEoabubQoRtaxiUR3+R9OhXZmtTlpXKqnS9s8dFoMR+
	 ZEQTXoPBt5qe1U4+MZupjDg6syqMAcyWwdNKDJ9jPHuetKOkdqI7zJZY+ErB7rw6i1
	 Qq/ZCaqjalbiw==
From: Mark Brown <broonie@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ricard Wanderlof <ricardw@axis.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261129-s2p-v05-v1-1-9a3802a163ee@mbzuai.ac.ae>
References: <20261129-s2p-v05-v1-1-9a3802a163ee@mbzuai.ac.ae>
Subject: Re: [PATCH] ASoC: codecs: tlv320adc3xxx: Add the GPIO chip with
 devres
Message-Id: <179631869467.72655.13478892438054154724.b4-ty@b4>
Date: Thu, 03 Dec 2026 17:24:54 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=broonie@kernel.org;
 h=from:subject:message-id; bh=gwP0amYTKhrRKGsdbZ+6c33gTFH6po0B3dY+aCn7OgA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFz3zW2vUldUNbo5t9zR+NR64Vna9/d2/e/O2i43WrG
 zvET7i6d5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiN84xMvx6I1KtcU9/99Ls
 HwJrXr3h+/9kjYLpDnmj94/cXr5gOe/KyLD+dGDH0kO3LtjNOTzvLPOszqkhBn7N+T7WQqxfr4U
 5KHIBAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 29 Nov 2026 11:29:10 +0400, Arina Kharlamova wrote:
> ASoC: codecs: tlv320adc3xxx: Add the GPIO chip with devres

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: codecs: tlv320adc3xxx: Add the GPIO chip with devres
      https://git.kernel.org/broonie/sound/c/82956c311b59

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

