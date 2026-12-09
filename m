Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917127;
	b=rM8c1r/QKdAF6/bZ3lAIohaROsW3ZS+Bjvt9u1LbPmgPlYVHXJEJwbrS4BtWLQ/R6JlH
	 AZts//P6CPgUPIVWSTObvFc5ZVhNhkxWnogZA579dW8LvFvevDAA6l8ZLh85H+qcTj97B
	 eTeSx71AoxfSHH5snsFsgeUtHxvOpK7W2e4oyx81w1FQwK8DBCa01Ojy2UBNxDMpVxiLL
	 DAzCLQEn14jyaJlp7/23SrR48JSD6o1CJX6jRrqsiWFAX0NEvDia+rZGE8gFNZD4KZ4qZ
	 dyiGtcyZVIfRdc6Is+2WxPV8/jJj4T/eGEIcAMmEYSiBxueajN1H3iw4HiCaYD14/Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917127;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=y9YT8RZzY4/opVV99PEiZEyfSKQr3Hzc0IfDo+S/8TM=;
	b=f9W98NG1iUSyWY6WVkplnkXPQWumsxJIcU3T83SV9tD55vibkaevs3z26Ysr/GCSCe4u
	 88Ntm7uJyVR8d4MGidvUP9Mqjhnu6w8UmokhQlr2qkMeUoomOIP4AX+Jvylqm5FvKqr/C
	 d+edatsDASLD6Zf6qM0vxHWrOvDE7SbqjuA1YFzeB6NK5+wJ6rST92w0cBzUV+v56C7WE
	 ubnErmHW9SE9uDGnRAJMHZWYaWOcshfdqK4JxOJzWQrFRgg4wX+f+7GuJACAT9md/b15W
	 P59HI9J2OZoCJSZcOSzEIHfhtY1qQ9V+Euc8dEvhRDSCocgdZDKtO5tHi4NMQZdHiDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpCfpP4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C06606A31A;
	Thu, 10 Dec 2026 15:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpCfpP4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13E071F00A11;
	Thu, 10 Dec 2026 15:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917127;
	bh=y9YT8RZzY4/opVV99PEiZEyfSKQr3Hzc0IfDo+S/8TM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DpCfpP4kPTcEluLQb4TxJAtky1gfVgH3pc8Y5bGYJ0zxpjx1MKXNTy4/lN/lCKb4U
	 xX527h8u/ekF7STmmFMdrsI78tlSKqYTn2ZDJbM44OGAp4XhcNn3plf+ibWi+8ai1T
	 OWEH1xz0mlDfRdFuq9kw238+36/kUa/LfFmSrjlxkBS1zHnsv2o8xhXF3v3hS6eAsL
	 kBVNqJgmYN4dIkXYLSPobZujDwiA0F4vy/XU98gF45pxBL0hsN62mvQUeBt+/d0tOj
	 77GWXXQPMTnpjQrBjn6DJYVPzYauoPizgrQLRRr7oUK+shtSy0E3fb8l+bzjOVRJS3
	 CkB20RjOXGLrg==
From: Mark Brown <broonie@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, 
 Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, linux-sound@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>
In-Reply-To: <20261126100730.10594-1-phucduc.bui@gmail.com>
References: <20261126100730.10594-1-phucduc.bui@gmail.com>
Subject: Re: [PATCH] ASoC: stm: stm32_adfsdm: Use devm helpers and drop
 remove callback
Message-Id: <179685989370.65207.18377496246434667234.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:44:53 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1159; i=broonie@kernel.org;
 h=from:subject:message-id; bh=8yb8aRB8PyDT6NfipfQniKevkWJHZjdGq0tPZcBG4XA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKljjcf0mw7ILJGZ8F20dWv5ubefrSrt+uLpcTTibvPr
 L9a1sSk1VHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJpJsxMvReVJu51uTSzYuX
 fSuU/j7nXP5nq8/On6Ub96fU30xTYL3N8M/oV7Ljyee9z37X7Xw3Ty7rlJimn9WcXWJF8k+K551
 d68oAAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 26 Nov 2026 17:07:30 +0700, phucduc.bui@gmail.com wrote:
> ASoC: stm: stm32_adfsdm: Use devm helpers and drop remove callback

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: stm: stm32_adfsdm: Use devm helpers and drop remove callback
      https://git.kernel.org/broonie/sound/c/99811b3d09c7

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

