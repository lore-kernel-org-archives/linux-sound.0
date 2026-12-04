Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648136;
	b=xvhWDCZFYoXb33UPqbegtT21llIM3UTJ1yF9BhzcnSYc19VZeNUI5pkPSQFte1QiVqjS
	 4FNOotJv/FX0GL3RDiWRPtVfOl8EQqU4eWKh/BNiudfHoYM+u+sgOULPvbLw8vIeiru2U
	 mAyD0GjpnnBzrqawVXMlYXSebTObTSUgPR8hfYr1+VaAX46t4fymKLH6/QxNA8MLlh7qq
	 npgM3FiwgT4nG9MMVUE15hutQjRIdKKezIMtWESLVF/HgvqhuA4M0OHn57WhMXK83aT39
	 7nukhdqnvMRW/1iXUfWAnt2UObyntGVkt+vZZoCjjC3UdynxuRhYBIO0q3Uc9/PpJRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648136;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aRbtAu+JPezrP05JjUNZ8CFyVDlneX8/Y7Snps2lfF0=;
	b=0J+nXu9x7PfzWWCVy9dJreqQyP/U2M8Cqe10m9lLqwIxzFggh5qk2kH3ECZMfG2BL7OX
	 oOHFLzlF8w9DcZhr/rSI6AlMO3q/z3WhZhY/2cv3G2pgGx1YT1Olf1Tw/ZYTcS6B8PdJA
	 VvgoQjhI4ZHZxm5BdH4YKlfsNeXaqrTfVY8R1llkMQeHxfCMHVuaYNbvNIeo34QVWO9Xo
	 1B6S4aBjN24PoqepgkiyUAvLt3ysUe6xtIFHY7CKMyziiOI8oqmhZGiaSNvIwk7HR7Fco
	 dgkKb/1GA6OI9SiDB5XUO9xww+PqMJr2flGUpwipjBhwnL9UQzfsCtfS6g/qdHcAD9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je98p0cH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A3F606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je98p0cH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FAE1F00936;
	Mon,  7 Dec 2026 12:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648136;
	bh=aRbtAu+JPezrP05JjUNZ8CFyVDlneX8/Y7Snps2lfF0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Je98p0cH23L/uxrRmv8DT5syuUzx8WQvKVvzwpInGmeikQPfLdLWpoi1RwjJWiDHQ
	 aQFcytdadT05GAGkJ8p7szQR9qIIT4fIpF05QnmkyNYOBqEjba4mBjjkc/HyY3KOpg
	 oxBdm08mTCDdTyK2oIAdhbmzFDYlnJjoffrZCrDxomYdFOPm97F2v2Jkfx+eTLmkrT
	 Ne9BdRTbmWwHPNOC6AnsO+BA/aWpys2GII1rAQBaGka+1c31Oa+9CK6idHrNnKpOwt
	 4PlROv0Q5CGRSwrVNVwVboDwEGwlY+iXcFkwInaW0hCH46u693N6PHHYOdgfuU5uOr
	 jKWJiTt4kqLcw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Cosmin-Gabriel Samoila <cosmin.samoila@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261130102711.1855818-1-shengjiu.wang@oss.nxp.com>
References: <20261130102711.1855818-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_easrc: select prefilter stage when restoring
 coefficients
Message-Id: <179640985353.164407.7304575056228496509.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:44:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1165; i=broonie@kernel.org;
 h=from:subject:message-id; bh=sajFhBJQs2ySUkQshs8blRmc13wlZOO4b01DyfbfFNM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1hyZuEPi+KNFR3/4C0t9T4//Yu3XOPdnju+eY8zZ0
 9y2zxQw6ShlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEJjszMszarzK/ZqPr+SzR
 ey72fMrXPq5LVYv74By8wMHZ6/1PyaMM/6yblv9ZFL92Y3FDlpgUe0tpxXzX8mv9eiq1WZJL9b4
 7MAIA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 18:27:11 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_easrc: select prefilter stage when restoring coefficients

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_easrc: select prefilter stage when restoring coefficients
      https://git.kernel.org/broonie/sound/c/4be7e6b1c5da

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

