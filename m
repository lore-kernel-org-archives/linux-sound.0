Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648031;
	b=lYIgEC3RgnqtBv3KrX4TNjnGkj9sauej+Qv7Jobcqs3RaXQ5+rdywMaQlg69lOYWCJWi
	 eyJz/xEPoBOkAOUnNl76QCxiDZsGFyTSzOrqC20+sEI1yvmVDFfI7L7/fTlGiXJ7cJnbn
	 qb5dQURMsNoXVoCc/UEwaebw6bheXCBNhStgNYbsDz65uSWcH2mot/CT1rduq5X2nFlUU
	 jKhQPHND37CY3vqUVKTZvn61DijloqYVaoE/D5IGMPQvFfju276M2tFPoCJwGfuK/4a2M
	 WqzRN7Do57cogfj2Xh4sDxZ0v3LmE6BP/JwF1/i00Y6T/k6q0AO2Y/e4amxikyMP3KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648031;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=t++NFKtvKGEfbiPDA9lIHMKU0PJnNylsA9EWT5Zqht0=;
	b=cL82tdMnpFuwsco98nSBVYD0pd7vKyOWSN6ku5VLKeLMlSUjmLxyR8coe6wuLa8S2BzQ
	 Zde+lfMgrkoPBZswrRRA/EZdojXSJAunhsuY3sH9kQeEpcBkK6/NNeYIYBGMAKP0ASYfX
	 dibBSCm/+3aTbWlhLY389H67xinIi0vw2v4kwHvj6/YfI/uYlXwSea5YvuHNBG62TI8Hb
	 vGKXtndB5fHzcfUO9fJncla+o+FL5GLP2/EuL503sNaPt+WouKnqHiwKB7O7GGRCP5n0v
	 5DZsSXdJAeFyLnpghd79reQHK1sCaSozVR2JhgkYAqRCCo+cBrIQlMf67ShAVfDB+4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/afixW0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F6B606A33C;
	Mon,  7 Dec 2026 12:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/afixW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E18E1F00A11;
	Mon,  7 Dec 2026 12:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648031;
	bh=t++NFKtvKGEfbiPDA9lIHMKU0PJnNylsA9EWT5Zqht0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=b/afixW0iRBl7wL9eGeD3k1GL10uKcDIs5ivQxvC0V4YtpckCNYmmZFNERQrn32oV
	 Fxa9aYhVX2JX3tRmaGdCd3YMk+PfT/hyPF/PIJM2Ee7kpygXIbqRClpE2pWclwvKTz
	 P4k8a8zPW+5tXT/Z8iy8APUszblw7NuZ1IMtMnHJ3Iefp6sCzHTiBC4M6zljEynnzs
	 tAtHAnjPhm1Hb1Fqrmsa7fAgnrMNlW2ekRC4D3uxZLg4oOhzmYH/qa7tDUnDDiZ7GA
	 +s1n/GgeqRd2/t5qTOgeuRLowKEbRBDB7hVR4efy2c+C6KjAKAnTSRaHOvFN6CVCeE
	 t/z9Eojnb0EIQ==
From: Mark Brown <broonie@kernel.org>
To: Cezary Rojewski <cezary.rojewski@intel.com>, 
 Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Hanxiang Xu <xuhx@hust.edu.cn>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261202021839.1-1-xuhx@hust.edu.cn>
References: <20261202021839.1-1-xuhx@hust.edu.cn>
Subject: Re: [PATCH] ASoC: intel: atom: SST: log the byte-stream message
 header before handing it to the dispatch queue (uaf read of struct
 ipc_post)
Message-Id: <179640385527.164407.3972507432392057219.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:04:15 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1273; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Ol30pDpm1CZB6hbuXCI5ZSanxHvGtZJgeF4+1xKFgMk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1kSzHWDdk1Jw6ofmtD1PTpS69v5aeVS7OeBd9dbjr
 BsPbU1e3lHKwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJfNJk+Kd1+r7Frmnmr37L
 +T+umtss/ifryFpV12fLZJa/XrPtA6MCI8Mr+7tfE+tzPIL9+VKXn56YFtm/51DVxdVdQbcuGLv
 O5eMHAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 02:18:39 +0800, Hanxiang Xu wrote:
> ASoC: intel: atom: SST: log the byte-stream message header before handing it to the dispatch queue (uaf read of struct ipc_post)

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: intel: atom: SST: log the byte-stream message header before handing it to the dispatch queue (uaf read of struct ipc_post)
      https://git.kernel.org/broonie/sound/c/770d9763cff4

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

